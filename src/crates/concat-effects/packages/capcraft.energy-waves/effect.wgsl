struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let w = sin(uv.y * 26.0 - t * 3.0 + sin(uv.x * 9.0 + t) * 2.0);
    let line = exp(-abs(w) / 0.22);
    let fade = sin(uv.y * 3.14159);
    return vec4<f32>(c.rgb + params.color.rgb * line * fade * a * 0.5, c.a);
}
