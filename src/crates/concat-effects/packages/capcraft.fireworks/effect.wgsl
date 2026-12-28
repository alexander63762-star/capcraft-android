struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var light = vec3<f32>(0.0);
    for (var k: i32 = 0; k < 3; k++) {
        let n = f32(k);
        let clock = t * 0.55 + n * 0.27;
        let cycle = floor(clock);
        let q = fract(clock);
        let mid = vec2<f32>((0.15 + hash(vec2<f32>(n, cycle), 71.0) * 0.7) * aspect, 0.12 + hash(vec2<f32>(n, cycle), 73.0) * 0.4);
        let tint = 0.55 + 0.45 * cos(vec3<f32>(0.0, 2.1, 4.2) + hash(vec2<f32>(n, cycle), 79.0) * 6.2832);
        for (var i: i32 = 0; i < 16; i++) {
            let m = f32(i);
            let angle = m * 0.3927;
            let far = (0.1 + hash(vec2<f32>(m, cycle), 83.0) * 0.09) * sqrt(q);
            let at = mid + vec2<f32>(cos(angle), sin(angle)) * far + vec2<f32>(0.0, q * q * 0.06);
            let d = length(p - at) / 0.0055;
            light += tint * exp(-d * d) * (1.0 - q);
        }
    }
    return vec4<f32>(c.rgb + light * a * 1.5, c.a);
}
