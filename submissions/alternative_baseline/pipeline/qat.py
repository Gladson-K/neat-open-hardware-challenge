#!/usr/bin/env python3
"""Quantisation-aware training primitives of the baselines' pipelines: straight-through rounding and floor, the
surrogate spike, and the bounds of a block of a prepared session."""
import numpy as np
import torch


class RoundSTE(torch.autograd.Function):
    """Rounding in the forward pass, identity in the backward pass (weights trained as reals, used as integers)."""

    @staticmethod
    def forward(ctx, x):
        return torch.round(x)

    @staticmethod
    def backward(ctx, grad):
        return grad


class FloorSTE(torch.autograd.Function):
    """Floor in the forward pass (the arithmetic shift of the leak), identity in the backward pass."""

    @staticmethod
    def forward(ctx, x):
        return torch.floor(x)

    @staticmethod
    def backward(ctx, grad):
        return grad


class SpikeFn(torch.autograd.Function):
    """Heaviside(x) with the fast-sigmoid surrogate gradient; x = (vl - theta) / theta."""
    scale = 5.0

    @staticmethod
    def forward(ctx, x):
        ctx.save_for_backward(x)
        return (x >= 0).to(x.dtype)

    @staticmethod
    def backward(ctx, grad):
        (x,) = ctx.saved_tensors
        return grad / (SpikeFn.scale * x.abs() + 1.0) ** 2


def contiguous(indices):
    """First and one-past-last bin of a block, which the NeuroBench split makes contiguous."""
    assert np.all(np.diff(indices) == 1), "expected a contiguous block of bins"
    return int(indices[0]), int(indices[-1]) + 1
