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
    let ink = clamp((abs(lum - lx) + abs(lum - ly)) * (4.0 + 6.0 * a), 0.0, 1.0);
    let cell = fract(vec2<f32>(p.x + p.y, p.y - p.x) * 42.0) - vec2<f32>(0.5);
    let dot_r = (1.0 - lum) * 0.48;
    let tone = 1.0 - smoothstep(dot_r - 0.06, dot_r + 0.06, length(cell));
    let flatcol = floor(clamp(lum, 0.0, 0.999) * 4.0) / 3.0;
    let page = clamp(mix(flatcol, 1.0 - tone * 0.75, 0.65) - ink, 0.0, 1.0);
    return vec4<f32>(mix(c.rgb, vec3<f32>(page), a), c.a);
}
