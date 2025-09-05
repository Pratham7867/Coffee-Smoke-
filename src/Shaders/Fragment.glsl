uniform float uTime; 
uniform sampler2D  uParlinTexture; 
varying vec2 vUv; 


void main(){
     vec2 smokeUv= vUv*0.5;
     smokeUv.x +=0.4;
     smokeUv.y +=0.3;
     smokeUv.y -=uTime*0.03;
    float smoke = texture(uParlinTexture,smokeUv).r;
     
     // Remap
     smoke = smoothstep(0.4,1.0,smoke);

     //Edge
     smoke *= smoothstep(0.0,0.1,vUv.x);
     smoke *= smoothstep(1.0,0.9,vUv.x);
     smoke *= smoothstep(0.0,0.1,vUv.y);
     smoke *= smoothstep(1.0,0.4,vUv.y);

    gl_FragColor=vec4(0.6,0.4,0.2,smoke);
    // gl_FragColor=vec4(1.6,1.3,0.2,smoke);
    #include <tonemapping_fragment>
    #include <colorspace_fragment>
}