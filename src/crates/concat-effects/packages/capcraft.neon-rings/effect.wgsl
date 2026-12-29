struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = length(p - vec2<f32>(0.5 * aspect, 0.5));
    let ring = 0.5 + 0.5 * sin(d * 40.0 - t * 4.0);
    let m = pow(ring, 6.0) * smoothstep(0.75, 0.2, d);
    return vec4<f32>(c.rgb + params.color.rgb * m * a * 0.8, c.a);
}
