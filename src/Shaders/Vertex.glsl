uniform float uTime;
uniform sampler2D uParlinTexture;

varying vec2 vUv;

vec2 rotation2D(vec2 uv, float angle) {
    float s = sin(angle);
    float c = cos(angle);
    mat2 m = mat2(c, -s, s, c);
    return m * uv;
}

void main() {
    vec3 newPosition = position;

    float twistPerlin = texture(uParlinTexture, vec2(0.5,uv.y*0.2 -uTime*0.005)).r;
    float angle =twistPerlin*10.0; // Change to control rotation
    vec2 rotated = rotation2D(vec2(position.x, position.z), angle);
    newPosition.x = rotated.x;
    newPosition.z = rotated.y;

    //wind
    vec2 windUv = vec2(
        texture(uParlinTexture, vec2(0.05,  uTime *0.01)).r-0.5,
        texture(uParlinTexture, vec2(0.25,  uTime *0.01)).r-0.5
    );
    windUv *= pow(uv.y,2.0) *10.0; // Adjust the strength of the wind effect
    newPosition.xz += windUv; // Adjust the strength of the wind effect


    gl_Position = projectionMatrix * modelViewMatrix * vec4(newPosition, 1.0);
    vUv = uv;
}
