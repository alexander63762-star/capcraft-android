struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let edge = min(min(uv.x, 1.0 - uv.x), min(uv.y, 1.0 - uv.y));
    let puff = 0.5 + 0.5 * sin((uv.x + uv.y) * 28.0 + t * 0.8);
    let m = smoothstep(0.14, 0.0, edge + puff * 0.03);
    return vec4<f32>(mix(c.rgb, vec3<f32>(0.95, 0.98, 1.0), m * a * 0.75), c.a);
}
