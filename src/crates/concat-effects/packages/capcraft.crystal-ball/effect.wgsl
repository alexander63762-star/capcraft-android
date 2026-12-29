struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let centre = vec2<f32>(0.5 * aspect, 0.46);
    let d = p - centre;
    let r = length(d);
    let ball = 1.0 - smoothstep(0.24, 0.255, r);
    let mist = 0.5 + 0.5 * sin(d.x * 18.0 + sin(d.y * 15.0 + t * 1.2) * 3.0);
    let tint = mix(params.color.rgb, vec3<f32>(0.6, 0.9, 1.0), mist);
    let shine = exp(-length(d - vec2<f32>(-0.09, -0.1)) / 0.05);
    return vec4<f32>(mix(c.rgb, tint, ball * a * 0.55) + vec3<f32>(1.0) * shine * ball * a * 0.7, c.a);
}
