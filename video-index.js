const videoStage = document.getElementById("videoStage");
const loginVideo = document.getElementById("loginVideo");

if (videoStage && loginVideo) {

    videoStage.classList.remove("hidden");

    loginVideo.currentTime = 0;

    loginVideo.play();

    loginVideo.addEventListener("ended", function () {
        videoStage.classList.add("hidden");
    });

    loginVideo.addEventListener("error", function () {
        videoStage.classList.add("hidden");
    });
}