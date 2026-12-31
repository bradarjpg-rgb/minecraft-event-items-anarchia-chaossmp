#version 330

#moj_import <minecraft:dynamictransforms.glsl>
#moj_import <minecraft:projection.glsl>

uniform sampler2D Sampler0;

in vec2 texCoord0;
in vec4 vertexColor;
in vec2 guiPos;
flat in vec2 guiPosFlat;
flat in vec2 texCoordFlat;

out vec4 fragColor;

void main() {
    vec4 color = texture(Sampler0, texCoord0) * vertexColor;
    if (color.a == 0.0) {
        discard;
    }
    if (ProjMat[3][3] > 0.5 && textureSize(Sampler0, 0) == ivec2(64, 64)) {
        vec2 texel = texCoord0 * 64.0;
        if (texel.y >= 8.0 && texel.y < 16.0 && ((texel.x >= 8.0 && texel.x < 16.0) || (texel.x >= 40.0 && texel.x < 48.0))) {
            float texelsPerGuiPixel = length((texCoord0 - texCoordFlat) * 64.0) / max(length(guiPos - guiPosFlat), 0.0001);
            if (texelsPerGuiPixel > 0.9 && texelsPerGuiPixel < 1.1) {
                discard;
            }
        }
    }
    fragColor = color * ColorModulator;
}
