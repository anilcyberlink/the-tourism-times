$(document).ready(function () {
    var apiKey = '066eac4caf7b914446a3c2088682a1bb';
    var city = 'Kathmandu';
    var url = `https://api.openweathermap.org/data/2.5/weather?q=${city}&units=metric&appid=${apiKey}`;

    $.getJSON(url, function (data) {
        var weatherData = Math.round(data.main.temp);
        var cityName = data.name;
        $('.weather').html(weatherData);
         $('.city-name').html(cityName);
        
    }).fail(function () {
        $('.weather').html('<span>Error fetching weather data.</span>');
    });
});

//english date
function getEnglishDateInWords() {
    const days = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
    const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    const today = new Date();
    const dayName = days[today.getDay()];
    const monthName = months[today.getMonth()];
    const day = today.getDate();
    const year = today.getFullYear();
    return ` ${monthName} ${day} ${dayName}, ${year}`;
}
$(function(){
    $(".forceunv").trigger("unveil");
    // Display the English date in words
    $('.english-date').html(getEnglishDateInWords());
});
//end of english date

// video
function init() {
    var vidDefer = document.getElementsByTagName('iframe');
    for(var i = 0; i < vidDefer.length; i++) {
        if(vidDefer[i].getAttribute('data-src')) {
            vidDefer[i].setAttribute('src', vidDefer[i].getAttribute('data-src'));
        }
    }
}
window.onload = init;
// video end


// video
// Define variables
var $openBtn = $(".open-video");
var $modalEl = $("#video-modal");
var $modalContainer = $modalEl.find(".uk-modal-dialog");
var $modal = UIkit.modal($modalEl, { 'esc-close': true });

$openBtn.on("click", function() {
    var youtubeId = $(this).data("youtube-id");
    $modalContainer.html('<iframe uk-responsive width="860" height="484" src="https://www.youtube.com/embed/' + youtubeId + '?autoplay=1&amp;rel=0" allowfullscreen></iframe>');
    $modal.show();
});

// empty modal on finish close
$modalEl.on("hidden", function() {
    $modalContainer.empty();
})

// video end