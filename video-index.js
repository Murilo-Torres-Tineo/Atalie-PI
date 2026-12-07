const videoStage = document.getElementById("videoStage");
const loginVideo = document.getElementById("loginVideo");

const videoJaExibido = sessionStorage.getItem("videoInicialExibido");

if (videoStage && loginVideo) {

    if (!videoJaExibido) {

        sessionStorage.setItem("videoInicialExibido", "true");

        videoStage.classList.remove("hidden");

        loginVideo.currentTime = 0;

        loginVideo.play();

        loginVideo.addEventListener("ended", function () {
            videoStage.classList.add("hidden");
        });

        loginVideo.addEventListener("error", function () {
            videoStage.classList.add("hidden");
        });

    } else {

        videoStage.classList.add("hidden");

    }
}