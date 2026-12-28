struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let px = 1.5 / frame.size;
    let w = vec3<f32>(0.299, 0.587, 0.114);
    let lum = dot(c.rgb, w);
    let lx = dot(sample(clamp(uv + vec2<f32>(px.x, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let ly = dot(sample(clamp(uv + vec2<f32>(0.0, px.y), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let edge = clamp((abs(lum - lx) + abs(lum - ly)) * (3.0 + 5.0 * a), 0.0, 1.0);
    let hatch_line = 0.5 + 0.5 * sin((p.x + p.y) * 220.0 + t * 0.4);
    let hatch = smoothstep(0.55, 0.95, hatch_line) * (1.0 - smoothstep(0.25, 0.65, lum));
    let grain = hash(floor(uv * frame.size * 0.5), 907.0) * 0.05;
    let paper = clamp(0.94 - edge * 0.85 - hatch * 0.35 - (1.0 - lum) * 0.22 - grain, 0.0, 1.0);
    let drawn = vec3<f32>(paper) * vec3<f32>(1.0, 0.98, 0.92);
    return vec4<f32>(mix(c.rgb, drawn, a), c.a);
}
