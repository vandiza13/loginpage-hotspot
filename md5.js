/*
 * MD5 (Message-Digest Algorithm) — compact implementation for MikroTik
 * hotspot CHAP login. Produces hexMD5(string), used by login.html.
 * Implements RFC 1321. K constants are computed at runtime from
 * Math.sin (K[i] = floor(abs(sin(i+1)) * 2^32)), so no lookup table.
 * UTF-8 safe via encodeURIComponent.
 */
function hexMD5(s) {
  function rl(n, c) { return (n << c) | (n >>> (32 - c)); }
  function F(x, y, z) { return (x & y) | ((~x) & z); }
  function G(x, y, z) { return (x & z) | (y & (~z)); }
  function H(x, y, z) { return x ^ y ^ z; }
  function I(x, y, z) { return y ^ (x | (~z)); }
  function hex32(n) {
    var s = '';
    for (var i = 0; i < 4; i++) {
      var b = (n >>> (i * 8)) & 0xff;
      s += ('0' + b.toString(16)).slice(-2);
    }
    return s;
  }

  var K = [];
  for (var i = 0; i < 64; i++) {
    K[i] = Math.floor(Math.abs(Math.sin(i + 1)) * 4294967296);
  }
  var S = [7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22,
           5, 9, 14, 20, 5, 9, 14, 20, 5, 9, 14, 20, 5, 9, 14, 20,
           4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23,
           6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21];

  /* UTF-8 encode */
  s = unescape(encodeURIComponent(s));
  var bytes = [];
  for (var j = 0; j < s.length; j++) bytes.push(s.charCodeAt(j) & 0xff);

  /* Padding: 0x80, zeros until length = 56 (mod 64), then 64-bit bit-length (LE) */
  var bitLen = s.length * 8;
  bytes.push(0x80);
  while (bytes.length % 64 !== 56) bytes.push(0);
  bytes.push(bitLen & 0xff, (bitLen >>> 8) & 0xff, (bitLen >>> 16) & 0xff,
             (bitLen >>> 24) & 0xff, 0, 0, 0, 0);

  var a0 = 0x67452301, b0 = 0xefcdab89, c0 = 0x98badcfe, d0 = 0x10325476;

  for (var off = 0; off < bytes.length; off += 64) {
    var M = [];
    for (var m = 0; m < 16; m++) {
      M[m] = bytes[off + m * 4] |
             (bytes[off + m * 4 + 1] << 8) |
             (bytes[off + m * 4 + 2] << 16) |
             (bytes[off + m * 4 + 3] << 24);
    }
    var A = a0, B = b0, C = c0, D = d0;
    for (var k = 0; k < 64; k++) {
      var f, g;
      if (k < 16)      { f = F(B, C, D); g = k; }
      else if (k < 32) { f = G(B, C, D); g = (5 * k + 1) % 16; }
      else if (k < 48) { f = H(B, C, D); g = (3 * k + 5) % 16; }
      else             { f = I(B, C, D); g = (7 * k) % 16; }
      var tmp = D;
      D = C;
      C = B;
      var sum = (A + f + K[k] + M[g]) | 0;
      B = (B + rl(sum, S[k])) | 0;
      A = tmp;
    }
    a0 = (a0 + A) | 0;
    b0 = (b0 + B) | 0;
    c0 = (c0 + C) | 0;
    d0 = (d0 + D) | 0;
  }

  return hex32(a0) + hex32(b0) + hex32(c0) + hex32(d0);
}
