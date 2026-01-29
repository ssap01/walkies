<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

	<link rel="stylesheet" href="/resources/css/member.css">
	
	<div class="adm-bn">
		<h2><span>Member </span>DELETE</h2>
	</div>
	
	<section>
		<form action="/admin/member/delete" method="post">
			<input type="hidden" name="mb_id" value="${delete.mb_id}">
			
			<div class="msg-wrap">
				<p class="alert alert-danger">${delete.mb_nickname}님을 정말 삭제하시겠습니까?</p>
				<div class="mb-group-btn">
					<button type="submit" class="btn btn-lg btn-danger">삭 제</button>
					<a href="/admin/member/list" class="btn btn-lg btn-primary">목 록</a>
				</div>
			</div>
		</form>
	</section>
	
<%@ include file="../include/footer.jsp" %>