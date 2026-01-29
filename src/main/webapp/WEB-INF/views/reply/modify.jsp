<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../user/include/header.jsp" %>

	<link rel="stylesheet" href="/resources/css/item.css">
    <script src="/resources/ckeditor/ckeditor.js"></script>

	<div class="bn">
    	<h2><span>Reply </span>MODIFY</h2>
    </div>
    
    <section>
		<form action="/reply/item/modify" method="post">
			<input type="hidden" name="im_no" value="${replyItemVO.im_no}">
			<input type="hidden" name="re_no" value="${replyItemVO.re_no}">
			
			<ul class="re-mod-list">
				<li>작성자 : <input type="text" name="writer" value="${replyItemVO.re_writer}" readonly style="background:none;"></li>
				<li>
					<textarea rows="5" cols="50" name="content" id="contents">${replyItemVO.re_content}</textarea>
					<script>
						var ckeditor_config = {
							width : '100%',
							height : '100px',
							resize_enaleb : false,
							enterMode : CKEDITOR.ENTER_BR,
							shiftEnterMode : CKEDITOR.ENTER_P,
							filebrowserUploadUrl : "/reply/ckUpload"
						};
						
						CKEDITOR.replace("contents", ckeditor_config);
					</script>
				</li>
			</ul>
			<div class="im-view-btn">
				<button type="submit" class="btn btn-lg btn-success">수 정</button>
				<a href="/user/rental/view?im_no=${replyItemVO.im_no}" class="btn btn-lg btn-primary">목 록</a>
			</div>
		</form>
	</section>

<%@ include file="../user/include/footer.jsp" %>