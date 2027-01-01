#version 330
// EndEsper: same outline as the game's own. When the colour carries the mod's mark (alpha 8..71 of 255) the silhouette is spread
// into three soft fields instead; aim_outline_blit turns them into fire, lightning, frost ... that hug the body.
uniform sampler2D Texture;
uniform vec2 u_resolution;
uniform float u_radius = 0.5;
uniform vec4 u_color;

in vec4 vColor;
in vec2 vUV;

float A(vec2 uv) { return texture2D(Texture, uv).a; }

void main()
{
	vec2 uv = vUV.xy;
	int mark = int(u_color.a * 255.0 + 0.5);
	if (mark >= 8 && mark < 72) {
		float px = 1.0 / u_resolution.x;
		// most of the picture is nowhere near a body: a few wide steps are enough to know
		float q = A(uv); for (int i = 1; i <= 3; i++) { float o = float(i) * 10.0 * px; q += A(uv + vec2(o, 0.0)) + A(uv - vec2(o, 0.0)); }
		if (q < 0.002) { gl_FragColor = vec4(0.0, 0.0, 0.0, 1.0); return; }
		float c = A(uv), n = c * 0.20, w = c * 0.10, s = c * 0.4;
		for (int i = 1; i <= 4; i++) { float o = float(i) * 1.7 * px, k = 0.20 * exp(-float(i * i) * 0.13); n += (A(uv + vec2(o, 0.0)) + A(uv - vec2(o, 0.0))) * k; }
		for (int i = 1; i <= 9; i++) { float o = (float(i) - 0.5) * 3.4 * px, k = 0.095 * exp(-float(i * i) * 0.030); w += (A(uv + vec2(o, 0.0)) + A(uv - vec2(o, 0.0))) * k; }
		s += (A(uv + vec2(2.0 * px, 0.0)) + A(uv - vec2(2.0 * px, 0.0))) * 0.3;
		gl_FragColor = vec4(min(n * 0.93, 1.0), min(w * 0.92, 1.0), min(s, 1.0), 1.0);
		return;
	}
	float blur = u_radius / u_resolution.x;
	float sum = texture2D(Texture, uv).a;
	sum += texture2D(Texture, vec2(uv.x - 4.0 * blur, uv.y)).a;
	sum += texture2D(Texture, vec2(uv.x - 3.0 * blur, uv.y)).a;
	sum += texture2D(Texture, vec2(uv.x - 2.0 * blur, uv.y)).a;
	sum += texture2D(Texture, vec2(uv.x - 1.0 * blur, uv.y)).a;
	sum += texture2D(Texture, vec2(uv.x + 1.0 * blur, uv.y)).a;
	sum += texture2D(Texture, vec2(uv.x + 2.0 * blur, uv.y)).a;
	sum += texture2D(Texture, vec2(uv.x + 3.0 * blur, uv.y)).a;
	sum += texture2D(Texture, vec2(uv.x + 4.0 * blur, uv.y)).a;
	gl_FragColor = vec4(u_color.rgb, sum * u_color.a);
}
