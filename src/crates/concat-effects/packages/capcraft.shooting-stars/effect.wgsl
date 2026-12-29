struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let dir = normalize(vec2<f32>(-1.0, 0.6));
    let tail = 0.16;
    var light = 0.0;
    for (var k: i32 = 0; k < 5; k++) {
        let n = f32(k);
        let clock = frame.time * (0.3 + params.speed / 100.0 * 0.8) + n * 0.37;
        let cycle = floor(clock);
        let phase = fract(clock);
        if (phase < 0.6) {
            let q = phase / 0.6;
            let x = (0.2 + hash(vec2<f32>(n, cycle), 41.0) * 1.2) * aspect;
            let y = hash(vec2<f32>(n, cycle), 43.0) * 0.6;
            let head = vec2<f32>(x, y) + dir * q * 0.7;
            let pa = p - head;
            let h = clamp(dot(pa, -dir), 0.0, tail);
            let d = length(pa + dir * h) / 0.0028;
            let tip = length(pa) / 0.008;
            let fade = 1.0 - h / tail;
            light += (exp(-d * d) * fade * fade + exp(-tip * tip)) * (q * (1.0 - q) * 4.0);
        }
    }
    let glow = params.color.rgb * light * params.amount / 100.0;
    return vec4<f32>(c.rgb + glow, c.a);
}
