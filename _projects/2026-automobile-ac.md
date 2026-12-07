---
layout: project
title: Automobile Air-Conditioning System
order: 3
description: Thermodynamic Cycle Analysis for ENGRD 2210
technologies: [Microsoft Excel, LaTeX, Markdown]
thumbnail: /assets/images/2026-automobile-ac/ac-cover.png
mathjax: true
---

<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-automobile-ac/ac-schematic.png" alt="ac-schematic" width="400" />
    <figcaption align="center"><b>Figure 1: Vapor-compression refrigeration cycle</b></figcaption>
  </p>
</figure>

A manufacturer wishes to replace R-134a with R-1234yf in an automobile air-conditioning system that uses a conventional vapor-compression refrigeration cycle. This project employs thermodynamics concepts to compare the performance of using R-1234yf to the baseline of R-134a.

We make the following assumptions:
<ul>
  <li>Steady-state operation</li>
  <li>Negligible pressure losses in the evaporator, condenser, and connecting lines</li>
  <li>Zero suction superheat</li>
  <li>Zero liquid subcooling</li>
  <li>Isenthalpic expansion valve</li>
  <li>Compressor isentropic efficiency is <b>μ<sub>c</sub> = 75%</b> for both refrigerants</li>
  <li>Negligible changes in kinetic and potential energy</li>
</ul>

In addition, we will abide by the following design requirements which apply to both the original R-134a and new R-1234yf system.

**Table 1: Fixed Design Requirements**

| Parameter | Value |
| :---: | :---: |
| Evaporator cooling capacity, $\dot{Q}_e$ | 6.50 kW|
| Evaporator saturation temperature, $T_e$ | 5°C |
| Condenser saturation temperature, $T_c$ | 50°C |
{: style="width: 70%; margin: 20px auto;"}

The results from the R-134a baseline are known and listed below:

**Table 4: R-134a Property Values**

| State | Description | P (bar abs) | T (°C) | h (kJ/kg) |
| :---: | :---: | :---: | :---: | :---: |
| 1 | Saturated vapor, compressor inlet | 3.626 | 5 | 250.665 |
| 2s | Isentropic compressor outlet | 13.189 | - | 277.33 |
| 2 | Actual compressor outlet, condenser inlet | 13.189 | 61.078 | 286.22 |
| 3 | Saturated liquid, condenser outlet | 13.189 | 50 | 121.465 |
| 4 | Expansion-valve outlet, evaporator inlet | 3.626 | 5 | 121.465 |
{: style="width: 100%; margin: 20px auto;"}

**Table 3: R-134a Baseline Summary**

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
| Compressor inlet volume flow | 10.19 m<sup>3</sup>/h |
| Compressor pressure ratio | 3.64 |
{: style="width: 70%; margin: 20px auto;"}

Now, we will calculate the same metrics from table 2 for a refrigeration system using R-1234yf instead of R-134a. To enable useful comparison, we will use the same cooling capacity under the same temperature conditions, as detailed in table 1.

We will use the numbering of states as labelled in the following schematic and T-S diagram.


<div style="display: flex; justify-content: center; gap: 20px; flex-wrap: wrap; align-items: flex-start;">
  <figure style="margin: 0; text-align: center;">
    <img src="{{ site.baseurl }}/assets/images/2026-automobile-ac/ac-cycle.png" alt="Vapor-compression schematic" height="200" />
    <figcaption><b>Figure 2: Refrigeration cycle schematic</b></figcaption>
  </figure>
  
  <figure style="margin: 0; text-align: center;">
    <img src="{{ site.baseurl }}/assets/images/2026-automobile-ac/ac-T-S.png" alt="T-S diagram" height="200" />
    <figcaption><b>Figure 3: T-s diagram</b></figcaption>
  </figure>
</div>

***

**Part A: Determine the R-1234yf operating pressures**

Since we are given the operating temperatures for the evaporator and condenser, we can find the pressure of the refrigerant for each. For all calculations in this page, we will use values from Chemours Opteon YF SI property tables[^1].

<ul>
  <li>State 1: R-1234yf is a saturated vapor at 5°C, corresponding to a pressure of <b>3.73 bars</b></li>
  <li>State 3: R-1234yf is a saturated liquid at 50°C, corresponding to a pressure of <b>13.02 bars</b></li>
</ul>

**Part B: Determine the four thermodynamic states**

To determine the properties of the refrigerant at all four states, we will first need more values from the R-1234yf tables for our known states 1 and 3.

<ul>
  <li>State 1: (saturated vapor, 5°C)</li>
  <ul>
      <b><li>h<sub>1</sub> = 366.5200 kJ/kg</li></b>
      <b><li>s<sub>1</sub> = 1.5987 kJ/kg•K</li></b>
      <b><li>v<sub>1</sub> = 0.0482 m<sup>3</sup>/kg</li></b>
  </ul>
  <li>State 3: (saturated liquid, 50°C)</li>
  <ul>
      <b><li>h<sub>3</sub> = 269.8500 kJ/kg</li></b>
  </ul>
</ul>

Since our expansion valve is isenthalpic, we know that $h_4 = h_3 = 269.8500 \text{ }\frac{\text{kJ}}{\text{kg}}$. We know that state 4 is at the same pressure as state 1, 3.73 bars, so we can determine the quality of the refrigerant at state 4:

$$x_4 = \frac{h_4-h_f}{h_g-h_f} = \frac{(269.8500-206.5003) \text{ }\frac{\text{kJ}}{\text{kg}}}{(366.5150-206.5003) \text{ }\frac{\text{kJ}}{\text{kg}}} = 0.39590$$

Next, we will use the known isentropic efficiency of the condenser to determine the enthalpy of state 2.

We know that state 2 is at the same pressure as state 3, 13.02 bars, and $s_{2s} = s_1 = 1.5987\text{ }\frac{\text{kJ}}{\text{kg}\cdot\text{K}}$, so we can find that the isentropic compressor discharge enthalpy is $h_{2s} = 388.5829 \text{ }\frac{\text{kJ}}{\text{kg}}$ (actually, contrary to the initial T-s diagram, we find that 2s lies under the vapor dome since the enthalpy value is lower than h<sub>g</sub> at 13.02 bars). The linear interpolation steps for h<sub>2s</sub> are summarized in the table and equation below:

**Table 4: Linear interpolation for saturated R-1234yf at 13.02 bars**

<table>
  <thead>
    <tr>
      <th>P (bar)</th>
      <th>T (°C)</th>
      <th>h<sub>f</sub> (kJ/kg)</th>
      <th>h<sub>g</sub> (kJ/kg)</th>
      <th>s<sub>f</sub> (kJ/(kg•K))</th>
      <th>s<sub>g</sub> (kJ/(kg•K))</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center">13.00</td>
      <td align="center">49.92</td>
      <td align="center">269.7354</td>
      <td align="center">391.9461</td>
      <td align="center">1.2309</td>
      <td align="center">1.6092</td>
    </tr>
    <tr style="background-color: #fff3cd;">
      <td align="center">13.02</td>
      <td align="center">49.988</td>
      <td align="center">269.8327</td>
      <td align="center">391.9738</td>
      <td align="center">1.2311</td>
      <td align="center">1.6092</td>
    </tr>
    <tr>
      <td align="center">13.20</td>
      <td align="center">50.56</td>
      <td align="center">270.7084</td>
      <td align="center">392.2233</td>
      <td align="center">1.2338</td>
      <td align="center">1.6093</td>
    </tr>
  </tbody>
</table>

Using the interpolated values for 13.02 bars (the yellow highlighted row in table 4), we can find h<sub>2s</sub>:

$$h_{2s} = h_f+\frac{s_{2s}-s_f}{s_g-s_f}\cdot(h_g-h_f)$$

$$ = 269.8327  \text{ }\frac{\text{kJ}}{\text{kg}}+ \frac{1.5987-1.2311 \text{ }\frac{\text{kJ}}{\text{kg}\cdot\text{K}}}{1.6092-1.2311 \text{ }\frac{\text{kJ}}{\text{kg}\cdot\text{K}}}\cdot(391.9738-269.8327) \text{ }\frac{\text{kJ}}{\text{kg}} = 388.5829 \text{ }\frac{\text{kJ}}{\text{kg}}$$

Since we know that the isentropic efficiency of the condenser is 75%, we can find h<sub>2</sub>:

$$h_2 = h_1 + \frac{h_{2s}-h_1}{\eta_c} = 366.5200+\frac{388.5875-366.5200}{0.75} = 395.9433 \text{ }\frac{\text{kJ}}{\text{kg}}$$

Lastly, by linear interpolation (and table 4), we can find that $T_2=53.262\text{°C}$.

*Calculations for T<sub>2</sub> (state 2: 13.02 bar):*

$$h(13.02\text{ bar, }55\text{°C}) = \frac{(13.02-13)\text{ bar}}{(14-13) \text{ bar}}\cdot(h(14\text{ bar})-h(13\text{ bar}))+h(13\text{ bar})$$

$$=0.02\cdot(395.80-398.30)+398.30=398.05 \text{ }\frac{\text{kJ}}{\text{kg}}$$

$$\Rightarrow T_2=49.988\text{°C}+\frac{h_2-h(49.988\text{°C})}{h(55\text{°C})-h(49.988\text{°C})}\cdot(55-49.988)\text{°C}=53.262\text{°C}$$

We can summarize the results from above in the following table.

**Table 5: R-1234yf Property Values**

| State | Description | P<sub>abs</sub> (bar) | T (°C) | h (kJ/kg) |
| :---: | :---: | :---: | :---: | :---: |
| 1 | Saturated vapor, compressor inlet | 3.73 | 5 | 366.5200 |
| 2s | Isentropic compressor outlet | 13.02 | 50 | 388.5875 |
| 2 | Actual compressor outlet, condenser inlet | 13.02 | 53.262 | 395.9433 |
| 3 | Saturated liquid, condenser outlet | 13.02 | 50 | 269.8500 |
| 4 | Expansion-valve outlet, evaporator inlet | 3.73 | 5 | 269.8500 |
{: style="width: 100%; margin: 20px auto;"}

Also, as we saw that state 2s actually lies under the vapor dome, the T-s diagram can be revised as follows:
<figure>
  <p align="center">
    <img src="{{ site.baseurl }}/assets/images/2026-automobile-ac/ac-T-s-rev.png" alt="ac-T-s-rev" width="300" />
    <figcaption align="center"><b>Figure 4: Revised T-s diagram</b></figcaption>
  </p>
</figure>

**Part C: Calculate R-1234yf system performance**

Now that we have the thermodynamic information of the refrigerant at all four states, we can calculate system performance metrics to compare with the old refrigerant.

Refrigeration effect: $q_e = h_1-h_4 = 366.5200-269.8500 = 96.6700 \text{ }\frac{\text{kJ}}{\text{kg}}$

Required refrigerant mass flow rate: $\dot{m} = \frac{\dot{Q}_e}{q_e} = \frac{6.50\text{ kW}}{96.67 \text{ }\frac{\text{kJ}}{\text{kg}}}=0.06724 \text{ }\frac{\text{kg}}{\text{s}}$

Compressor power: $\dot{W}_c=\dot{m}(h_2-h_1)=0.06724(395.9433-366.5200)=1.978\text{ kW}$

Cooling COP: $COP_R=\frac{\dot{Q}_e}{\dot{W}_c}=\frac{6.50\text{ kW}}{1.978\text{ kW}}=3.285$

Condenser heat-rejection rate: $\dot{Q}_c=\dot{Q}_e+\dot{W}_c=6.50+1.978=8.478\text{ kW}$

Compressor inlet volumetric flow rate: $V_1=\dot{m}v_1=0.06724\text{ }\frac{\text{kg}}{\text{s}}\cdot 0.0482\text{ }\frac{\text{m}^3}{\text{kg}} \cdot\frac{3600\text{ s}}{1\text{ h}}= 11.67\text{ }\frac{\text{m}^3}{\text{h}}$

Compressor pressure ratio: $\frac{P_3}{P_1}=\frac{13.02\text{ bars}}{3.73\text{ bars}} = 3.49$

These results are summarized in the table below:

**Table 6: R-134a and R-1234yf System Performance Summary**

| Quantity | R-134a | R-1234yf |
| :---: | :---: | :---: |
| Evaporator pressure (absolute, bars) | 3.626 | 3.73 |
| Condenser pressure (absolute, bars) | 13.189 | 13.02 |
| Evaporator pressure (absolute, bars) | 61.078 | 53.262 |
| Refrigeration effect per unit mass (kJ/kg) | 129.20 | 96.6700 |
| Refrigerant mass flow rate (kg/s) | 0.05031 | 0.06724
| Compressor discharge enthalpy (kJ/kg) | 286.22 | 395.9433 |
| Compressor power (kW) | 1.79 | 1.978 |
| Cooling coefficient of performance | 3.63 | 3.285 |
| Condenser heat rejection (kW) | 8.29 | 8.478 |
| Compressor inlet volume flow (m<sup>3</sup>/h) | 10.19 | 11.67 |
| Compressor pressure ratio | 3.64 | 3.49 |
{: style="width: 80%; margin: 20px auto;"}

**Part D: Evaluate the conversion**

This section summarizes the notable changes in the refrigeration system performance using the R-1234yf compared to the old R-134a.

To achieve the same cooling of 6.50 kW at the same operating temperatures of 5°C and 50°C, the required refrigerant mass flow rate increases by <b>33.65%</b> and the compressor inlet volumetric flow rate increases by <b>14.52%</b>. Since $\dot{V}_1=\eta_v V_d N$, if the compressor speed and volumetric efficiency remain unchanged, the necessary compressor displacement will also increase by <b>14.52%</b>, the same as the inlet volumetric flow rate. In addition, the required compressor power increases by <b>10.5%</b>, the cooling COP decreases by <b>11.0%</b>, and the condenser heat-rejection requirement increases by <b>2.27%</b>. Lastly, the evaporator pressure increases by <b>2.87%</b>, the condenser pressure decreases by <b>1.28%</b>, and the maximum compressor outlet temperature T<sub>2</sub> decreases by <b>12.8%</b>.

The calculations for the above metrics are below:

% change, refrigerant mass flow: $\frac{0.06724-0.05031}{0.05031} = 33.65\%$

% change, compressor inlet volumetric flow: $\frac{11.67-10.19}{10.19} = 14.52\%$

% change, compressor power: $\frac{1.98-1.79}{1.79} = 10.5\%$

% change, cooling coefficient of performance: $\frac{3.285-3.63}{3.63} = -11.0\%$

% change, condenser heat-rejection: $\frac{8.478-8.29}{8.29} = 2.27\%$

% change, evaporator pressure: $\frac{3.73-3.626}{3.626} = 2.87\%$

% change, condenser pressure: $\frac{13.02-13.189}{13.189} = -1.28\%$

% change, maximum compressor outlet temperature: $\frac{53.262-61.078}{61.078} = -12.8\%$

In particular, it should be noted that the compressor and expansion valve may have to be redesigned to be <b>larger in size</b> to allow for the increased mass flow and the increased compressor displacement for the new refrigerant. However, the structural material of the compressor and condenser should not need to be changed because given our fixed condenser saturation temperature of 50°C, the temperature at the compressor outlet/condenser inlet is actually lower.

Overall, the change to R-1234yf is driven by its <b>lower global warming potential (GWP)</b> of 4, whereas R-134a has a much higher GWP of 1,430. Although R-1234yf is flammable and has slight drawbacks due to a lower COP and increased mass flow rate, these negatives are strongly outweighed by its climate-friendly nature, making it a significantly better alternative while also satisfying federal regulations.[^2]

[^1]: American Society of Heating, Refrigerating and Air-Conditioning Engineers. (2025). 2025 ASHRAE handbook: Fundamentals (SI ed.). ASHRAE.
[^2]: U.S. Environmental Protection Agency. (2013). New climate-friendly motor vehicle air conditioning refrigerants (Publication No. 430-F-13-041). https://www.epa.gov/sites/default/files/2015-08/documents/new_climate-friendly_motor_vehicle_air_conditioning_refrigerants.pdf