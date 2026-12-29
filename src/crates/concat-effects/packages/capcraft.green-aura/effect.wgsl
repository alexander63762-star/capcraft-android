struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = p - vec2<f32>(0.5 * aspect, 0.52);
    let r = length(vec2<f32>(d.x, d.y * 1.25));
    let flame = 0.5 + 0.5 * sin(atan2(d.y, d.x) * 11.0 + sin(r * 22.0 - t * 6.0) * 2.0);
    let body = exp(-r / (0.3 + flame * 0.09));
    let core = exp(-r / 0.16);
    return vec4<f32>(c.rgb + params.color.rgb * body * a * 0.65 + vec3<f32>(1.0) * core * a * 0.25, c.a);
}
