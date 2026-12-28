struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let d = length(p - vec2<f32>(0.5 * aspect, 1.15));
    let band = exp(-abs(d - 0.85) / 0.16);
    let hue = 0.5 + 0.5 * cos(vec3<f32>(0.0, 2.1, 4.2) + (d - 0.85) * 22.0 + t * 0.3);
    let top = 1.0 - smoothstep(0.55, 0.95, uv.y);
    return vec4<f32>(c.rgb + hue * band * top * a * 0.45, c.a);
}
