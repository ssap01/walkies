<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file="../user/include/header.jsp" %>

	<link rel="stylesheet" href="/resources/css/board.css">
	<script src="/resources/ckeditor/ckeditor.js"></script>
	<script>
		$(function(){
			$('#updateBtn').on('click', function(e) {
				if(confirm('정말 수정하시겠습니까?') == true) {
					$('#updateFrm').submit();
				}else {
					return false;
				}
			});
		});
	</script>
	
	<div class="bn">
		<h2><span>Question </span>UPDATE</h2>
	</div>
	
	<section>
		<form id="updateFrm" action="/board/update" method="post">
			<input type="hidden" name="bno" value="${update.bno}" id="bno">
			<ul class="bd-update-frm">
				<li>
					<input type="text" name="title" value="${update.title}" autofocus required class="input-frm input-bd input-title">
					작성자 : ${update.writer}
				</li>
				<li>
					<textarea name="content" id="contents">${update.content}</textarea>
					<script>
						var ckeditor_config = {
							width: '100%',
							height: '450px',
							resize_enable: false,
							enterMode: CKEDITOR.ENTER_BR,
							shiftEnterMode: CKEDITOR.ENTER_P,
							filebrowserUploadUrl: "/common/ckUpload"
						};
						
						CKEDITOR.replace("contents", ckeditor_config);
					</script>
				</li>
				<li>
					<c:if test="${member != null or staff != null}">
					<c:if test="${member.mb_nickname == bvo.writer or staff.staff_name == bvo.writer or member.mb_id == 'admin' or staff.staff_id == 'admin'}">
					<button id="updateBtn" type="button" class="btn btn-lg btn-success">수 정</button>
					</c:if>
					</c:if>
					<a href="/board/list" class="btn btn-lg btn-primary">목 록</a>
				</li>
			</ul>
		</form>
	</section>

<%@ include file="../user/include/footer.jsp" %>