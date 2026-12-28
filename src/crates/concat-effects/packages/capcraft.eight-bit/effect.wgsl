struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let cells = mix(170.0, 52.0, a);
    let grid = vec2<f32>(cells * aspect, cells);
    let cell = floor(uv * grid);
    let centre = (cell + vec2<f32>(0.5)) / grid;
    var col = sample(clamp(centre, vec2<f32>(0.0), vec2<f32>(1.0))).rgb;
    let checker = fract(cell.x * 0.5 + cell.y * 0.5) * 0.5;
    col = floor(clamp(col + checker * 0.14, vec3<f32>(0.0), vec3<f32>(0.999)) * 4.0) / 3.0;
    let lum = dot(col, vec3<f32>(0.299, 0.587, 0.114));
    col = clamp(mix(vec3<f32>(lum), col, 1.2), vec3<f32>(0.0), vec3<f32>(1.0));
    let scan = 0.92 + 0.08 * sin(uv.y * frame.size.y * 3.14159);
    let flicker = 0.97 + 0.03 * sin(t * 9.0);
    return vec4<f32>(mix(c.rgb, col * scan * flicker, clamp(a * 1.2, 0.0, 1.0)), c.a);
}
