"""Create an IPS patch from two files of the same size, then check it."""
import sys


def make_ips(orig, mod):
    out = bytearray(b"PATCH")
    i, n = 0, len(mod)
    while i < n:
        if orig[i] == mod[i]:
            i += 1
            continue
        start = i
        # extend the record while bytes differ, allowing short equal runs
        j = i
        while j < n and j - start < 0xFFFF:
            if orig[j] != mod[j]:
                j += 1
                continue
            k = j
            while k < n and orig[k] == mod[k] and k - j < 6:
                k += 1
            if k < n and k - j < 6 and orig[k] != mod[k]:
                j = k
            else:
                break
        if start == 0x454F46:  # would read as "EOF"
            start -= 1
        size = j - start
        out += start.to_bytes(3, "big") + size.to_bytes(2, "big") + mod[start:j]
        i = j
    out += b"EOF"
    return bytes(out)


def apply_ips(orig, patch):
    data = bytearray(orig)
    assert patch[:5] == b"PATCH"
    p = 5
    while patch[p:p + 3] != b"EOF":
        off = int.from_bytes(patch[p:p + 3], "big")
        size = int.from_bytes(patch[p + 3:p + 5], "big")
        p += 5
        if size == 0:
            rle = int.from_bytes(patch[p:p + 2], "big")
            data[off:off + rle] = bytes([patch[p + 2]]) * rle
            p += 3
        else:
            data[off:off + size] = patch[p:p + size]
            p += size
    return bytes(data)


if __name__ == "__main__":
    orig = open(sys.argv[1], "rb").read()
    mod = open(sys.argv[2], "rb").read()
    assert len(orig) == len(mod)
    patch = make_ips(orig, mod)
    assert apply_ips(orig, patch) == mod, "patch check failed"
    open(sys.argv[3], "wb").write(patch)
    print("ok", len(patch), "bytes")
