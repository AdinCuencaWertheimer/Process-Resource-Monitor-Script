# Process Resource Monitor
A PowerShell utility for monitoring running Windows processes and identifying applications with high CPU and memory usage.

## Overview
High resource utilization can affect system performance. This script monitors running processes over a defined 30-second interval, tracks resource usage, and identifies processes that exceed configured CPU and memory thresholds.

## Features
- Enumerates running Windows processes.
- Monitors CPU and memory utilization.
- Tracks resource usage over a defined monitoring interval.
- Identifies processes exceeding configured thresholds.
- Reports resource-intensive applications.

## How It Works
1. Retrieves running processes.
2. Collects CPU and memory usage information.
3. Monitors resource utilization over 30 seconds.
4. Compares collected measurements against configured thresholds.
5. Reports processes that exceed those thresholds.

## Technologies
- PowerShell
- Windows Process Management
- Performance Monitoring

## Compatibility
Designed for Windows systems with PowerShell support.
