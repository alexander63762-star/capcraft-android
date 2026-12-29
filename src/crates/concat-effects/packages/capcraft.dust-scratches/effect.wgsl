struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    var light = 0.0;
    for (var k: i32 = 0; k < 14; k++) {
        let n = f32(k);
        let cycle = floor(t * 2.0 + n * 0.37);
        let at = vec2<f32>(hash(vec2<f32>(n, cycle), 401.0), hash(vec2<f32>(n, cycle), 403.0));
        let d = distance(vec2<f32>(uv.x * aspect, uv.y), vec2<f32>(at.x * aspect, at.y));
        light += exp(-d * 220.0) * step(0.45, hash(vec2<f32>(n, cycle), 405.0));
    }
    var scratch = 0.0;
    for (var k: i32 = 0; k < 4; k++) {
        let n = f32(k);
        let x = hash(vec2<f32>(n, floor(t * 3.0)), 407.0);
        scratch += exp(-abs(uv.x - x) * 700.0) * (0.4 + 0.6 * hash(vec2<f32>(uv.y * 40.0, floor(t * 6.0)), 409.0));
    }
    let flicker = 0.96 + 0.04 * hash(vec2<f32>(floor(t * 12.0), 1.0), 411.0);
    return vec4<f32>(c.rgb * mix(1.0, flicker, a) + params.color.rgb * (light + scratch * 0.5) * a, c.a);
}
