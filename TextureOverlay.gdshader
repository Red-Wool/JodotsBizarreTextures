shader_type canvas_item;

uniform sampler2D overlayTexture : repeat_enable, filter_nearest_mipmap;
uniform bool scroll;

uniform float scroll_speed = 1.;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec2 uv = UV;
	uv /= TEXTURE_PIXEL_SIZE.y * 64.;
	float r = TEXTURE_PIXEL_SIZE.y / TEXTURE_PIXEL_SIZE.x;
	uv.x *= r;
	if (scroll){
		uv += TIME * scroll_speed;
	}

	COLOR = textureLod(overlayTexture, uv, 0.);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
