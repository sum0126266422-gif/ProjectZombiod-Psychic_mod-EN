#version 330
uniform sampler2D DIFFUSE;

uniform float bgl_RenderedTextureWidth; //scene sampler width
uniform float bgl_RenderedTextureHeight; //scene sampler height
uniform float timer;
uniform float timerWrap;
uniform vec2 TextureSize;
uniform float Zoom;

uniform vec3 Light;
uniform float LightIntensity;
uniform float NightValue; //replaced timeofday.
uniform float Exterior;
uniform float NightVisionGoggles;
uniform float DesaturationVal;
uniform vec4 SearchMode;
uniform vec4 ScreenInfo;
uniform vec4 ParamInfo;
uniform vec4 VarInfo;

uniform float DrunkFactor;
uniform float BlurFactor;

in vec4 vColor;
in vec2 vUV;

// where the picture is really read from (the powers mod bends this; without effects it equals vUV)
vec2 gUV;

float width = bgl_RenderedTextureWidth;
float height = bgl_RenderedTextureHeight;

const vec3 AvgLumin = vec3(0.4, 0.4, 0.4);
const float permTexUnit = 1.0/256.0;		// Perm texture texel-size
const float permTexUnitHalf = 0.5/256.0;	// Half perm texture texel-size

const float grainamount = 0.0003; //grain amount
bool colored = false; //colored noise?
float coloramount = 1.0;
float grainsize = 1.0; //grain particle size (1.5 - 2.5)
float lumamount = 1.0; //

//nightvision:
float contrast2 = 0.5;
const vec3 lumvec = vec3(0.30, 0.59, 0.11);
float intensityAdjust = 1.3;

//blur options:
const float blur_pi = 6.28318530718; 	// Pi times 2
const float blur_directions = 16.0; 	// def. 16.0 - higher number is more slow
const float blur_quality = 3.0; 		// def. 3.0 - higher number is more slow
const float blur_size = 12.0; 			// def. 8.0

#include "util/math"

//a random texture generator, but you can also use a pre-computed perturbation texture
vec4 rnm(in vec2 tc)
{
    float noise =  sin(dot(tc + vec2(timer,timer),vec2(12.9898,78.233))) * 43758.5453;

	float noiseR =  fract(noise)*2.0-1.0;
	float noiseG =  fract(noise*1.2154)*2.0-1.0;
	float noiseB =  fract(noise*1.3453)*2.0-1.0;
	float noiseA =  fract(noise*1.3647)*2.0-1.0;

	return vec4(noiseR,noiseG,noiseB,noiseA);
}

float fade(in float t)
 {
	return t*t*t*(t*(t*6.0-15.0)+10.0);
}

float pnoise3D(in vec3 p)
{
	vec3 pi = permTexUnit*floor(p)+permTexUnitHalf; // Integer part, scaled so +1 moves permTexUnit texel
	// and offset 1/2 texel to sample texel centers
	vec3 pf = fract(p);     // Fractional part for interpolation

	// Noise contributions from (x=0, y=0), z=0 and z=1
	float perm00 = rnm(pi.xy).a ;
	vec3  grad000 = rnm(vec2(perm00, pi.z)).rgb * 4.0 - 1.0;
	float n000 = dot(grad000, pf);
	vec3  grad001 = rnm(vec2(perm00, pi.z + permTexUnit)).rgb * 4.0 - 1.0;
	float n001 = dot(grad001, pf - vec3(0.0, 0.0, 1.0));

	// Noise contributions from (x=0, y=1), z=0 and z=1
	float perm01 = rnm(pi.xy + vec2(0.0, permTexUnit)).a ;
	vec3  grad010 = rnm(vec2(perm01, pi.z)).rgb * 4.0 - 1.0;
	float n010 = dot(grad010, pf - vec3(0.0, 1.0, 0.0));
	vec3  grad011 = rnm(vec2(perm01, pi.z + permTexUnit)).rgb * 4.0 - 1.0;
	float n011 = dot(grad011, pf - vec3(0.0, 1.0, 1.0));

	// Noise contributions from (x=1, y=0), z=0 and z=1
	float perm10 = rnm(pi.xy + vec2(permTexUnit, 0.0)).a ;
	vec3  grad100 = rnm(vec2(perm10, pi.z)).rgb * 4.0 - 1.0;
	float n100 = dot(grad100, pf - vec3(1.0, 0.0, 0.0));
	vec3  grad101 = rnm(vec2(perm10, pi.z + permTexUnit)).rgb * 4.0 - 1.0;
	float n101 = dot(grad101, pf - vec3(1.0, 0.0, 1.0));

	// Noise contributions from (x=1, y=1), z=0 and z=1
	float perm11 = rnm(pi.xy + vec2(permTexUnit, permTexUnit)).a ;
	vec3  grad110 = rnm(vec2(perm11, pi.z)).rgb * 4.0 - 1.0;
	float n110 = dot(grad110, pf - vec3(1.0, 1.0, 0.0));
	vec3  grad111 = rnm(vec2(perm11, pi.z + permTexUnit)).rgb * 4.0 - 1.0;
	float n111 = dot(grad111, pf - vec3(1.0, 1.0, 1.0));

	// Blend contributions along x
	vec4 n_x = mix(vec4(n000, n001, n010, n011), vec4(n100, n101, n110, n111), fade(pf.x));

	// Blend contributions along y
	vec2 n_xy = mix(n_x.xy, n_x.zw, fade(pf.y));

	// Blend contributions along z
	float n_xyz = mix(n_xy.x, n_xy.y, fade(pf.z));

	// We're done, return the final noise value.
	return n_xyz;
}

//2d coordinate orientation thing
vec2 coordRot(in vec2 tc, in float angle)
{
	float aspect = width/height;
	float rotX = ((tc.x*2.0-1.0)*aspect*cos(angle)) - ((tc.y*2.0-1.0)*sin(angle));
	float rotY = ((tc.y*2.0-1.0)*cos(angle)) + ((tc.x*2.0-1.0)*aspect*sin(angle));
	rotX = ((rotX/aspect)*0.5+0.5);
	rotY = rotY*0.5+0.5;
	return vec2(rotX,rotY);
}

vec3 contrast(vec3 color, float amount)
{
    color.r = color.r - AvgLumin.r;
    color.g = color.g - AvgLumin.g;
    color.b = color.b - AvgLumin.b;
    color = color * amount;

    color.r = color.r + AvgLumin.r;
    color.g = color.g + AvgLumin.g;
    color.b = color.b + AvgLumin.b;

    return color;
}

// http://www.java-gaming.org/index.php?topic=35123.0
// GL_LINEAR filtering required

vec4 cubic(float v)
{
    vec4 n = vec4(1.0, 2.0, 3.0, 4.0) - v;
    vec4 s = n * n * n;
    float x = s.x;
    float y = s.y - 4.0 * s.x;
    float z = s.z - 4.0 * s.y + 6.0 * s.x;
    float w = 6.0 - x - y - z;
    return vec4(x, y, z, w) * (1.0/6.0);
}

vec4 textureBicubic(sampler2D sampler, vec2 texCoords)
{
//	vec2 texSize = textureSize(sampler, 0);
	vec2 texSize = TextureSize;
	vec2 invTexSize = 1.0 / texSize;

	texCoords = texCoords * texSize - 0.5;

	vec2 fxy = fract(texCoords);
	texCoords -= fxy;

	vec4 xcubic = cubic(fxy.x);
	vec4 ycubic = cubic(fxy.y);

	vec4 c = texCoords.xxyy + vec2(-0.5, +1.5).xyxy;

	vec4 s = vec4(xcubic.xz + xcubic.yw, ycubic.xz + ycubic.yw);
	vec4 offset = c + vec4(xcubic.yw, ycubic.yw) / s;

	offset *= invTexSize.xxyy;

	vec4 sample0 = texture2D(sampler, offset.xz);
	vec4 sample1 = texture2D(sampler, offset.yz);
	vec4 sample2 = texture2D(sampler, offset.xw);
	vec4 sample3 = texture2D(sampler, offset.yw);

	float sx = s.x / (s.x + s.y);
	float sy = s.z / (s.z + s.w);

	return mix(
		mix(sample3, sample2, sx),
		mix(sample1, sample0, sx),
		sy);
}

float blendOverlay(float base, float blend) {
	return base<0.5?(2.0*base*blend):(1.0-2.0*(1.0-base)*(1.0-blend));
}

vec3 blendOverlay(vec3 base, vec3 blend) {
	return vec3(blendOverlay(base.r,blend.r),blendOverlay(base.g,blend.g),blendOverlay(base.b,blend.b));
}

vec3 blendOverlay(vec3 base, vec3 blend, float opacity) {
	return (blendOverlay(base, blend) * opacity + base * (1.0 - opacity));
}

//blur outer regions SearchMode
vec3 blur(in vec3 col, in float alpha) {
	vec2 rad = blur_size/ScreenInfo.xy;

	vec2 uv = gUV;
	vec3 c = texture2D(DIFFUSE, uv).rgb;

	for( float d=0.0; d<blur_pi; d+=blur_pi/blur_directions)
	{
		for(float i=1.0/blur_quality; i<=1.01; i+=1.0/blur_quality)
		{
			c += texture2D( DIFFUSE, uv+vec2(cos(d),sin(d))*rad*i).rgb;
		}
	}

	c /= (blur_quality * (blur_directions + 1));
	c = clamp(c,0.0,1.0);
	return (col*(1.0-alpha))+(c*alpha);
}

//alpha value for SearchMode circle
float searchCircle(in float rad, in vec2 coord, in float zoom) {
	vec2 center = vec2(0.5, 0.5);
	//right click view in distance mod:
	center.x -= (ScreenInfo.z)/ScreenInfo.x;
	center.y += (ScreenInfo.w)/ScreenInfo.y;
	float dist = distance(coord.xy, center);
	dist *= ScreenInfo.x;
	//ParamInfo.y == TileWidth (64 or 32 depending on Core.TileSize), ParamInfo.z == the radius of transition gradient (already in correct pixel amount)
	//float baseAlpha = smoothstep( max(0.0,(rad*ParamInfo.y)-ParamInfo.z), (rad*ParamInfo.y)+ParamInfo.z, dist);
	return smoothstep( max(0.0,(rad*ParamInfo.y)-ParamInfo.z), (rad*ParamInfo.y)+ParamInfo.z, dist); //clamp(alpha*baseAlpha, 0.0, ParamInfo.w); //alpha + ((1.0-alpha)*baseAlpha);assd
}

//SearchMode.xy = alpha, radius, SearchMode.zw = OffscreenLeft and Top, ParamInfo.x = zoom value
//ScreenInfo.xy = screenwidth & height, ScreenInfo.zw = Rightclickoff X & Y
vec3 screenWorld(in vec3 pixel, in vec3 noise) {
	float circleAlpha = 0.0;
	vec3 Diffuse = vec3(1,1,1);
	if(VarInfo.x==0.0) {
		Diffuse = desaturate(pixel, DesaturationVal);
	} else {
		vec2 coord = (vec2(gl_FragCoord.x-SearchMode.z, gl_FragCoord.y-SearchMode.w+(56.0/ParamInfo.x)) * ParamInfo.x) / ScreenInfo.xy;
		circleAlpha = searchCircle(SearchMode.y, coord, ParamInfo.x);
		Diffuse = blur(pixel, circleAlpha*SearchMode.x);
		Diffuse = desaturate(Diffuse, max(DesaturationVal,circleAlpha*ParamInfo.w));
		Diffuse *= (1.0-(VarInfo.y*circleAlpha));
	}

	//Diffuse = blendOverlay(Diffuse,Light,LightIntensity*Exterior);
	Diffuse = clamp(Diffuse, 0.0, 1.0);
	float intensity = (0.299 * Diffuse.r) + (0.587 * Diffuse.g) + (0.114 * Diffuse.b);

	vec3 col = contrast(desaturate(Diffuse, 0.1), 1.2);
	float invintensity = 1.0 - intensity;
	invintensity = invintensity * invintensity;

	//col = col+((noise*(grainamount+((0.010-grainamount)*circleAlpha))) * (invintensity * 5.0));
	col = col+((noise*grainamount) * (invintensity * 5.0));

	return col;
}

vec3 screenNightvision(in vec3 pixel, in vec3 noise) {
	vec3 Diffuse = pixel;
	float intensity = (0.299 * Diffuse.r) + (0.587 * Diffuse.g) + (0.114 * Diffuse.b);

	Diffuse = mix(Diffuse, vec3(intensity), (NightValue*0.8) * (1.0 - intensity));
	Diffuse = ((1.0 - NightValue) * Diffuse) + (NightValue * Diffuse*Diffuse) * 1.5;

	Diffuse.rg -= NightValue * 0.25 * (1.0 - intensity);
	Diffuse.b +=  (NightValue * 0.25 * (1.0 - intensity));

	vec3 col = contrast(desaturate(Diffuse, 0.1), 1.2);
	float invintensity = 1.0 - intensity;
	invintensity = invintensity * invintensity;

	col.rg+=0.45;
	col = col*1.9+((noise*0.015) * (invintensity * 5.0));//col = col+((noise*grainamount) * (invintensity * 5.0));

	float intensity2 = dot(lumvec,col) ;

	// adjust contrast - 0...1
	intensity2 = clamp(contrast2 * (intensity2 - 0.5) + 0.5, 0.0, 1.0);

	// final green result 0...1
	float green = clamp(intensity2 / 0.59, 0.0, 1.0) * intensityAdjust;

	// vision color - getting green max
	vec3 visionColor = vec3(0.0,green,0.0); //vec3(0,green,0);//vec3(0.1, 0.95, 0.2);

	// final color
	col = col * visionColor;

	return col;
}

//alpha value for drunk effect
float drunkBoundaries(in vec2 coord) {
	vec2 center = vec2(0.5, 0.5);

	//right click view in distance mod:
	center.x -= (ScreenInfo.z)/ScreenInfo.x;
	center.y += (ScreenInfo.w)/ScreenInfo.y;

	float distX = distance(coord.x - (0.5 - center.x), center.x);
	float distY = distance(coord.y - (0.5 - center.y), center.y);

	float aXret = 1.0;
	float aYret = 1.0;

	aXret = (distX) / 0.5;
	aYret = (distY) / 0.5;

	return 1 - max(aXret, aYret);
}

float drunkCircle(in vec2 coord) {
	vec2 center = vec2(0.5, 0.5);

	//right click view in distance mod:
	center.x -= (ScreenInfo.z)/ScreenInfo.x;
	center.y += (ScreenInfo.w)/ScreenInfo.y;
	float dist = distance(coord.xy, center);
	dist *= ScreenInfo.x;

	//hardcoded values so it's not relying on searchmode
	float gradientWidth = 20;
	float gradientWidthAlpha = (gradientWidth * 64.0) / 2.0;

	return smoothstep( max(0.0,(gradientWidth)-gradientWidthAlpha), (gradientWidth)+gradientWidthAlpha, dist);
}

vec3 drunkenDeform(in vec3 pixel, in vec3 noise) {
	vec3 col = clamp(pixel, 0.0, 1.0);

	vec2 UV =  gUV;

//		vec2 coord = (vec2(gl_FragCoord.x, gl_FragCoord.y+(56.0/ParamInfo.x)) * ParamInfo.x) / ScreenInfo.xy;
	vec2 coord = (vec2(gl_FragCoord.x-SearchMode.z, gl_FragCoord.y-SearchMode.w) * ParamInfo.x) / ScreenInfo.xy;

	float circleAlpha = drunkCircle(coord);
	float drunkAlpha = drunkBoundaries(coord);
	float drunkAlphaB = drunkAlpha * circleAlpha;

	float jiggle1 = 7.3;
	float jiggle2 = 13.3;
	float jiggleMag = 0.005 * DrunkFactor;

	vec2 coord2 = UV + ((jiggleMag) * vec2(cos(timer/(timerWrap * jiggle1)), sin(timer/(timerWrap * jiggle2))) / ParamInfo.x);
	vec2 coord3 = UV + ((jiggleMag) * vec2(cos(timer/(timerWrap * jiggle2)), sin(timer/(timerWrap * jiggle1))) / ParamInfo.x);

	vec3 pixel2 = textureBicubic(DIFFUSE, coord2).xyz;
	vec3 pixel3 = textureBicubic(DIFFUSE, coord3).xyz;

	vec3 pixelBlur = blur(col, DrunkFactor);

	col = mix(col, pixel2, drunkAlphaB);
	col = mix(col, pixel3, drunkAlphaB);
	col = mix(col, pixelBlur, (1-drunkAlpha));

	col = clamp(col, 0, 1);

	return col;
}

float blurCircle(in vec2 coord, in float rad) {
	vec2 center = vec2(0.5, 0.5);

	//right click view in distance mod:
	center.x -= (ScreenInfo.z)/ScreenInfo.x;
	center.y += (ScreenInfo.w)/ScreenInfo.y;
	float dist = distance(coord.xy, center);
	dist *= ScreenInfo.x;


	//hardcoded values so it's not relying on searchmode

	float radiusPixelW = (rad * 64.0) / 2.0;
	float gradPixelW = (radiusPixelW * 3.0) * ParamInfo.x;

	float gradientWidth = gradPixelW * (rad / 32.0 / ParamInfo.x);
	float gradientWidthAlpha = (gradientWidth * 64.0) / 2.0;

	return smoothstep( max(0.0,(gradientWidth)-gradientWidthAlpha), (gradientWidth)+gradientWidthAlpha, dist);
}

// my glasses!
vec3 screenBlur(in vec3 pixel, in bool shortSight) {
	vec3 col = clamp(pixel, 0.0, 1.0);

	vec2 coord = (vec2(gl_FragCoord.x-SearchMode.z, gl_FragCoord.y-SearchMode.w) * ParamInfo.x) / ScreenInfo.xy;

	float circleAlpha = blurCircle(coord, 3);

	col = blur(col, (BlurFactor) * circleAlpha);

	return col;
}


// =====================================================================
//  EndEsper: picture effects of the powers mod. The mod paints a strip of small coloured cells into the top left corner of the world
//  picture; they carry the numbers. No strip -> nothing below runs and the picture is exactly the game's own.
// =====================================================================
const float CELL = 4.0;
vec2 eTex, eTL, eDU, eScr;
float eSgn;
vec3 eCell(int i) { return texture2D(DIFFUSE, eTL + vec2((float(i) + 0.5) * CELL / eTex.x, eSgn * 0.5 * CELL / eTex.y)).rgb; }
float e16(vec2 v) { return (floor(v.x * 255.0 + 0.5) * 256.0 + floor(v.y * 255.0 + 0.5)) / 65535.0; }
float eHash(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
float eNoise(vec2 p) { vec2 i = floor(p), f = fract(p); f = f * f * (3.0 - 2.0 * f); return mix(mix(eHash(i), eHash(i + vec2(1.0, 0.0)), f.x), mix(eHash(i + vec2(0.0, 1.0)), eHash(i + vec2(1.0, 1.0)), f.x), f.y); }
// picture position (0..1, from the top left) -> texture position; the strip itself is never shown
vec2 eUV(vec2 p) { p = clamp(p, 0.0005, 0.9995); vec2 u = eTL + vec2(p.x * eScr.x * eDU.x, -p.y * eScr.y * eDU.y); float d = (u.y - eTL.y) * eSgn; float m = (CELL + 2.0) / eTex.y; if (d < m) u.y = eTL.y + eSgn * m; return u; }
vec3 eTap(vec2 p) { return texture2D(DIFFUSE, eUV(p)).rgb; }

// ---- film layer: camera, depth of field, light shafts, lens streaks, colour grading, impact frames ----
float eLum(vec3 c) { return dot(c, vec3(0.299, 0.587, 0.114)); }
vec3 eSoft(vec3 b, vec3 l) { return mix(b * (l * 2.0), 1.0 - (1.0 - b) * (2.0 - 2.0 * l), step(0.5, l)); }

vec3 esperGrade(vec3 col, vec2 P, float asp, float inv, float gray, float keepR, float r1, float r2, float gr, float soft, vec2 ctr, vec3 tint, float ts, float vig, float scan, float bsod, float tm, float gl)
{
	vec2 d = (P - ctr) * vec2(asp, 1.0);
	float r = length(d * vec2(1.0, 1.35));
	// colour drains outward from the centre; right around the caster it stays
	float g = gray * (1.0 - smoothstep(gr - soft - 0.02, gr + 0.001, r)) * smoothstep(keepR * 0.72, keepR + 0.001, r);
	float l = dot(col, vec3(0.299, 0.587, 0.114));
	col = mix(col, vec3(l) * vec3(0.94, 0.97, 1.05), g);
	// the ring in which every colour is turned around
	float band = smoothstep(r2 - 0.03, r2 + 0.03, r) * (1.0 - smoothstep(r1 - 0.012, r1 + 0.012, r));
	col = mix(col, 1.0 - col, inv * band);
	float edge = exp(-pow((r - r1) * 34.0, 2.0)) + 0.6 * exp(-pow((r - r2) * 34.0, 2.0));
	col += edge * inv * vec3(0.55, 0.65, 0.95);
	l = dot(col, vec3(0.299, 0.587, 0.114));
	col = mix(col, l * tint * 1.7 + col * tint * 0.45, ts);
	vec2 v = (P - 0.5) * vec2(min(asp, 1.9) / 1.78, 1.0);
	col *= 1.0 - vig * smoothstep(0.28, 0.80, length(v));
	if (scan > 0.001) { col *= 1.0 - scan * 0.30 * step(0.5, fract(gl_FragCoord.y / 3.0)); col += scan * 0.05 * exp(-pow((fract(P.y - tm * 0.11) - 0.5) * 16.0, 2.0)) * vec3(0.4, 1.0, 1.0); }
	if (gl > 0.30) { float n = eHash(floor(P * vec2(90.0, 50.0)) + floor(tm * 23.0)); if (n > 1.0 - (gl - 0.30) * 0.045) col = mix(col, vec3(eHash(vec2(n, 1.0)), 0.95, 1.0) * step(0.35, eHash(vec2(n, 7.0))), 0.75); }
	if (bsod > 0.001) col = mix(col, vec3(0.0, 0.40, 0.78) * (0.75 + 0.35 * l), bsod);
	return clamp(col, 0.0, 1.0);
}

void main()
{
	gUV = vUV.st;
	eTex = vec2(textureSize(DIFFUSE, 0));
	eScr = ScreenInfo.xy / max(ParamInfo.x, 0.05);          // ScreenInfo counts the camera distance in, the picture itself always has the size of the window
	eDU = vec2(dFdx(vUV.x), dFdy(vUV.y));
	eTL = vUV - eDU * gl_FragCoord.xy + vec2(0.0, eDU.y * eScr.y);
	eSgn = eDU.y > 0.0 ? -1.0 : 1.0;
	vec3 sig = eCell(0) * 255.0;
	bool on = abs(sig.r - 83.0) < 2.0 && abs(sig.g - 171.0) < 2.0 && abs(sig.b - 29.0) < 2.0;

	vec2 rotCoordsR = coordRot(vUV.st, timer + 1.425);
	vec3 noise = vec3(pnoise3D(vec3(rotCoordsR * vec2(width / grainsize, height / grainsize), 0.0)));
	vec3 pixel;
	vec3 add = vec3(0.0);
	float dark = 1.0;
	vec3 c1, c2, c3, c4, c5, c6, c7, c8, c9;
	vec2 P = vec2(gl_FragCoord.x / eScr.x, 1.0 - gl_FragCoord.y / eScr.y), P0 = P;
	float asp = eScr.x / eScr.y, tm = 0.0;
	bool film = false; vec2 P1 = P;
	vec3 f1 = vec3(0.0), f2 = f1, f3 = f1, f4 = f1, f5 = f1, f6 = f1, f7 = f1, f8 = f1, f9 = f1, f10 = f1, f11 = f1, f12 = f1, f13 = vec3(1.0), f14 = f1;
	if (!on) pixel = textureBicubic(DIFFUSE, gUV).xyz;
	else {
		c1 = eCell(1); c2 = eCell(2); c3 = eCell(3); c4 = eCell(4); c5 = eCell(5); c6 = eCell(6); c7 = eCell(7); c8 = eCell(8); c9 = eCell(9);
		vec3 c10 = eCell(10);
		tm = e16(c10.rg) * 64.0;
		int nb = int(c10.b * 255.0 + 0.5);
		float gl = c5.b, split = c8.g * 0.012 + gl * 0.010;
		int fb = 11 + nb * 3; vec3 fs = eCell(fb) * 255.0;
		film = abs(fs.r - 97.0) < 2.0 && abs(fs.g - 23.0) < 2.0 && abs(fs.b - 151.0) < 2.0;
		if (film) {
			f1 = eCell(fb + 1); f2 = eCell(fb + 2); f3 = eCell(fb + 3); f4 = eCell(fb + 4); f5 = eCell(fb + 5); f6 = eCell(fb + 6); f7 = eCell(fb + 7); f8 = eCell(fb + 8); f9 = eCell(fb + 9); f10 = eCell(fb + 10); f11 = eCell(fb + 11); f12 = eCell(fb + 12); f13 = eCell(fb + 13); f14 = eCell(fb + 14);
			vec2 fc = vec2(e16(f2.rg), e16(f3.rg)) * 3.0 - 1.0; float zm = 1.0 + e16(f1.rg), an = (f1.b - 128.0 / 255.0) * 0.70;
			vec2 q = (P - fc) * vec2(asp, 1.0) / zm; q = mat2(cos(an), -sin(an), sin(an), cos(an)) * q;
			P = fc + q / vec2(asp, 1.0) + (vec2(f2.b, f3.b) - 128.0 / 255.0) * 0.16;
			P1 = P;
		}
		// torn lines and shifted blocks
		if (gl > 0.001) {
			float row = floor(P.y * (18.0 + 30.0 * eHash(vec2(floor(tm * 9.0), 3.0)))), n = eHash(vec2(row, floor(tm * 17.0)));
			if (n > 1.0 - gl * 0.55) P.x += (eHash(vec2(row, floor(tm * 17.0) + 5.0)) - 0.5) * gl * 0.16;
			vec2 b = floor(P * vec2(14.0, 9.0)); if (eHash(b + floor(tm * 11.0)) > 1.0 - gl * 0.16) P += (vec2(eHash(b + 1.7), eHash(b + 9.2)) - 0.5) * gl * 0.10;
		}
		if (c9.r > 0.002) { float q = mix(420.0, 26.0, sqrt(c9.r)); vec2 cells = vec2(q * asp, q) * 0.5; P = (floor(P * cells) + 0.5) / cells; }
		for (int i = 0; i < nb; i++) {
			vec3 a = eCell(11 + i * 3), b = eCell(12 + i * 3), c = eCell(13 + i * 3);
			vec2 ctr = vec2(e16(a.rg), e16(b.rg)) * 3.0 - 1.0;
			float s = a.b, w = max(b.b * 0.5, 0.004), R = e16(c.rg) * 3.0;
			int kind = int(c.b * 255.0 + 0.5);
			vec2 d = (P - ctr) * vec2(asp, 1.0);
			if (kind == 2) d.y *= 2.0;
			float r = max(length(d), 0.0001);
			vec2 dir = d / r, off = vec2(0.0);
			if (kind <= 2) {                                                // a wall of pressed air running outward
				float t = (r - R) / w;
				if (abs(t) < 1.6) { float f = exp(-t * t * 3.2); off = -dir * f * s * w * 0.75; add += vec3(0.75, 0.88, 1.0) * f * s * 0.10 * (0.4 + 0.6 * max(0.0, -dir.y)); split += f * s * 0.004; }
			} else if (kind == 3) {                                       // a black hole: light runs around it
				float E = R * R * 3.4 * s, q = r - E / r;
				float an = s * 2.6 * exp(-r / (R * 2.4));
				vec2 e = mat2(cos(an), -sin(an), sin(an), cos(an)) * dir * q;
				off = e - d;
				dark *= 1.0 - s * (1.0 - smoothstep(R * 0.86, R * 1.02, r));
				float ph = exp(-pow((r - R * 1.10) / (R * 0.075 + 0.0008), 2.0)); add += ph * s * vec3(1.0, 0.86, 0.72) * (0.65 + 0.6 * dir.x);
			} else if (kind == 4) {                                       // whirl
				float an = s * 7.0 * exp(-r * r / (R * R) * 2.2); off = mat2(cos(an), -sin(an), sin(an), cos(an)) * d - d;
			} else if (kind == 5) {                                       // hot air
				float m = s * (1.0 - smoothstep(R * 0.25, R, r)); if (m > 0.0) off = (vec2(eNoise(vec2(P.x * asp * 46.0, P.y * 46.0 + tm * 5.0)), eNoise(vec2(P.x * asp * 46.0 + 31.0, P.y * 40.0 + tm * 6.0))) - 0.5) * m * 0.018;
			} else if (kind == 6) {                                       // the picture itself breaks like glass
				float m = s * (1.0 - smoothstep(R * 0.85, R, r));
				if (m > 0.0) {
					vec2 q = d * 9.0, ip = floor(q), best = vec2(0.0); float f1 = 9.0, f2 = 9.0;
					for (int yy = -1; yy <= 1; yy++) for (int xx = -1; xx <= 1; xx++) { vec2 g = vec2(float(xx), float(yy)), o = vec2(eHash(ip + g), eHash(ip + g + 41.0)); float z = length(g + o - fract(q)); if (z < f1) { f2 = f1; f1 = z; best = ip + g; } else if (z < f2) f2 = z; }
					vec2 h = vec2(eHash(best + 3.1), eHash(best + 8.7)) - 0.5; off = h * m * 0.11 + dir * m * 0.02;
					float crack = 1.0 - smoothstep(0.0, 0.075, f2 - f1); add += (crack * 0.65 + max(0.0, h.x) * 0.16) * m * vec3(0.85, 0.92, 1.0); dark *= 1.0 - m * max(0.0, -h.y) * 0.4;
				}
			}
			if (kind == 2) off.y *= 0.5;
			P += off / vec2(asp, 1.0);
		}
		gUV = eUV(P);
		if (split > 0.0004) { vec2 q = (P - 0.5) * split * 1.6 + vec2(split * 0.5, 0.0); pixel = vec3(eTap(P + q).r, textureBicubic(DIFFUSE, gUV).g, eTap(P - q).b); }
		else pixel = textureBicubic(DIFFUSE, gUV).xyz;
		vec2 ctr = vec2(e16(c5.rg), e16(c6.rg)) * 3.0 - 1.0;
		if (c8.b > 0.002) {                                              // everything streaks away from the centre
			vec2 q = (ctr - P) * c8.b * 0.20; vec3 z = pixel; float j = eHash(gl_FragCoord.xy) * 0.09;
			for (int i = 1; i < 11; i++) z += eTap(P + q * (float(i) / 11.0 + j)); pixel = mix(pixel, z / 11.0, smoothstep(0.03, 0.35, length((P - ctr) * vec2(asp, 1.0))));
		}
		if (film) {
			vec2 fc = vec2(e16(f2.rg), e16(f3.rg)) * 3.0 - 1.0; float jit = eHash(gl_FragCoord.xy + tm);
			int nD = int(8.5 + 10.0 * c9.b), nR = int(10.5 + 14.0 * c9.b), nS = int(7.5 + 6.0 * c9.b), nM = int(5.5 + 4.0 * c9.b);          // samples follow the setting "how many effects"
			if (f4.g > 0.004) {                                            // depth of field: far from the hero the picture goes soft
				float b = f4.g * smoothstep(f4.b * 0.9, f4.b * 0.9 + 0.42, length((P1 - fc) * vec2(asp, 1.35)));
				if (b > 0.01) { vec3 z = pixel; float k = 1.0; for (int i = 0; i < nD; i++) { float a = (float(i) + jit) * 2.39996, q = sqrt((float(i) + 0.5) / float(nD)); vec3 t = eTap(P + vec2(cos(a) / asp, sin(a)) * q * b * 0.0135); float w = 1.0 + 2.5 * smoothstep(0.72, 1.0, eLum(t)); z += t * w; k += w; } pixel = mix(pixel, z / k, min(1.0, b * 3.0)); }
			}
			if (f10.b > 0.004) {                                           // the camera is torn along: motion blur
				vec2 dir = (f10.rg - 128.0 / 255.0) * 2.0 * f10.b * 0.05; vec3 z = pixel; for (int i = 1; i < nM; i++) z += eTap(P + dir * ((float(i) + jit) / float(nM) - 0.5)); pixel = z / float(nM);
			}
			if (f4.r > 0.004) {                                            // shafts of light out of the bright middle
				vec2 rc = vec2(e16(f5.rg), e16(f6.rg)) * 3.0 - 1.0; vec2 st = (rc - P) * 0.80 / float(nR), q = P + st * jit; float w = 1.0, wd = pow(0.945, 26.0 / float(nR)); vec3 z = vec3(0.0);
				for (int i = 0; i < nR; i++) { vec3 t = eTap(q); z += t * smoothstep(0.62, 1.0, max(t.r, max(t.g, t.b))) * w; w *= wd; q += st; }
				add += z / float(nR) * f4.r * 4.2 * (1.0 - smoothstep(0.25, 1.25, length((P - rc) * vec2(asp, 1.0))));
			}
			if (f6.b > 0.004) {                                            // bright points draw long blue lines, like an anamorphic lens
				vec3 z = vec3(0.0); float g14 = 14.0 / float(nS); for (int i = 1; i <= nS; i++) { float o = (float(i) + jit * 0.9 - 0.4) * 0.0125 * g14, w = exp(-float(i) * 0.17 * g14) * g14; vec3 a = eTap(P + vec2(o, 0.0)), b = eTap(P - vec2(o, 0.0)); z += (a * smoothstep(0.84, 1.0, eLum(a)) + b * smoothstep(0.84, 1.0, eLum(b))) * w; }
				add += z * vec3(0.42, 0.66, 1.0) * f6.b * 0.34;
			}
		}
		if (c3.b > 0.002) {                                              // bright things glow into their surroundings
			vec3 g = vec3(0.0); float k = 0.0;
			int nB = int(8.5 + 12.0 * c9.b); float jb = eHash(gl_FragCoord.xy * 1.37 + tm) * 1.2;
			for (int i = 0; i < nB; i++) { float a = float(i) * 2.39996 + jb, q = sqrt((float(i) + 0.6) / float(nB)); vec3 t = eTap(P + vec2(cos(a) / asp, sin(a)) * q * 0.052); float l = max(t.r, max(t.g, t.b)), u = 1.0 - q * 0.75; g += t * smoothstep(0.76, 1.0, l) * u; k += u; }
			add += g / k * c3.b * 1.55;
		}
	}
	vec3 col = pixel;
	if (DrunkFactor > 0.0) col = drunkenDeform(pixel, noise);
	if (BlurFactor > 0.0) col = screenBlur(col, true);
	if (NightVisionGoggles < 0.5) col = screenWorld(col, noise);
	else col = screenNightvision(col, noise);
	if (on) {
		col = clamp(col * dark, 0.0, 1.0); add = 1.0 - exp(-add * 1.12); col = 1.0 - (1.0 - col) * (1.0 - add);          // light is laid over the picture without ever burning out to flat white
		col = esperGrade(col, P0, asp, c1.r, c1.g, c1.b, e16(c2.rg) * 3.0, e16(c3.rg) * 3.0, e16(c4.rg) * 3.0, c2.b * 0.8, vec2(e16(c5.rg), e16(c6.rg)) * 3.0 - 1.0, c7, c8.r, c4.b, c6.b, c9.g, tm, c5.b);
		if (film) {
			float l = eLum(col), m = f9.r;
			if (m > 0.004) {                                                // two-tone film look: cold shadows, warm lights, or the colours of the element
				vec3 g = eSoft(col, mix(f7, f8, smoothstep(0.12, 0.78, l))); g = mix(vec3(eLum(g)), g, f9.b * 2.0); g = (g - 0.42) * (1.0 + f9.g * 0.55) + 0.42; col = mix(col, clamp(g, 0.0, 1.0), m);
			}
			if (f14.r > 0.004) { float w = smoothstep(0.70, 1.0, min(col.r, min(col.g, col.b))); col *= mix(vec3(1.0), f13, w * f14.r); }          // the brightest parts take on the colour of the element
			if (f12.b > 0.002) { vec3 g = col * (1.0 + f12.b * 1.7) + f13 * f12.b * 0.16; float m = max(g.r, max(g.g, g.b)); g *= m > 0.86 ? (0.86 + 0.14 * (1.0 - exp(-(m - 0.86) / 0.14))) / m : 1.0; col = mix(g, f13, f12.b * f12.b * 0.35); }          // flash: over-lit like film, shapes stay readable
			col *= 0.35 + f12.g * 1.30;                                     // exposure, 0.5 = as it is
			if (f11.r > 0.004) {                                            // impact frame: two tones and speed lines, like a drawn picture
				vec2 fc = vec2(e16(f2.rg), e16(f3.rg)) * 3.0 - 1.0, d = (P0 - fc) * vec2(asp, 1.0); float a = atan(d.y, d.x), r = length(d);
				float n = eNoise(vec2(a * 34.0, floor(tm * 24.0) * 7.0)) * 0.6 + eNoise(vec2(a * 91.0, floor(tm * 24.0) * 3.0)) * 0.4;
				float li = smoothstep(0.60, 0.78, n) * smoothstep(0.24, 0.55, r) * f11.b;
				float v = smoothstep(f11.g - 0.05, f11.g + 0.05, eLum(col) + li * 0.9); vec3 ink = mix(vec3(0.02, 0.02, 0.05) + f8 * 0.03, vec3(1.0), v); ink = mix(ink, f8, smoothstep(0.35, 0.6, abs(v - 0.5) * -1.0 + 0.6)); col = mix(col, ink, f11.r);
			}
			if (f12.r > 0.002) { float h = f12.r * 0.17; col *= smoothstep(h - 0.0012, h + 0.0012, P0.y) * smoothstep(h - 0.0012, h + 0.0012, 1.0 - P0.y); }
			if (f5.b > 0.002) col += (eHash(gl_FragCoord.xy * 0.71 + fract(tm * 7.13) * 91.0) - 0.5) * f5.b * 0.16 * (1.0 - 0.6 * l);
			col = clamp(col, 0.0, 1.0);
		}
	}
	gl_FragColor = vec4(col, 1.0);
}
