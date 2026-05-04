// warn user 2 minutes before session expires (30 min session = 28 min warning)
var warningTime = 28 * 60 * 1000;
var logoutTime = 30 * 60 * 1000;

var warningTimer = setTimeout(function() {
    var stay = confirm(
        "Your session is about to expire in 2 minutes.\n\nClick OK to stay logged in or Cancel to logout."
    );
    if (stay) {
        // reload page to reset session
        window.location.reload();
    } else {
        window.location.href = "logout";
    }
}, warningTime);

var logoutTimer = setTimeout(function() {
    alert("Your session has expired. You will be redirected to the login page.");
    window.location.href = "logout";
}, logoutTime);

// reset timers on any user activity
document.addEventListener("mousemove", resetTimers);
document.addEventListener("keypress", resetTimers);
document.addEventListener("click", resetTimers);

function resetTimers() {
    clearTimeout(warningTimer);
    clearTimeout(logoutTimer);

    warningTimer = setTimeout(function() {
        var stay = confirm(
            "Your session is about to expire in 2 minutes.\n\nClick OK to stay logged in or Cancel to logout."
        );
        if (stay) {
            window.location.reload();
        } else {
            window.location.href = "logout";
        }
    }, warningTime);

    logoutTimer = setTimeout(function() {
        alert("Your session has expired. You will be redirected to the login page.");
        window.location.href = "logout";
    }, logoutTime);
}