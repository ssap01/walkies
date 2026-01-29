$(function(){

    $(".ws-pr-tab-wrap button").click(function(){
        let targetClass = $(this).attr('class').split(' ')[0];
        
        $(".ws-pr-tab-wrap button").removeClass("on");
        $(this).addClass("on");

        $(".ws-pr-con-wrap > div").removeClass("on");
        $(".ws-pr-con-wrap > div." + targetClass).addClass("on");
    });

});