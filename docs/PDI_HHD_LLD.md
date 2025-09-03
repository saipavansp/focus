# PDI / HHD / LLD

This document summarizes the Product Design Inputs, High-Level Design, and Low-Level Design for Discipline OS v1.

See project root README.md for full context. This file is a concise copy of the design used to implement the scaffold.

## Updates
- iOS soft-mode UX includes launcher tiles from saved guarded apps.
- Variable unlock duration scaled by task performance (min 5, max 60 min).
- Android screen time via UsageStats; iOS returns 0 in soft mode.
- Android hardening: `LockActivity` re-check loop and back suppression.