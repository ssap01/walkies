<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Member </span>INFORMATION</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/member.css">
    
    <section>
    	<c:if test="${member != null}">
    	<div class="mb-info-wrap">
    		<h4>${member.mb_name} 님</h4>
    		<p>닉네임 : ${member.mb_nickname}</p>
    		<p>
    		<c:if test="${member.mb_gender eq 'm'}">
    			성별 : 남성
    		</c:if>
    		<c:if test="${member.mb_gender eq 'w'}">
    			성별 : 여성
    		</c:if>
    		</p>
    		<p>메일 : ${member.mb_mail}</p>
    		<p>전화 : <a href="tel:${member.mb_phone}">${member.mb_phone}</a></p>
    		<p>우편번호 : ${member.mb_zipcode}</p>
    		<p>주소 : ${member.mb_addr}</p>
    		<p>등록일 : <fmt:formatDate value="${member.mb_regdate}" pattern="yyyy년 MM월 dd일" /></p>
    		<p>수정일 : <fmt:formatDate value="${member.mb_moddate}" pattern="yyyy년 MM월 dd일" /></p>
    		<div class="mb-group-btn">
    			<a href="/user/member/modify" class="btn btn-lg btn-success">수 정</a>
    			<button id="btn-mb-delete" type="button" class="btn btn-lg btn-danger">회원탈퇴</button>
    			<a href="/user/member/resetpwd" class="btn btn-lg btn-warning mt10">비밀번호 재설정</a>
    		</div>
    	</div>
    	</c:if>
    	
    	<div class="msg-wrap">
	    	<c:if test="${member == null}">
	    	<p class="alert alert-warning">로그아웃 상태이므로 회원 정보가 없습니다.</p>
	    	</c:if>
    	</div>
    </section>
    
    <div class="lt-box-delete">
    	<p>※ 정말 회원 탈퇴 하시겠습니까?</p>
    	<div class="us-btn-group">
   			<a href="/user/member/delete" class="btn btn-lg btn-primary">확 인</a>
   			<button id="btn-cancell" type="button" class="btn btn-lg btn-danger">취 소</button>
   		</div>
    </div>
    
    <script>
    	$('#btn-mb-delete').click(function(){
    		$('.lt-box-delete').fadeIn();
    	});
    	
    	$('#btn-cancell').click(function(){
    		$('.lt-box-delete').fadeOut();
    	});
    </script>
    
<%@ include file="../include/footer.jsp" %>