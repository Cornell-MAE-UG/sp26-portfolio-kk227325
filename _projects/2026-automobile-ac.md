---
layout: project
title: Automobile Air-Conditioning System
order: 3
description: Thermodynamic Cycle Analysis for ENGRD 2210
technologies: [LaTeX, Markdown]
image: /assets/images/2026-automobile-ac/ac-cycle.png
caption: "Figure 1: Vapor-compression Refrigeration Cycle"
thumbnail: /assets/images/2026-automobile-ac/ac-cover.png
mathjax: true
---

A manufacturer wishes to replace R-134a with R-1234yf in an automobile air-conditioning system that uses a conventional vapor-compression refrigeration cycle. This project employs thermodynamics concepts to compare the performance of using R-1234yf to the baseline of R-134a.

We make the following assumptions:
<ul>
  <li>Steady-state operation</li>
  <li>Negligible pressure losses in the evaporator, condenser, and connecting lines</li>
  <li>Zero suction superheat</li>
  <li>Zero liquid subcooling</li>
  <li>Isenthalpic expansion valve</li>
  <li>Compressor isentropic efficiency is <b>μ<sub>c</sub>=75%</b> for both refrigerants</li>
  <li>Negligible changes in kinetic and potential energy</li>
</ul>

In addition, we will abide by the following design requirements which apply to both the original R-134a and new R-1234yf system.

**Table 1: Fixed Design Requirements**

| Parameter | Value |
| :---: | :---: |
| Evaporator cooling capacity, $\dot{Q}_e$ | 6.50 kW|
| Evaporator saturation temperature, $T_e$ | 5°C |
| Condenser saturation temperature, $T_c$ | 50°C |
{: style="width: 70%; margin: auto;"}


The results from the R-134a baseline are known and listed below:

**Table 2: R-134a Baseline Summary**

| Quantity | Value |
| :---: | :---: |
| Evaporator pressure (absolute) | 3.626 bars |
| Condenser pressure (absolute) | 13.189 bars |
| Refrigeration effect per unit mass | 129.20 kJ/kg |
| Refrigerant mass flow rate | 0.05031 kg/s |
| Compressor discharge enthalpy | 286.22 kJ/kg |
| Compressor power | 1.79 kW |
| Cooling coefficient of performance | 3.63 |
| Condenser heat rejection | 8.29 kW |
| Compressor inlet volumne flow | 10.19 m<sup>3</sup>/h |
| Compressor pressure ratio | 3.64 |
{: style="width: 70%; margin: auto;"}


Now, we will calculate the same metrics from table 2 for a refrigeration system using R-1234yf instead of R-134a. To enable useful comparison, we will use the same cooling capacity under the same temperature conditions, as detailed in table 1.

We will use the numbering of states as labelled in the following schematic and T-S diagram.

<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-automobile-ac/ac-schematic.png" alt="schematic" width="300" />
    <figcaption align="center"><b>Figure 2: Vapor-compression refrigeration cycle schematic</b></figcaption>
  </p>
</figure>


<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-automobile-ac/ac-T-S.png" alt="schematic" width="300" />
    <figcaption align="center"><b>Figure 3: T-S diagram</b></figcaption>
  </p>
</figure>

<div style="display: flex; justify-content: center; gap: 20px; flex-wrap: wrap; align-items: flex-start;">
  <figure style="margin: 0; text-align: center;">
    <img src="{{ site.baseurl }}/assets/images/2026-automobile-ac/ac-schematic.png" alt="Vapor-compression schematic" width="300" />
    <figcaption><b>Figure 2: Vapor-compression refrigeration cycle schematic</b></figcaption>
  </figure>
  
  <figure style="margin: 0; text-align: center;">
    <img src="{{ site.baseurl }}/assets/images/2026-automobile-ac/ac-T-S.png" alt="T-S diagram" width="300" />
    <figcaption><b>Figure 3: T-S diagram</b></figcaption>
  </figure>
</div>

***

**Part A: Determine the R-1234yf operating pressures**

Since we are given the operating temperatures for the evaporator and condenser, we can find the pressure of the refrigerant for each. For all calculations in this page, we will use values from Chemours Opteon YF SI property tables[^1].

1) At the evaporator, R-1234yf is a saturated vapor at 5°C, 

[^1]: American Society of Heating, Refrigerating and Air-Conditioning Engineers. (2025). 2025 ASHRAE handbook: Fundamentals (SI ed.). ASHRAE.