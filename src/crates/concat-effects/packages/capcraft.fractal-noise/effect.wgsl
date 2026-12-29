struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn vnoise(q: vec2<f32>, seed: f32) -> f32 {
    let cell = floor(q);
    let f = fract(q);
    let u = f * f * (3.0 - 2.0 * f);
    let v00 = hash(cell, seed);
    let v10 = hash(cell + vec2<f32>(1.0, 0.0), seed);
    let v01 = hash(cell + vec2<f32>(0.0, 1.0), seed);
    let v11 = hash(cell + vec2<f32>(1.0, 1.0), seed);
    return mix(mix(v00, v10, u.x), mix(v01, v11, u.x), u.y);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var n = 0.0;
    var amp = 0.55;
    var q = p * 3.0 + vec2<f32>(t * 0.12, t * 0.05);
    for (var k: i32 = 0; k < 4; k++) {
        n += amp * vnoise(q, 701.0 + f32(k) * 17.0);
        q = q * 2.13 + vec2<f32>(3.7, 1.3);
        amp *= 0.5;
    }
    let cloud = clamp(n, 0.0, 1.0);
    var tint = mix(params.color.rgb, vec3<f32>(0.55, 0.2, 0.85), smoothstep(0.25, 0.6, cloud));
    tint = mix(tint, vec3<f32>(0.3, 0.95, 1.0), smoothstep(0.6, 0.92, cloud));
    let result = c.rgb * (0.72 + cloud * 0.55) + tint * cloud * 0.45;
    return vec4<f32>(mix(c.rgb, result, a), c.a);
}
