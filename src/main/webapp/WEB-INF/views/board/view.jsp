<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../user/include/header.jsp" %>

	<link rel="stylesheet" href="/resources/css/board.css">
	<script src="/resources/ckeditor/ckeditor.js"></script>
	
	<div class="bigPictureWrapper">
		<div class="bigPicture"></div>
	</div>
	
	<div class="bn">
		<h2><span>Question </span>VIEW</h2>
	</div>
	
	<section>
		<div class="bd-view-container">
			<h4>${bvo.title}</h4>
			<p>	작성자 : ${bvo.writer}</p>
			<p>조회수 : ${bvo.viewCnt} / 댓글수 : ${bvo.replyCnt}</p>
			<p>
				작성일 : <fmt:formatDate value="${bvo.reg_date}" pattern="yyyy년 MM월 dd일" />
			 	/ 수정일 : <fmt:formatDate value="${bvo.mod_date}" pattern="yyyy년 MM월 dd일" />
			</p>
			<div class="bd-view-content">${bvo.content}</div>
			
			<div class="bd-btn-group">
				<a href="/board/list" class="btn btn-lg btn-primary">목 록</a>
				<c:if test="${member != null or staff != null}">
				<c:if test="${member.mb_nickname == bvo.writer or staff.staff_name == bvo.writer or member.mb_id == 'admin' or staff.staff_id == 'admin'}">
				<a href="/board/update?bno=${bvo.bno}" class="btn btn-lg btn-success">수 정</a>
				<a href="" id="board-delete" class="btn btn-lg btn-danger">삭 제</a>
				</c:if>
				</c:if>
			</div>
			<script>
				$('#board-delete').click(function(){
					if (confirm('정말 삭제하시겠습니까?') == true) {
						$('#board-delete').attr('href', '/board/delete?bno=${bvo.bno}');
					}
				});
			</script>
		</div>
		
		
		<form action="/board/reply/write" method="post">
			<input type="hidden" name="bno" value="${bvo.bno}">
			<input type="hidden" name="writer" value="${member.mb_nickname}${staff.staff_name}">
			<ul class="reply-reg-wrap">
				<li>
					<p class="reply-writer">댓글 작성자 : ${member.mb_nickname}${staff.staff_name}</p>
					<c:if test="${member != null or staff != null}">
					<button type="submit" class="btn btn-dark">댓글작성</button>
					</c:if>
				</li>
				<li>
					<textarea name="content" id="contents"></textarea>
					<script>
						var ckeditor_config = {
							width: '100%',
							height: '100px',
							resize_enable: false,
							enterMode: CKEDITOR.ENTER_BR,
							shiftEnterMode: CKEDITOR.ENTER_P,
							filebrowserUploadUrl: "/common/ckUpload"
						};
						
						CKEDITOR.replace("contents", ckeditor_config);
					</script>
				</li>
				<li>※ 로그인 하면 댓글을 작성할 수 있습니다.</li>
			</ul>
		</form>
		
		
		<c:forEach items="${replyList}" var="reply">
		<ul class="reply-list">
			<li>
				<p>댓글 작성자 : ${reply.writer}</p>
				<p>댓글 작성일 : <fmt:formatDate value="${reply.reg_date}" pattern="yyyy년 MM월 dd일" /></p>
			</li>
			<li>
				<div class="reply-content">${reply.content}</div>
				<c:if test="${member != null or staff != null}">
				<c:if test="${member.mb_nickname == reply.writer or staff.staff_name == reply.writer or member.mb_id == 'admin' or staff.staff_id == 'admin'}">
				<div class="reply-btn">
					<a href="/board/reply/modify?bno=${reply.bno}&rno=${reply.rno}" class="btn btn-success">수 정</a>
					<a href="" class="reply-delete btn btn-danger">삭 제</a>
				</div>
				</c:if>
				</c:if>
			</li>
		</ul>
		<script>
			$('.reply-delete').click(function(){
				if (confirm('정말 댓글을 삭제하시겠습니까?') == true) {
					$(this).attr('href', '/board/reply/delete?bno=${reply.bno}&rno=${reply.rno}');
				}
			});
		</script>
		</c:forEach>
	</section>

<%@ include file="../user/include/footer.jsp" %>