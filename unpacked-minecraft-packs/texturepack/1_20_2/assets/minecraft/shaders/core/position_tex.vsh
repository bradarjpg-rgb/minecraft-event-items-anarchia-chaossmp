#version 150

in vec3 Position;
in vec2 UV0;

uniform mat4 ModelViewMat;
uniform mat4 ProjMat;

out vec2 texCoord0;
out vec2 guiPos;
flat out vec2 guiPosFlat;
flat out vec2 texCoordFlat;

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    texCoord0 = UV0;
    guiPos = gl_Position.xy / vec2(ProjMat[0][0], ProjMat[1][1]);
    guiPosFlat = guiPos;
    texCoordFlat = UV0;
}
