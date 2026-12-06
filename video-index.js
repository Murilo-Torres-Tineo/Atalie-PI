const videoStage = document.getElementById("videoStage");
const loginVideo = document.getElementById("loginVideo");

if (videoStage && loginVideo) {

    videoStage.classList.remove("hidden");

    loginVideo.currentTime = 0;

    loginVideo.play()
        .then(function () {
            console.log("Vídeo iniciado!");
        })
        .catch(function (erro) {
            console.error("Erro ao reproduzir vídeo:", erro);
        });

    loginVideo.addEventListener("ended", function () {
        videoStage.classList.add("hidden");
    });

    loginVideo.addEventListener("error", function () {
        console.error("Erro ao carregar vídeo.");
        videoStage.classList.add("hidden");
    });
}