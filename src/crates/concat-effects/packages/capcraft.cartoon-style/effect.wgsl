struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let px = 2.0 / frame.size;
    let lo = vec2<f32>(0.0);
    let hi = vec2<f32>(1.0);
    var flatcol = c.rgb;
    flatcol += sample(clamp(uv + vec2<f32>(px.x, 0.0), lo, hi)).rgb;
    flatcol += sample(clamp(uv - vec2<f32>(px.x, 0.0), lo, hi)).rgb;
    flatcol += sample(clamp(uv + vec2<f32>(0.0, px.y), lo, hi)).rgb;
    flatcol += sample(clamp(uv - vec2<f32>(0.0, px.y), lo, hi)).rgb;
    flatcol /= 5.0;
    let levels = mix(9.0, 4.0, a);
    var cel = floor(clamp(flatcol, vec3<f32>(0.0), vec3<f32>(0.999)) * levels) / max(levels - 1.0, 1.0);
    let lum = dot(cel, vec3<f32>(0.299, 0.587, 0.114));
    cel = clamp(mix(vec3<f32>(lum), cel, 1.25), vec3<f32>(0.0), vec3<f32>(1.0));
    let w = vec3<f32>(0.299, 0.587, 0.114);
    let here = dot(c.rgb, w);
    let there = dot(sample(clamp(uv + px, lo, hi)).rgb, w);
    let ink = clamp(abs(here - there) * (3.0 + 4.0 * a), 0.0, 1.0);
    cel *= 1.0 - ink * 0.8;
    return vec4<f32>(mix(c.rgb, cel, a), c.a);
}
