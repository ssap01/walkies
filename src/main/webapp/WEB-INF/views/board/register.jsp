<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file="../user/include/header.jsp" %>

	<link rel="stylesheet" href="/resources/css/board.css">
	<script src="/resources/ckeditor/ckeditor.js"></script>
	
	<div class="bn">
		<h2><span>Question </span>REGISTER</h2>
	</div>
	
	<section>
		<form action="/board/register" method="post">
			<ul class="bd-reg-frm">
				<li>
					<input type="text" name="title" placeholder="제목 입력" autofocus required class="form-control">
					<input type="text" name="writer" value="${member.mb_nickname}${staff.staff_name}" readonly class="form-control">
				</li>
				<li>
					<textarea name="content" id="contents" class="form-control"></textarea>
					<script>
						var ckeditor_config = {
							width: '100%',
							height: '350px',
							resize_enable: false,
							enterMode: CKEDITOR.ENTER_BR,
							shiftEnterMode: CKEDITOR.ENTER_P,
							filebrowserUploadUrl: "/common/ckUpload" // HTTP URL Request
						};
						
						CKEDITOR.replace("contents", ckeditor_config);
					</script>
				</li>
				<li>
					<button type="submit" class="btn btn-lg btn-dark">등 록</button>
					<a href="/board/list" class="btn btn-lg btn-primary">목 록</a>
				</li>
			</ul>
		</form>
	</section>

<%@ include file="../user/include/footer.jsp" %>