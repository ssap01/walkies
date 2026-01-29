<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    <script src="/resources/ckeditor/ckeditor.js"></script>
    
    <div class="bn">
    	<h2><span>Item </span>INFORMATION</h2>
    </div>
    
    <section>
		
		<div class="im-view-wrap">
			<img src="/attach/${item.im_thumbnail}">
			
			<div class="im-view-info">
				<h3>${item.im_name}</h3>
				<p class="author">브랜드 : ${item.im_brand}</p>
				<p>제조사 : ${item.im_manufacturer}</p>
				<p>제조연도 : ${item.im_year}</p>
				<p>용품유형 : ${item.im_type}</p>
				<p>모델번호 : ${item.im_model_no}</p>
				<p>일련번호 : ${item.im_serial_no}</p>
			</div>
			
			<div class="im-view-subinfo">
				<p>대여가격 : <fmt:formatNumber value="${item.im_rental_price}" pattern="#,###,###" /> 원</p>
				<p>
				<c:if test="${item.im_rental_able == 0}">
					용품상태 : 검토중
				</c:if>
				<c:if test="${item.im_rental_able == 1}">
					용품상태 : 대여 가능
				</c:if>
				<c:if test="${item.im_rental_able == 2}">
					용품상태 : 대여중
				</c:if>
				</p>
				<p>작성일 : <fmt:formatDate value="${item.im_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				<p>수정일 : <fmt:formatDate value="${item.im_moddate}" pattern="yyyy년 MM월 dd일" /></p>
				<p>
					<c:if test="${item.im_rental_able == 1}">
					<a href="/user/rental/register?im_no=${item.im_no}" class="btn btn-lg btn-danger">용품 대여 예약</a>
					</c:if>
					<c:if test="${item.im_rental_able == 2}">
					<button type="button" class="btn btn-lg btn-danger" disabled>용품 대여중</button>
					</c:if>
					<a href="/user/rental/list" class="btn btn-lg btn-primary">용품 목록</a>
				</p>
			</div>
		</div>
		
		<div class="im-view-container">
			<h3>용품 상세 설명</h3>
			<div class="im-view-content mt50">${item.im_content}</div>
			
			<h3>용품 상품평 작성</h3>
			<form action="/reply/item/register" method="post">
				<input type="hidden" name="im_no" value="${item.im_no}">
				<input type="hidden" name="re_writer" value="${member.mb_nickname}">
				
				<ul class="re-reg-wrap">
					<li>
						<c:if test="${member != null}">
						<button type="submit" class="btn btn-dark">용품평 작성</button>
						</c:if>
					</li>
					<li>
						<textarea name="re_content" id="contents"></textarea>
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
			</form>
			
			<c:forEach var="reply" items="${replyList}" >
			<ul class="re-list-wrap">
				<li>
					<p>작성자 : ${reply.re_writer}</p>
					<p>작성일 : <fmt:formatDate value="${reply.re_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				</li>
				<li>
					<div class="re-content">${reply.re_content}</div>
					<c:if test="${member != null}">
					<c:if test="${member.mb_nickname == reply.re_writer or member.mb_id == 'admin'}">
					<div class="im-group-btn">
						<a href="/reply/item/modify?re_no=${reply.re_no}&im_no=${item.im_no}" class="btn btn-sm btn-success">수정</a>
						<button type="button" class="btn-reply-delete btn btn-sm btn-danger">삭제</a>
					</div>
					</c:if>
					</c:if>
				</li>
			</ul>
			
			<div class="lt-box-delete">
		    	<p>※ 댓글을 정말 삭제하시겠습니까?</p>
		    	<div class="us-btn-group">
		   			<a href="/reply/item/delete?re_no=${reply.re_no}&im_no=${item.im_no}" class="btn btn-lg btn-primary">확 인</a>
		   			<button type="button" class="btn-cancell btn btn-lg btn-danger">취 소</button>
		   		</div>
		    </div>
			</c:forEach>
		</div>
		
    </section>
    
    <script>
    	$('.btn-reply-delete').click(function(){
    		$('.lt-box-delete').fadeIn();
    	});
    	
    	$('.btn-cancell').click(function(){
    		$('.lt-box-delete').fadeOut();
    	});
    </script>

<%@ include file="../include/footer.jsp" %>