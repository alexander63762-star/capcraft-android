struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = p - vec2<f32>(0.5 * aspect, 0.42);
    let ang = atan2(d.y, d.x);
    let rays = pow(0.5 + 0.5 * sin(ang * 9.0 + t * 0.7), 3.0);
    let fall = exp(-length(d) / 0.55);
    let tint = 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + ang * 2.0 + t * 0.5);
    return vec4<f32>(c.rgb + tint * rays * fall * a * 0.55, c.a);
}
