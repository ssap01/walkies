<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Member </span>LIST</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <script>
		$(function(){
			$('#staff-search').keyup(function(){
				var value = $(this).val().toLowerCase();
				$('.staff-info-wrap > li').filter(function(){
					$(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
				});
			});
		});
	</script>
    
    <section>
	    <div class="search-wrap">
			<input type="search" id="staff-search" placeholder="검색어 입력" class="form-control">
		</div>
		
		<ul class="mb-info-list">
		<c:forEach var="mbvo" items="${mbList}">
			<li>
				<h4>${mbvo.mb_name} 님</h4>
				<p>아이디 : ${mbvo.mb_id}</p>
				<p>닉네임 : ${mbvo.mb_nickname}</p>
				<p>
				<c:if test="${mbvo.mb_gender eq 'm'}">
					성 별 : 남자
				</c:if>
				<c:if test="${mbvo.mb_gender eq 'w'}">
					성 별 : 여자
				</c:if>
				</p>
				<p>메 일 : ${mbvo.mb_mail}</p>
				<p>전 화 : <a href="tel:${mbvo.mb_phone}">${mbvo.mb_phone}</a></p>
				<p>주 소 : ${mbvo.mb_zipcode} / ${mbvo.mb_addr}</p>
				<p>등록일 : <fmt:formatDate value="${mbvo.mb_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				<p>수정일 : <fmt:formatDate value="${mbvo.mb_moddate}" pattern="yyyy년 MM월 dd일" /></p>
				
				<div class="mb-group-btn">
					<a href="/admin/member/modify?mb_id=${mbvo.mb_id}" class="btn btn-lg btn-success">수 정</a>
					<a href="/admin/member/delete?mb_id=${mbvo.mb_id}" class="btn btn-lg btn-danger">삭 제</a>
					<a href="/admin/member/resetpwd?mb_id=${mbvo.mb_id}" class="btn btn-lg btn-secondary mt10">비밀번호 재설정</a>
				</div>
			</li>
		</c:forEach>
		</ul>
    </section>

<%@ include file="../include/footer.jsp" %>