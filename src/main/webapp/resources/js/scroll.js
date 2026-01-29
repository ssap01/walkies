$(function(){
    $(window).scroll(function(){
        var value = $(window).scrollTop();

        if (value >= 150) {
            $('header').addClass('white');
        } else {
            $('header').removeClass('white');
        }

        if (value >= 300) {
            $('.top-btn').fadeIn();
        } else {
            $('.top-btn').fadeOut();
        }
    });
});