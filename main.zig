const std = @import("std");
const fmt = std.fmt;
const debug = std.debug;
const linux = std.os.linux;
const posix = std.posix;

pub export fn connectWaylandDisplay() callconv(.c) c_int {
    // TODO: make it portable - getenv cannot be used as lib currently
    const xdg_rt_dir = posix.getenv("XDG_RUNTIME_DIR") orelse return 0; //EINVAL
    const way_displ = posix.getenv("WAYLAND_DISPLAY") orelse "wayland-0";

    var addr: posix.sockaddr.un = .{.path = undefined};

    _ = fmt.bufPrintZ(&addr.path, "{s}/{s}", .{xdg_rt_dir, way_displ}) catch
        @panic("connectWaylandDisplay: path error");

    const fd = posix.socket(linux.AF.UNIX, linux.SOCK.STREAM, 0) catch
        @panic("connectWaylandDisplay: socket error");

    posix.connect(fd, @ptrCast(&addr), @sizeOf(@TypeOf(addr))) catch
        @panic("connectWaylandDisplay: connect error");

    return fd;
}

pub fn main() !void {
    _ = posix.write(1, "hello world") catch unreachable;
    _ = connectWaylandDisplay();

}

