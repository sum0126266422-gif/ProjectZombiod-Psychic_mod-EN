#version 330
// EndEsper: second half of the spreading. r = close to the body, g = wide glow, b = how high above the body (what flames and smoke rise along).
// The first two pixels of the picture carry style, strength and time on to aim_outline_blit.
uniform sampler2D Texture;
uniform vec2 u_resolution;
uniform float u_radius = 0.5;
uniform vec4 u_color;

in vec4 vColor;
in vec2 vUV;

float hash(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
float noise(vec2 p) { vec2 i = floor(p), f = fract(p); f = f * f * (3.0 - 2.0 * f); return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y); }

void main()
{
	vec2 uv = vUV.xy;
	int mark = int(u_color.a * 255.0 + 0.5);
	if (mark >= 8 && mark < 72) {
		if (gl_FragCoord.y < 1.0 && gl_FragCoord.x < 2.0) { gl_FragColor = gl_FragCoord.x < 1.0 ? vec4(u_color.rgb, 1.0) : vec4(u_color.a, 128.0 / 255.0, 51.0 / 255.0, 1.0); return; }
		float py = 1.0 / u_resolution.y, px = 1.0 / u_resolution.x;
		vec3 c = texture2D(Texture, uv).rgb;
		vec3 q = c + texture2D(Texture, uv + vec2(0.0, 15.0 * py)).rgb + texture2D(Texture, uv + vec2(0.0, 30.0 * py)).rgb; for (int i = 1; i <= 4; i++) q += texture2D(Texture, uv - vec2(0.0, float(i) * 17.0 * py)).rgb;
		if (q.g + q.b < 0.004) { gl_FragColor = vec4(0.0, 0.0, 0.0, 1.0); return; }
		float n = c.r * 0.20, w = c.g * 0.10, up = c.b;
		for (int i = 1; i <= 4; i++) { float o = float(i) * 1.7 * py, k = 0.20 * exp(-float(i * i) * 0.13); n += (texture2D(Texture, uv + vec2(0.0, o)).r + texture2D(Texture, uv - vec2(0.0, o)).r) * k; }
		for (int i = 1; i <= 9; i++) { float o = (float(i) - 0.5) * 3.4 * py, k = 0.095 * exp(-float(i * i) * 0.030); w += (texture2D(Texture, uv + vec2(0.0, o)).g + texture2D(Texture, uv - vec2(0.0, o)).g) * k; }
		float t = u_color.b * 255.0 / 32.0 + float((mark - 8) % 16) / 512.0, H = 26.0 + 46.0 * u_color.g;
		float jit = hash(gl_FragCoord.xy + fract(t) * 17.0), n1 = noise(vec2(gl_FragCoord.x * 0.030, gl_FragCoord.y * 0.022 - t * 4.2)) - 0.5, n2 = noise(vec2(gl_FragCoord.x * 0.075 + 9.0, gl_FragCoord.y * 0.050 - t * 6.5)) - 0.5;
		for (int i = 0; i < 16; i++) {
			float d = (float(i) + jit) / 16.0, wob = (n1 * 34.0 + n2 * 14.0) * d * (0.4 + d);
			vec3 f = texture2D(Texture, uv + vec2(wob * px, -d * H * py)).rgb;                  // sharp at the body, softer and narrower the higher it gets
			up = max(up, mix(f.b, min(1.0, f.g * 1.22), smoothstep(0.0, 0.7, d)) * (1.0 - d));
		}
		gl_FragColor = vec4(min(n * 0.93, 1.0), min(w * 0.92, 1.0), up, 1.0);
		return;
	}
	float blur = u_radius / u_resolution.y;
	float sum = texture2D(Texture, uv).a;
	sum += texture2D(Texture, vec2(uv.x, uv.y - 4.0 * blur)).a;
	sum += texture2D(Texture, vec2(uv.x, uv.y - 3.0 * blur)).a;
	sum += texture2D(Texture, vec2(uv.x, uv.y - 2.0 * blur)).a;
	sum += texture2D(Texture, vec2(uv.x, uv.y - 1.0 * blur)).a;
	sum += texture2D(Texture, vec2(uv.x, uv.y + 1.0 * blur)).a;
	sum += texture2D(Texture, vec2(uv.x, uv.y + 2.0 * blur)).a;
	sum += texture2D(Texture, vec2(uv.x, uv.y + 3.0 * blur)).a;
	sum += texture2D(Texture, vec2(uv.x, uv.y + 4.0 * blur)).a;
	gl_FragColor = vec4(u_color.rgb, sum * u_color.a);
}
