#version 330
// EndEsper: paints the outline. Normal outlines come out exactly as in the game. Outlines with the mod's mark become a living aura:
// it is made from the character's own silhouette, so it follows every movement of the arms, legs and clothes.
uniform sampler2D Tex;
uniform sampler2D mask;

in vec4 vColor;
in vec2 vUV;

const int NSTY = 38;
const vec3 CC[NSTY] = vec3[NSTY](vec3(1.000, 0.360, 0.060), vec3(0.420, 0.780, 1.000), vec3(0.350, 0.520, 1.000), vec3(0.550, 0.920, 0.780), vec3(0.950, 0.660, 0.300), vec3(0.160, 0.500, 1.000), vec3(1.000, 0.840, 0.360), vec3(0.500, 0.160, 0.920), vec3(0.320, 0.880, 0.260), vec3(0.700, 0.800, 1.000), vec3(0.460, 0.950, 0.120), vec3(0.950, 0.050, 0.080), vec3(1.000, 0.780, 0.340), vec3(0.580, 0.360, 1.000), vec3(1.000, 0.920, 0.700), vec3(0.250, 0.980, 0.820), vec3(1.000, 0.160, 0.620), vec3(0.120, 0.950, 1.000), vec3(1.000, 0.450, 0.880), vec3(0.620, 0.880, 1.000), vec3(1.000, 0.240, 0.020), vec3(0.950, 0.780, 0.420), vec3(0.950, 0.400, 1.000), vec3(0.420, 0.240, 0.900), vec3(0.550, 0.680, 1.000), vec3(0.950, 0.900, 0.720), vec3(0.700, 1.000, 0.050), vec3(1.000, 0.250, 0.950), vec3(0.300, 0.550, 1.000), vec3(0.620, 0.100, 0.850), vec3(1.000, 0.660, 0.180), vec3(0.950, 0.280, 0.320), vec3(0.400, 1.000, 0.520), vec3(0.460, 0.460, 0.560), vec3(1.000, 0.420, 0.660), vec3(0.560, 0.740, 1.000), vec3(1.000, 0.660, 0.160), vec3(0.340, 0.300, 0.600));
const vec3 KK[NSTY] = vec3[NSTY](vec3(1.000, 0.820, 0.420), vec3(0.920, 1.000, 1.000), vec3(1.000, 1.000, 1.000), vec3(0.950, 1.000, 0.980), vec3(1.000, 0.920, 0.700), vec3(0.750, 0.930, 1.000), vec3(1.000, 1.000, 0.920), vec3(0.850, 0.650, 1.000), vec3(0.850, 1.000, 0.700), vec3(1.000, 1.000, 1.000), vec3(0.880, 1.000, 0.500), vec3(1.000, 0.550, 0.500), vec3(1.000, 0.970, 0.820), vec3(0.920, 0.860, 1.000), vec3(1.000, 1.000, 1.000), vec3(0.850, 1.000, 0.970), vec3(1.000, 0.780, 0.920), vec3(0.900, 1.000, 1.000), vec3(1.000, 0.880, 0.980), vec3(1.000, 1.000, 1.000), vec3(1.000, 0.750, 0.250), vec3(1.000, 0.950, 0.750), vec3(1.000, 0.920, 1.000), vec3(0.800, 0.720, 1.000), vec3(1.000, 0.980, 0.860), vec3(1.000, 1.000, 0.920), vec3(0.950, 1.000, 0.550), vec3(1.000, 0.900, 1.000), vec3(0.850, 0.950, 1.000), vec3(1.000, 0.550, 0.900), vec3(1.000, 0.950, 0.750), vec3(0.750, 0.850, 1.000), vec3(0.950, 1.000, 0.850), vec3(0.940, 0.940, 0.980), vec3(1.000, 0.880, 0.940), vec3(1.000, 1.000, 1.000), vec3(1.000, 0.940, 0.700), vec3(0.800, 0.750, 1.000));
const int MD[NSTY] = int[NSTY](1, 3, 2, 6, 10, 5, 8, 4, 8, 12, 4, 5, 9, 14, 9, 1, 7, 7, 15, 6, 1, 10, 3, 14, 14, 10, 5, 2, 1, 1, 6, 2, 8, 4, 8, 8, 9, 14);

float hash(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
float noise(vec2 p) { vec2 i = floor(p), f = fract(p); f = f * f * (3.0 - 2.0 * f); return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y); }
float fbm(vec2 p) { return noise(p) * 0.55 + noise(p * 2.13 + 7.1) * 0.29 + noise(p * 4.31 + 3.7) * 0.16; }
float ridge(vec2 p) { return 1.0 - abs(noise(p) * 2.0 - 1.0); }

void main()
{
	vec2 uv = vUV;
	vec4 d4 = texture2D(Tex, uv);
	if (d4.g + d4.b < 0.008 && d4.a > 0.99) discard;                    // our own empty pixels; the game's are transparent
	float inside = texture2D(mask, uv).a;
	vec4 m0 = texelFetch(Tex, ivec2(0, 0), 0), m1 = texelFetch(Tex, ivec2(1, 0), 0);
	if (m1.a > 0.99 && abs(m1.g - 128.0 / 255.0) < 0.003 && abs(m1.b - 51.0 / 255.0) < 0.003) {
		vec3 d = d4.rgb;
		vec2 P = gl_FragCoord.xy;
		if (d.g + d.b < 0.012 || (P.x < 3.0 && P.y < 3.0)) discard;
		int id = clamp(int(m0.r * 255.0 + 0.5), 0, NSTY - 1), mk = int(m1.r * 255.0 + 0.5), mode = MD[id];
		float pw = m0.g * 1.35, t = m0.b * 255.0 / 32.0 + float((mk - 8) % 16) / 512.0;
		bool solid = mk >= 24;
		vec3 c = CC[id], k = KK[id], add = vec3(0.0), dk = vec3(0.0);
		float near = d.r, wide = d.g, up = d.b, dens = 0.0;
		float ring = smoothstep(0.015, 0.20, wide), out1 = 1.0 - inside;
		// a soft halo under everything
		add += c * pow(wide, 1.5) * 0.62 * (out1 + inside * 0.10);
		if (mode == 1) {                                         // fire licking upward
			float n = fbm(vec2(P.x * 0.040, P.y * 0.024 - t * 3.4)), n2 = noise(vec2(P.x * 0.095, P.y * 0.052 - t * 6.0));
			float v = clamp(up * 1.70 - n * 1.18 - n2 * 0.46 + 0.02, 0.0, 1.0);
			vec3 f = mix(c * 0.45, c * 1.15, smoothstep(0.04, 0.42, v)); f = mix(f, k * 1.25, smoothstep(0.48, 0.92, v));
			add += f * smoothstep(0.0, 0.30, v) * (out1 + inside * 0.05);
			vec2 g = floor((P - vec2(sin(t * 3.0 + P.y * 0.03) * 6.0, t * 92.0)) / 7.0); float h = hash(g); if (h > 0.972) { vec2 q = fract((P - vec2(sin(t * 3.0 + P.y * 0.03) * 6.0, t * 92.0)) / 7.0) - 0.5; add += k * smoothstep(0.22, 0.0, length(q)) * smoothstep(0.02, 0.35, up) * 1.4; }
		} else if (mode == 2) {                                  // lightning crawling over the body
			float a = floor(t * 21.0), b = floor(t * 12.0 + 0.4);
			vec2 q = P * 0.046 + vec2(hash(vec2(a, 1.0)), hash(vec2(a, 7.0))) * 40.0, r = P * 0.027 + vec2(hash(vec2(b, 3.0)), hash(vec2(b, 5.0))) * 40.0;
			float z = pow(ridge(q + noise(q * 2.7) * 1.5), 26.0) + pow(ridge(r + noise(r * 3.1) * 1.7), 40.0) * 1.3;
			float fl = 0.70 + 0.45 * hash(vec2(a, 2.0));
			add += (k * z * 1.5 + c * z * 1.6) * ring * (out1 + inside * 0.55) * fl + c * smoothstep(0.10, 0.45, near) * out1 * 0.9 * fl;
		} else if (mode == 3) {                                  // frost and splinters
			float s = pow(ridge(P * 0.075), 7.0) * 0.9 + pow(ridge(P * 0.16 + 9.0), 9.0) * 0.6;
			vec2 g = floor(P / 5.0); float h = hash(g), tw = pow(max(0.0, sin(t * 5.0 + h * 60.0)), 10.0);
			add += c * smoothstep(0.10, 0.42, near) * out1 * 0.95 + k * s * smoothstep(0.05, 0.40, wide) * (out1 * 0.85 + inside * 0.30) + k * step(0.93, h) * tw * ring * 1.5;
			add += c * smoothstep(0.25, 0.9, noise(vec2(P.x * 0.028, P.y * 0.034 + t * 1.3))) * wide * 0.40;
		} else if (mode == 4) {                                  // black smoke with a burning rim
			float v = clamp(up * 1.35 + wide * 0.35 - fbm(vec2(P.x * 0.030, P.y * 0.022 - t * 1.5)) * 1.05, 0.0, 1.0);
			dens = smoothstep(0.0, 0.42, v) * 0.86 * out1; dk = c * 0.10;
			add += c * smoothstep(0.12, 0.46, near) * out1 * 0.85 + mix(c, k, 0.4) * smoothstep(0.05, 0.16, v) * (1.0 - smoothstep(0.16, 0.36, v)) * 0.55 * out1;
		} else if (mode == 5) {                                  // a skin of liquid
			float e = wide * 1.55 + (noise(P * 0.050 + vec2(t * 0.8, t * 1.1)) - 0.5) * 0.50 + (noise(P * 0.11 - vec2(t * 1.2, -t * 0.7)) - 0.5) * 0.16;
			float b = smoothstep(0.33, 0.40, e) * out1, l = exp(-pow((e - 0.385) * 30.0, 2.0)) * out1;
			dens = b * 0.42; dk = c * 0.55; add += k * l * 0.95 + c * b * 0.38 + k * pow(ridge(P * 0.055 + vec2(t * 0.6, t * 0.9)), 9.0) * b * 0.7;
		} else if (mode == 6) {                                  // pressed air running outward
			float l = pow(0.5 + 0.5 * sin(wide * 25.0 + t * 10.0 + noise(P * 0.032 + t) * 5.0), 7.0);
			float s = smoothstep(0.66, 0.95, noise(vec2(P.x * 0.018 - t * 5.0, P.y * 0.10)));
			add += mix(c, k, 0.5) * l * ring * out1 * 0.85 + k * s * ring * out1 * 0.6 + c * smoothstep(0.14, 0.46, near) * out1 * 0.6;
		} else if (mode == 7) {                                  // blocks of data
			vec2 b = floor(P / 7.0) * 7.0 + 3.5; vec3 q = texture2D(Tex, b / vec2(textureSize(Tex, 0))).rgb; float r = hash(b + floor(t * 9.0)), r2 = hash(b * 1.7 + floor(t * 5.0));
			vec2 e = abs(fract(P / 7.0) - 0.5); float bx = step(max(e.x, e.y), 0.40);
			add += mix(c, k, step(0.86, r)) * step(0.50 + 0.34 * r2, r + q.g * 0.55) * smoothstep(0.07, 0.30, q.g) * bx * out1 * 0.95;
			add += c * smoothstep(0.14, 0.46, near) * out1 * 0.85 + inside * c * 0.22 * step(0.5, fract(P.y / 4.0 - t * 3.0)) * 0.6;
		} else if (mode == 8) {                                  // light streaming up, motes
			float s = 0.42 + 0.58 * noise(vec2(P.x * 0.085, t * 1.2)), s2 = noise(vec2(P.x * 0.21, t * 2.1 + 5.0));
			add += (c * pow(up, 1.25) * s * 0.95 + k * pow(up, 2.2) * s * s2 * 0.75) * (out1 + inside * 0.12) + mix(c, k, 0.6) * smoothstep(0.16, 0.47, near) * out1 * 0.85;
			vec2 q = (P - vec2(sin(t * 1.6 + P.y * 0.02) * 9.0, t * 40.0)) / 10.0; float h = hash(floor(q)); if (h > 0.955) add += k * smoothstep(0.17, 0.0, length(fract(q) - 0.5)) * smoothstep(0.02, 0.3, up + wide) * (0.7 + 0.7 * sin(t * 7.0 + h * 90.0));
		} else if (mode == 9) {                                  // golden contour lines
			float l = pow(abs(fract(wide * 6.0 + t * 0.9) - 0.5) * 2.0, 16.0), l2 = smoothstep(0.42, 0.62, noise(P * 0.10 + vec2(t * 1.2, -t)));
			add += mix(c, k, 0.45) * l * l2 * ring * out1 * 1.15 + mix(c, k, 0.5) * smoothstep(0.18, 0.47, near) * out1 * 0.9;
			vec2 q = P / 6.0; float h = hash(floor(q) + floor(t * 3.0)); add += k * step(0.985, h) * ring * smoothstep(0.35, 0.0, length(fract(q) - 0.5));
		} else if (mode == 10) {                                 // dust and grit turning round the legs
			float v = clamp(wide * 1.75 - fbm(P * 0.045 + vec2(t * 0.9, -t * 0.25)) * 0.95, 0.0, 1.0);
			dens = smoothstep(0.02, 0.40, v) * 0.50 * out1; dk = c * 0.62; add += c * smoothstep(0.14, 0.46, near) * out1 * 0.75; float h = hash(floor((P + vec2(t * 60.0, 0.0)) / 4.0)); add += k * step(0.975, h) * ring * out1 * 0.8;
		} else if (mode == 12) {                                 // polished steel: glints race over the edge
			float g = pow(0.5 + 0.5 * sin((P.x + P.y * 0.7) * 0.050 - t * 7.5), 26.0);
			add += mix(c, k, 0.3) * smoothstep(0.12, 0.42, near) * out1 * 0.95 + k * g * (smoothstep(0.10, 0.5, near) * out1 * 1.5 + inside * 0.30);
		} else if (mode == 14) {                                 // a piece of night sky
			float v = smoothstep(0.03, 0.55, wide + (fbm(P * 0.030 + t * 0.4) - 0.5) * 0.30);
			dens = v * 0.72 * out1; dk = c * 0.13; vec2 g = floor(P / 4.0); float h = hash(g); add += mix(k, c, hash(g + 3.0) * 0.6) * step(0.955, h) * (0.35 + 0.65 * pow(0.5 + 0.5 * sin(t * 4.0 + h * 80.0), 3.0)) * v * out1;
			add += c * smoothstep(0.16, 0.47, near) * out1 * 0.95 + c * exp(-pow((wide - 0.16 - 0.03 * sin(t * 5.0)) * 26.0, 2.0)) * out1 * 0.45;
		} else {                                                 // calm waves of thought
			add += mix(c, k, 0.35) * pow(0.5 + 0.5 * sin(wide * 21.0 + t * 6.5), 5.0) * ring * out1 * 0.75 + c * smoothstep(0.14, 0.46, near) * out1 * 0.8;
		}
		// the light falls back onto the body from its edge
		float rim = pow(clamp((0.80 - near) * 2.6, 0.0, 1.0), 1.6) * inside;
		add += (c * rim * 0.70 + k * pow(rim, 3.0) * 0.45) + c * inside * 0.030;
		if (solid) { float n = fbm(P * 0.055 + (mode == 3 ? 0.0 : t * 0.7)); dk = mix(dk, c * (0.55 + 0.5 * n), inside); dens = max(dens, inside * 0.56); add += k * inside * pow(ridge(P * 0.07), 9.0) * 0.55; }
		// the game also masks out the hero when somebody glows behind him: those pixels are inside the mask but far from the glowing body
		float own = mix(1.0, smoothstep(0.26, 0.42, near), inside);
		add *= pw * own; dens *= min(pw, 1.0) * own;
		// light adds up, smoke covers
		float a = clamp(max(add.r, max(add.g, add.b)), 0.0, 1.0), q = a + dens * (1.0 - a);
		if (q < 0.004) discard;
		gl_FragColor = vec4(clamp((add + dk * dens * (1.0 - a)) / q, 0.0, 1.0), q);
		return;
	}
	gl_FragColor = d4 * vec4(1.0, 1.0, 1.0, 1.0 - inside);
}
