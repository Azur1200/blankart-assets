// VHS effect as a shader
// basically just what we did before as a shader lul
// the bars are just the RR heat shader repurposed
// thanks "stackoverflow.com/a/4275343" for the pseudo random stuff for glsl
// and thanks "thndl.com/triangle-waves" and "gamedev.stackexchange.com/q/191829"
// for the maths since im super bad at stuff
// 0.159155 = 1/pi*2

uniform sampler2D tex;
uniform vec2 scr_resolution;
uniform vec2 scr_tex_size;
uniform float vhs_time;
uniform float vhs_rewind;

void main(void) {
	vec2 uv = gl_TexCoord[0].st;
	vec2 maxuv = scr_resolution / scr_tex_size;
	float y = (1.0 - uv.y);
	float ystep = floor(y * (800.0 / 2.0));
	float rand = fract(sin((ystep + vhs_time) * 12.9898 + 78.233) * 43758.5453);

	uv.x -= floor(rand * 128.0) / -22000.0;

	float updistort = (vhs_rewind > 0.5) ? 0.266667 : 0.16;
	float downdistort = updistort / 2.0;
	float downspd = (vhs_rewind > 0.5) ? 2.0 : 1.0;
	float upspd = (vhs_rewind > 0.5) ? 3.0 : 1.8;
	float downbar = max((1.0 - abs(2.0 * fract((vhs_time * downspd - y * 5.0) * 0.159155) - 1.0)) - 0.87, 0.0);
	float upbar = max((1.0 - abs(2.0 * fract(((vhs_time * -1.0) * upspd - y * 5.0) * 0.159155) - 1.0)) - 0.87, 0.0);

	uv.x -= downbar * downdistort;
	uv.x += upbar * updistort;
	uv.y = clamp(uv.y, 0.0, maxuv.y - 0.0001);
	uv.x = mod(uv.x, maxuv.x - 0.0001);

	vec4 color = texture2D(tex, uv);
	float downcol = step(0.00001, downbar);
	float upcol = step(0.00001, upbar);

	color.rgb = mix(color.rgb, color.rgb * (210.0 / 255.0), downcol);
	color.rgb = mix(color.rgb, color.rgb * (210.0 / 255.0), upcol);
	color.a = mix(color.a, color.a * (250.0 / 255.0), downcol);
	color.a = mix(color.a, color.a * (250.0 / 255.0), upcol);

	gl_FragColor = color;
}
