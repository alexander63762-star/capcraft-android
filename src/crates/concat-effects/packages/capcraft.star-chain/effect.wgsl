struct Params { amount: f32, size: f32, color: vec4<f32> }

fn star_at(cell: vec2<f32>) -> vec2<f32> {
    let a = hash(cell, 11.0);
    let b = hash(cell, 17.0);
    let drift = vec2<f32>(sin(frame.time * (0.3 + a * 0.4) + b * 6.2832), cos(frame.time * (0.3 + b * 0.4) + a * 6.2832));
    return cell + vec2<f32>(0.5) + (vec2<f32>(a, b) - vec2<f32>(0.5)) * 0.7 + drift * 0.12;
}

fn segment(p: vec2<f32>, a: vec2<f32>, b: vec2<f32>) -> f32 {
    let pa = p - a;
    let ba = b - a;
    let h = clamp(dot(pa, ba) / max(dot(ba, ba), 1e-5), 0.0, 1.0);
    return length(pa - ba * h);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let rows = 14.0 - params.size / 100.0 * 8.0;
    let p = vec2<f32>(uv.x * aspect, uv.y) * rows;
    let base = floor(p);
    var dots = 0.0;
    var links = 0.0;
    for (var j: i32 = -1; j <= 1; j++) {
        for (var i: i32 = -1; i <= 1; i++) {
            let cell = base + vec2<f32>(f32(i), f32(j));
            let s = star_at(cell);
            let d = length(p - s) / 0.07;
            dots += exp(-d * d) * (0.6 + 0.4 * sin(frame.time * 2.0 + hash(cell, 23.0) * 6.2832));
            if (hash(cell, 29.0) < 0.6) {
                links = max(links, 1.0 - smoothstep(0.0, 0.025, segment(p, s, star_at(cell + vec2<f32>(1.0, 0.0)))));
            }
            if (hash(cell, 31.0) < 0.6) {
                links = max(links, 1.0 - smoothstep(0.0, 0.025, segment(p, s, star_at(cell + vec2<f32>(0.0, 1.0)))));
            }
        }
    }
    let light = params.color.rgb * dots + vec3<f32>(0.7, 0.8, 0.85) * links * 0.45;
    return vec4<f32>(c.rgb + light * params.amount / 100.0, c.a);
}
