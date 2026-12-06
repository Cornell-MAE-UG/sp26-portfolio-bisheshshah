---
layout: default
title: "Bishesh Shah - Portfolio"
permalink: /projects/
---

<style>
  .portfolio-gallery {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 24px;
    max-width: 1200px;
    margin: 40px auto;
    padding: 20px;
  }

  .portfolio-item {
    display: block;
    text-align: center;
    transition: transform 0.2s ease;
  }

  .portfolio-item:hover {
    transform: translateY(-5px);
  }

  .portfolio-item a {
    text-decoration: none;
    color: #373d53;
  }

  .portfolio-item img {
    width: 100%;
    height: 280px;
    object-fit: contain;
    background-color: white;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  }

  .portfolio-item p {
    font-size: 16px;
    line-height: 1.5;
    margin-top: 15px;
  }
</style>

<div class="portfolio-gallery">

  {% assign has_mae2210 = false %}
  {% assign has_mae3260 = false %}

  {% for project in site.projects %}

    {% if project.url contains 'MAE2210' %}
      {% assign has_mae2210 = true %}
    {% endif %}

    {% if project.url contains 'MAE3260' %}
      {% assign has_mae3260 = true %}
    {% endif %}

    <div class="portfolio-item">
      <a href="{{ project.url | relative_url }}">
        <img
          src="{{ project.image | relative_url }}"
          alt="{{ project.title }}"
        />
        <p>{{ project.title }}</p>
      </a>
    </div>

  {% endfor %}

  {% unless has_mae2210 %}

    <div class="portfolio-item">
      <a href="{{ '/projects/FA2026-MAE2210/' | relative_url }}">
        <img
          src="{{ '/assets/IMG_3164.jpeg' | relative_url }}"
          alt="Automobile Air-Conditioning System Redesign"
        />
        <p>Automobile Air-Conditioning System Redesign</p>
      </a>
    </div>

  {% endunless %}

  {% unless has_mae3260 %}

    <div class="portfolio-item">
      <a href="{{ '/projects/FA2026-MAE3260/' | relative_url }}">
        <img
          src="{{ '/assets/pitch_controller_responses_updated.png' | relative_url }}"
          alt="Boeing 737 Pitch Dynamics and Feedback Control"
        />
        <p>Boeing 737 Pitch Dynamics and Feedback Control</p>
      </a>
    </div>

  {% endunless %}

</div>
