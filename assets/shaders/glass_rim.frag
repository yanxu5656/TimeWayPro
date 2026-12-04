#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uRadius;
uniform vec2 uLightDir;
uniform vec4 uHighlight;
uniform vec4 uAccent;
uniform float uIsLight;

out vec4 fragColor;

float sdRoundedBox(vec2 p, vec2 b, float r) {
  vec2 q = abs(p) - b + vec2(r);
  return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;
}

void main() {
  vec2 pos = FlutterFragCoord().xy;
  vec2 halfSize = uSize * 0.5;
  vec2 p = pos - halfSize;
  float r = min(uRadius, min(halfSize.x, halfSize.y));

  float d = sdRoundedBox(p, halfSize, r);
  if (d > 1.0) {
    fragColor = vec4(0.0);
    return;
  }

  // Analytical inward normal
  vec2 q = abs(p) - halfSize + vec2(r);
  vec2 n = normalize(max(q, vec2(0.0001)) * sign(p));
  vec2 light = normalize(uLightDir + vec2(0.0001));

  // Directional Fresnel & specular along bevel
  float rimDist = abs(d);
  float outerRim = 1.0 - smoothstep(0.0, 2.2, rimDist);
  float innerBevel = 1.0 - smoothstep(0.0, 6.0, max(-d, 0.0));

  float facing = max(dot(n, light), 0.0);
  float opposite = max(dot(n, -light), 0.0);
  float specular = pow(facing, 2.4) * 0.85 + pow(opposite, 3.0) * 0.28;

  // Subtle chromatic dispersion along rounded bevels
  float cornerFactor = smoothstep(0.0, 0.9, min(abs(n.x), abs(n.y)) * 1.414);
  vec3 prism = vec3(
    0.5 + 0.5 * sin(n.x * 3.14 + 0.0),
    0.5 + 0.5 * sin(n.x * 3.14 + 2.094),
    0.5 + 0.5 * sin(n.x * 3.14 + 4.188)
  );
  vec3 dispColor = mix(uAccent.rgb, prism, 0.35 * cornerFactor);

  float rimAlpha = outerRim * (mix(0.28, 0.55, uIsLight) + specular * 0.55);
  float bevelAlpha = innerBevel * (0.06 + specular * 0.14);

  vec3 col = mix(uHighlight.rgb, dispColor, 0.25 * cornerFactor + 0.20 * opposite);
  float alpha = clamp(rimAlpha + bevelAlpha, 0.0, 0.92);

  fragColor = vec4(col * alpha, alpha);
}
