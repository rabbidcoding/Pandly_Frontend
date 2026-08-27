#version 460 core

#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform vec2 uPointer;
uniform float uTime;
uniform float uBevelStrength;
uniform float uSpecularPower;
uniform float uSpecularStrength;
uniform float uGrainStrength;
uniform float uNoiseScale;
uniform float uLightZ;

uniform sampler2D uTexture;

out vec4 fragColor;

float hash21(vec2 p) {
  p = fract(p * vec2(123.34, 456.21));
  p += dot(p, p + 45.32);
  return fract(p.x * p.y);
}

float valueNoise(vec2 p) {
  vec2 i = floor(p);
  vec2 f = fract(p);

  f = f * f * (3.0 - 2.0 * f);

  float a = hash21(i);
  float b = hash21(i + vec2(1.0, 0.0));
  float c = hash21(i + vec2(0.0, 1.0));
  float d = hash21(i + vec2(1.0, 1.0));

  return mix(
    mix(a, b, f.x),
    mix(c, d, f.x),
    f.y
  );
}

float fbm(vec2 p) {
  float sum = 0.0;
  float amplitude = 0.5;

  for (int i = 0; i < 4; i++) {
    sum += valueNoise(p) * amplitude;
    p = p * 2.03 + vec2(17.1, 9.2);
    amplitude *= 0.5;
  }

  return sum;
}

float alphaAt(vec2 uv) {
  return texture(uTexture, clamp(uv, 0.0, 1.0)).a;
}

void main() {
  vec2 frag = FlutterFragCoord().xy;
  vec2 uv = frag / uSize;
  vec2 pixel = 1.0 / max(uSize, vec2(1.0));

  vec4 source = texture(uTexture, uv);

  if (source.a <= 0.001) {
    fragColor = vec4(0.0);
    return;
  }

  float alphaLeft = alphaAt(uv - vec2(pixel.x, 0.0));
  float alphaRight = alphaAt(uv + vec2(pixel.x, 0.0));
  float alphaTop = alphaAt(uv - vec2(0.0, pixel.y));
  float alphaBottom = alphaAt(uv + vec2(0.0, pixel.y));

  float dx = alphaRight - alphaLeft;
  float dy = alphaBottom - alphaTop;

  vec3 normal = normalize(
    vec3(
      -dx * uBevelStrength,
      -dy * uBevelStrength,
      1.0
    )
  );

  vec2 pointerUv = uPointer / max(uSize, vec2(1.0));

  vec3 lightPosition = vec3(
    pointerUv,
    uLightZ
  );

  vec3 surfacePosition = vec3(uv, 0.0);
  vec3 lightDirection =
      normalize(lightPosition - surfacePosition);

  vec3 viewDirection = vec3(0.0, 0.0, 1.0);
  vec3 reflected =
      reflect(-lightDirection, normal);

  float diffuse = max(
    dot(normal, lightDirection),
    0.0
  );

  float specular = pow(
    max(dot(reflected, viewDirection), 0.0),
    uSpecularPower
  ) * uSpecularStrength;

  float alphaGradient =
      length(vec2(dx, dy));

  float bevelMask = smoothstep(
    0.008,
    0.20,
    alphaGradient
  );

  vec2 movingNoiseOffset = vec2(
    uTime * 0.013,
    uTime * -0.009
  );

  float grain =
      fbm((uv * uNoiseScale) + movingNoiseOffset) - 0.5;

  vec3 rgb = source.rgb;

  rgb *= 1.0 +
      ((diffuse - 0.5) * 0.10 * bevelMask);

  rgb += vec3(
    specular * bevelMask * source.a
  );

  rgb += vec3(
    grain * uGrainStrength * source.a
  );

  // Flutter expects premultiplied output.
  rgb = clamp(
    rgb,
    vec3(0.0),
    vec3(source.a)
  );

  fragColor = vec4(rgb, source.a);
}
