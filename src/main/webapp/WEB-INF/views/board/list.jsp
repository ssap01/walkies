<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../user/include/header.jsp" %>

	<link rel="stylesheet" href="/resources/css/board.css">
	<script>
		$(function(){
			
			$('#board-search').keyup(function(){
				var value = $(this).val().toLowerCase();
				
				$('.bd-list-wrap > li').filter(function(){
					$(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
				});
			});
			
		});
	</script>
	
	<div class="bn">
		<h2><span>Question </span>LIST</h2>
	</div>
	
	<section>
	
		<div class="bd-row-search">
			<p>문의 개수 : ${count}</p>
			
			<input type="search" id="board-search" placeholder="검색어 입력" class="form-control">
			
			<c:if test="${member != null or staff != null}">
			<a href="/board/register" class="btn btn-dark">등 록</a>
			</c:if>
		</div>
		
		<ul class="bd-list-wrap">
			<c:forEach var="bvo" items="${list}">
			<li>
				<h4>${bvo.title}</h4>
				<ul class="thumbnail"></ul>
				<p>작성자 : ${bvo.writer}</p>
				<p>조회수 : ${bvo.viewCnt} / 댓글수 : ${bvo.replyCnt}</p>
				<c:if test="${member != null or staff != null}">
				<div class="bd-btn-group">
					<a href="/board/view?bno=${bvo.bno}" class="btn btn-success">상세보기</a>
				</div>
				</c:if>
			</li>
			</c:forEach>
		</ul>
		
	</section>

<%@ include file="../user/include/footer.jsp" %>