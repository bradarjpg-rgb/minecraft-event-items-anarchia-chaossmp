#version 330
#extension GL_ARB_separate_shader_objects : require

layout(std140) uniform DynamicTransforms {
    mat4 ModelViewMat;
    mat4 TextureMat;
    vec4 ColorModulator;
    vec3 ModelOffset;
};
layout(std140) uniform Projection {
    mat4 ProjMat;
};

uniform sampler2D Sampler0;

layout(location = 0) in vec2 texCoord0;
layout(location = 1) in vec4 vertexColor;
layout(location = 2) in vec2 guiPos;
layout(location = 3) flat in vec2 guiPosFlat;
layout(location = 4) flat in vec2 texCoordFlat;

layout(location = 0) out vec4 fragColor;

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
