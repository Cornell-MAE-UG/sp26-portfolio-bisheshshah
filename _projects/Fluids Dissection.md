---
layout: project
title: Carburetor Reverse Engineering and Fluid Mechanics Analysis
description: Mechanical disassembly, quantitative fluid mechanics analysis, and engineering design evaluation of a Briggs & Stratton carburetor.
technologies: Reverse Engineering, Fluid Mechanics, Mechanical Disassembly, Dimensional Analysis, Engineering Design
image: /assets/carberator.png
---

<style>
  main.container {
    --project-blue: #3a3f58;
    --project-blue-dark: #292e43;
    max-width: 1100px !important;
    width: 94% !important;
    margin-left: auto;
    margin-right: auto;
    padding: 30px 24px;
    box-sizing: border-box;
  }

  main.container p {
    text-indent: 0;
    line-height: 1.7;
    margin-bottom: 16px;
  }

  main.container h2 {
    margin-top: 36px;
    margin-bottom: 20px;
    clear: both;
  }

  main.container h3 {
    margin-top: 28px;
    margin-bottom: 16px;
  }

  main.container table {
    width: 100%;
    margin: 24px auto;
  }

  main.container th,
  main.container td {
    padding: 10px;
  }

  main.container img[src$="/assets/carberator.png"]:not(.carburetor-main-photo) {
    display: none;
  }

  .overview-meta {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
    margin: 15px auto 30px;
    font-size: 16px;
    font-weight: 600;
    color: var(--project-blue, #3a3f58);
    text-align: center;
    clear: both;
  }

  .meta-separator {
    color: #999999;
  }

  .project-photo {
    display: block;
    text-align: center;
    margin: 30px auto;
    clear: both;
  }

  .project-photo img {
    display: block;
    width: 100%;
    max-width: 400px;
    height: auto;
    margin: 0 auto;
    border-radius: 8px;
    float: none !important;
  }

  .project-photo figcaption {
    max-width: 750px;
    margin: 12px auto 0;
    font-size: 14px;
    color: #777777;
    line-height: 1.5;
    text-align: center;
  }

  .video-container {
    position: relative;
    width: 100%;
    max-width: 900px;
    aspect-ratio: 16 / 9;
    margin: 25px auto;
    overflow: hidden;
    border-radius: 8px;
    background: #000000;
  }

  .video-container iframe {
    display: block;
    width: 100%;
    height: 100%;
    border: 0;
  }

  .video-link {
    text-align: center;
    margin: 15px auto 30px;
  }

  .video-link a {
    display: inline-block;
    padding: 12px 24px;
    background-color: var(--project-blue, #3a3f58);
    color: white !important;
    text-decoration: none;
    border-radius: 5px;
    font-weight: bold;
    transition: background-color 0.2s ease;
  }

  .video-link a:hover {
    background-color: var(--project-blue-dark, #292e43);
    text-decoration: none;
  }

  .project-metrics {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
    gap: 16px;
    margin: 30px 0;
  }

  .metric-card {
    border: 1px solid #dddddd;
    border-top: 4px solid var(--project-blue, #3a3f58);
    border-radius: 6px;
    padding: 20px 12px;
    text-align: center;
  }

  .metric-value {
    font-size: 28px;
    font-weight: bold;
    color: var(--project-blue, #3a3f58);
  }

  .metric-label {
    font-size: 14px;
    margin-top: 8px;
    line-height: 1.5;
  }

  @media (max-width: 600px) {
    main.container {
      width: 96% !important;
      padding: 20px 12px;
    }

    .project-metrics {
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 10px;
    }

    .metric-value {
      font-size: 24px;
    }

    .overview-meta {
      font-size: 14px;
      gap: 8px;
    }

    .project-photo img {
      max-width: 320px;
    }
  }
</style>

<div class="overview-meta">
  <span>Cornell University</span>
  <span class="meta-separator">&bull;</span>
  <span>MAE 3230</span>
  <span class="meta-separator">&bull;</span>
  <span>Fall 2026</span>
</div>

## Project Overview

Our team conducted a mechanical and fluid-mechanical dissection of a Briggs & Stratton 799866 carburetor from a Troy-Bilt TB280 ES lawn mower equipped with a 190 cc four-stroke internal combustion engine.

The objective of this project was to reverse engineer an existing mechanical system and develop a quantitative understanding of how its internal geometry, pressure distribution, and working fluid properties influence operational performance.

Through hands-on mechanical disassembly, dimensional measurements, analytical modeling, and engineering design evaluation, we investigated how a carburetor regulates the delivery of air and gasoline to an engine without electronic fuel injection.

The project connected fundamental fluid mechanics principles with practical mechanical design and manufacturing considerations, including flow restrictions, pressure losses, surface roughness, fuel metering, and geometric optimization.

<figure class="project-photo">
  <img
    class="carburetor-main-photo"
    src="{{ '/assets/carberator.png' | relative_url }}"
    alt="Briggs and Stratton 799866 carburetor showing the internal airflow passage, butterfly valve, and machined mounting interface"
    width="400"
  >
  <figcaption>
    Figure 1. Briggs &amp; Stratton 799866 carburetor examined during mechanical disassembly, highlighting the internal airflow passage, butterfly valve, and machined mounting interface.
  </figcaption>
</figure>

<div class="project-metrics">
  <div class="metric-card">
    <div class="metric-value">190 cc</div>
    <div class="metric-label">Engine Displacement</div>
  </div>
  <div class="metric-card">
    <div class="metric-value">15 mm</div>
    <div class="metric-label">Venturi Throat Diameter</div>
  </div>
  <div class="metric-card">
    <div class="metric-value">23 m/s</div>
    <div class="metric-label">Estimated Throat Velocity</div>
  </div>
  <div class="metric-card">
    <div class="metric-value">60%</div>
    <div class="metric-label">Predicted Pressure Drop Increase for a 10% Smaller Throat</div>
  </div>
</div>

---

## 1. Mechanical Disassembly and Reverse Engineering

Our team performed a physical teardown of the carburetor to examine its internal construction and identify the components responsible for airflow regulation, fuel delivery, and air-fuel mixing.

The disassembly provided an opportunity to investigate the relationship between mechanical component geometry and fluid-mechanical functionality. We identified the principal flow passages, examined the operation of the throttle valve, and measured critical dimensions that were subsequently incorporated into our analytical models.

### Components Investigated

- Venturi and converging-diverging flow passages
- Butterfly throttle valve
- Choke valve
- Fuel bowl
- Main fuel jet
- Idle fuel port
- Air inlet and outlet passages
- Mechanical mounting interfaces

### Mechanical Teardown Video

The following video documents our team's mechanical disassembly, component identification, and examination of the carburetor's internal construction.

<div class="video-container">
  <iframe
    src="https://www.youtube.com/embed/Tte5f8Mz_nY"
    title="Carburetor Mechanical Teardown"
    loading="lazy"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    allowfullscreen>
  </iframe>
</div>

<div class="video-link">
  <a href="https://www.youtube.com/watch?v=Tte5f8Mz_nY" target="_blank" rel="noopener noreferrer">
    Watch Mechanical Teardown on YouTube
  </a>
</div>

---

## 2. Dimensional Measurements

Following the mechanical disassembly, our team characterized the internal geometry of the carburetor. These measurements established the physical parameters required to estimate airflow velocity, pressure differences, and fuel delivery characteristics.

| Geometric Parameter | Measured Value |
|---|---:|
| Air inlet diameter | 25 mm |
| Venturi throat diameter | 15 mm |
| Bore diameter | 16 mm |
| Throttle plate diameter | 16 mm |
| Converging section length | 26 mm |
| Diverging section length | 29 mm |
| Main fuel jet diameter | 0.8 mm |
| Idle port diameter | 2.8 mm |
| Fuel lift height | 8 mm |

These measurements allowed us to evaluate how variations in the carburetor geometry could influence its operating characteristics and overall effectiveness.

---

## 3. Fluid Mechanics and Analytical Modeling

The carburetor operates by accelerating incoming air through a converging flow passage known as a Venturi. As the airflow accelerates, its static pressure decreases, creating a pressure difference between the fuel bowl and the Venturi throat.

This pressure difference drives gasoline through the main fuel jet, where it enters the airflow and contributes to the formation of an air-fuel mixture. A butterfly throttle valve regulates the flow of this mixture into the engine.

Our analytical approach incorporated conservation of mass, conservation of mechanical energy, pressure-driven fuel flow, Reynolds number analysis, and frictional pressure losses.

### Governing Fluid Mechanics Principles

| Engineering Principle | Application |
|---|---|
| Conservation of mass | Predicting airflow velocities throughout the carburetor |
| Bernoulli's equation | Estimating the pressure reduction across the Venturi |
| Orifice flow | Modeling fuel delivery through the main jet |
| Reynolds number | Characterizing airflow and fuel flow regimes |
| Darcy-Weisbach equation | Evaluating frictional pressure losses |
| Relative surface roughness | Investigating the influence of internal surface finish |
| Air-to-fuel ratio | Relating fuel delivery to engine airflow |

### Governing Equations

The following relationships formed the basis of our analytical investigation.

| Parameter | Governing Equation |
|---|---|
| Engine volumetric airflow | Q = ηᵥVᵈN/120 |
| Conservation of mass | A₁U₁ = A₂U₂ |
| Average flow velocity | U = Q/A |
| Venturi pressure difference | ΔPᵥ = ½ρₐ(Uₜ² − U₁²) |
| Fuel mass flow rate | ṁᶠ = CᵈAⱼ√[2ρᶠ(ΔPᵥ − ρᶠgh)] |
| Reynolds number | Re = ρUD/μ |
| Frictional head loss | hₗ = f(L/D)(U²/2g) |
| Frictional pressure loss | ΔPₗ = f(L/D)(ρU²/2) |
| Relative surface roughness | ε/D |
| Air-to-fuel ratio | AFR = ṁₐ/ṁᶠ |

### Analytical Model and Assumptions

To estimate the carburetor's performance, we modeled the airflow using a steady, incompressible, quasi-one-dimensional approximation. The initial Venturi analysis assumed negligible frictional losses and elevation changes between the inlet and throat.

The engine airflow was estimated using a four-stroke engine displacement of 190 cc, an operating speed of 3,200 rpm, and an assumed volumetric efficiency of 80%.

Fuel delivery was analyzed using the pressure difference between the fuel bowl and Venturi throat, accounting for the elevation change required for gasoline to reach the main fuel jet.

The simplified analytical model provided a framework for evaluating the sensitivity of carburetor performance to geometric and operating conditions.

### Estimated Operating Conditions

| Parameter | Estimated Value |
|---|---:|
| Engine speed | 3,200 rpm |
| Volumetric efficiency | 80% |
| Volumetric airflow rate | 4.05 L/s |
| Air inlet velocity | 8.26 m/s |
| Venturi throat velocity | 22.94 m/s |
| Venturi pressure reduction | 275 Pa |
| Throat Reynolds number | Approximately 23,000 |
| Fuel jet Reynolds number | Approximately 1,200 |

These values represent analytical estimates based on the measured geometry and assumed operating conditions rather than experimentally measured engine performance.

---

## 4. Engineering Design and Performance Evaluation

Beyond explaining the existing carburetor's functionality, our team investigated how modifications to its geometry, internal surface finish, and working fluid properties could influence performance.

### 4.1 Venturi Geometry Optimization

Reducing the Venturi throat diameter increases airflow velocity at a fixed volumetric flow rate, resulting in a greater static pressure reduction. However, reducing the throat excessively can restrict the airflow available to the engine and potentially reduce maximum power output.

Our analytical model predicted that reducing the throat diameter by 10%, from 15 mm to 13.5 mm, would increase the throat velocity and pressure reduction as shown below.

| Parameter | Original Design | Modified Design |
|---|---:|---:|
| Venturi throat diameter | 15 mm | 13.5 mm |
| Throat velocity | 22.94 m/s | 28.32 m/s |
| Pressure reduction | 275 Pa | 440 Pa |

The modified geometry produced an estimated 60% increase in Venturi pressure reduction under the assumed constant-airflow conditions.

This analysis demonstrated the engineering trade-off between generating sufficient suction for fuel delivery and maintaining adequate airflow for engine operation.

### 4.2 Geometric Scaling

We also investigated the implications of increasing the overall dimensions of the carburetor while maintaining the same engine airflow demand.

Doubling the characteristic dimensions increases the cross-sectional flow areas by a factor of four. Consequently, the airflow velocity decreases to one-quarter of its original value, and the ideal Venturi pressure reduction decreases by a factor of sixteen.

| Parameter | Original Design | Doubled Geometry |
|---|---:|---:|
| Inlet diameter | 25 mm | 50 mm |
| Venturi throat diameter | 15 mm | 30 mm |
| Fuel lift height | 8 mm | 16 mm |
| Estimated Venturi pressure reduction | 275 Pa | 17 Pa |
| Hydrostatic pressure required to lift fuel | 58 Pa | 116 Pa |

Our model predicted that the resulting pressure difference would be insufficient to overcome the increased fuel lift height.

This demonstrated why carburetor dimensions must be appropriately matched to engine displacement and operating conditions.

### 4.3 Surface Roughness and Frictional Losses

My individual analysis focused on the relationship between internal surface roughness, frictional pressure losses, and carburetor performance.

Using the Darcy-Weisbach equation, Reynolds number, and relative surface roughness, I investigated how changes in surface finish could influence airflow resistance and pressure distribution within the carburetor.

The Darcy-Weisbach pressure loss relationship is:

**ΔPₗ = f(L/D)(ρU²/2)**

The Darcy friction factor depends on the flow regime and, for turbulent internal flow, can also depend on relative surface roughness:

**Relative surface roughness = ε/D**

Rougher internal surfaces can increase frictional losses under turbulent flow conditions, potentially affecting airflow and fuel metering. Conversely, smoother surfaces can reduce these losses and contribute to more predictable flow characteristics.

This analysis highlighted the relationship between fluid-mechanical performance and manufacturing considerations, particularly machining quality, surface finish, and component tolerances.

### 4.4 Working Fluid Properties

I also investigated the sensitivity of the carburetor to changes in working fluid density and viscosity.

The Reynolds number relationship was used to evaluate how changes in fluid properties influence the relative importance of inertial and viscous forces:

**Re = ρUD/μ**

Increasing fluid viscosity while maintaining the remaining parameters constant decreases the Reynolds number and increases the importance of viscous effects.

| Working Fluid | General Performance Consideration |
|---|---|
| Air | Intended gaseous working fluid |
| Gasoline | Intended low-viscosity liquid fuel |
| Water | Different density, viscosity, and fuel properties |
| Oil | Increased viscous resistance relative to gasoline, depending on grade |
| Honey | Substantially higher viscosity and resistance to flow |

Fluids with substantially greater viscosity would experience increased resistance to flow and could compromise fuel delivery through the existing jet geometry.

This analysis demonstrated why mechanical systems must be designed around the physical properties of their intended working fluids rather than geometry alone.

---

## 5. Fluid-Mechanical Dissection Video

The following technical presentation summarizes our reverse engineering process, analytical models, geometric measurements, fluid mechanics calculations, and engineering design evaluations.

The presentation connects the physical construction of the carburetor with the governing equations responsible for its operation and examines how changes in design parameters influence system performance.

<div class="video-container">
  <iframe
    src="https://www.youtube.com/embed/IA9wC3ZTEX0"
    title="Carburetor Fluid Mechanics and Engineering Analysis"
    loading="lazy"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    allowfullscreen>
  </iframe>
</div>

<div class="video-link">
  <a href="https://www.youtube.com/watch?v=IA9wC3ZTEX0" target="_blank" rel="noopener noreferrer">
    Watch Fluid-Mechanical Analysis on YouTube
  </a>
</div>

---

## 6. Project Contributors and Division of Labor

This project was completed collaboratively by Bishesh Shah, Grant, Roman, Daas, and Asher.

Our team collaborated on the mechanical disassembly, identification of internal components, collection of geometric measurements, development of analytical models, and production of the technical presentations.

| Team Member | Primary Technical Contribution |
|---|---|
| Bishesh Shah | Surface roughness, frictional pressure losses, working fluid properties, and fluid flow analysis |
| Grant | Venturi geometry, geometric scaling, pressure reduction, and design trade-offs |
| Roman | Internal geometry, dimensional measurements, and streamline visualization |
| Daas | Flow passage geometry, curvature, and general fluid mechanics analysis |
| Asher | Reynolds number analysis, flow regimes, and operating conditions |

### My Individual Contributions

My primary responsibility was evaluating how internal surface finish and working fluid properties influence the operational performance of the carburetor.

I applied the Darcy-Weisbach equation, Reynolds number analysis, and pressure-driven fuel flow relationships to investigate the effects of relative surface roughness, frictional resistance, fluid density, and viscosity on airflow and fuel delivery.

I examined how manufacturing-related design parameters, particularly internal surface finish, could affect pressure losses and system functionality. I also evaluated the implications of introducing alternative working fluids into a system designed specifically for air and gasoline.

In addition to my analytical contributions, I collaborated with my teammates on the broader mechanical disassembly and technical communication of our findings.

This work allowed me to connect analytical fluid mechanics with practical engineering considerations relevant to mechanical component design, manufacturing quality, and system performance.

---

## 7. Engineering Skills Demonstrated

| Technical Skill | Project Application |
|---|---|
| Reverse engineering | Examination and characterization of an existing mechanical system |
| Mechanical disassembly | Identification and evaluation of internal carburetor components |
| Dimensional measurement | Characterization of critical flow passage geometry |
| Analytical modeling | Prediction of airflow, pressure differences, and fuel delivery |
| Fluid mechanics | Application of conservation laws and internal flow relationships |
| Design evaluation | Investigation of geometric scaling and design trade-offs |
| Manufacturing considerations | Evaluation of internal surface finish and frictional losses |
| Engineering teamwork | Collaboration across multiple technical areas |
| Technical communication | Presentation of quantitative engineering findings |

---

## 8. Key Takeaways

This project reinforced the importance of understanding the physical principles governing mechanical systems before making engineering design decisions.

Although a carburetor appears to be a relatively simple mechanical component, its functionality depends on carefully selected geometric dimensions, pressure differentials, fluid properties, and flow characteristics.

Through hands-on reverse engineering and quantitative analysis, our team developed an understanding of how these factors interact to regulate engine fuel delivery.

The experience strengthened my ability to connect theoretical engineering principles with physical hardware, evaluate design trade-offs, and communicate technical findings effectively.

These skills are directly applicable to mechanical design, manufacturing engineering, product development, and fluid systems engineering.

---

## Project Resources

- [Mechanical Disassembly and Teardown Video](https://www.youtube.com/watch?v=Tte5f8Mz_nY)
- [Fluid-Mechanical Dissection and Technical Analysis](https://www.youtube.com/watch?v=IA9wC3ZTEX0)
- [Cornell University Sibley School of Mechanical and Aerospace Engineering](https://www.mae.cornell.edu/)
