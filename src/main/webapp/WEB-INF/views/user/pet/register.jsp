<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="bn">
    	<h2><span>Pet </span>REGISTER</h2>
    </div>
	
    <link rel="stylesheet" href="/resources/css/pet.css">
	
	<section>
	    <form action="/user/pet/register" method="post" enctype="multipart/form-data">
		    <input type="hidden" name="mb_id" value="${member.mb_id}">
		    
	    	<ul class="pet-frm-wrap pet-reg-wrap">
	    		<li><input type="text" name="pet_name" placeholder="펫이름 입력" autofocus required class="form-control"></li>
	    		<li><input type="text" name="pet_breed" placeholder="펫품종 입력" class="form-control"></li>
	    		<li><input type="date" name="pet_birth" placeholder="생년월일 입력" class="form-control"></li>
	    		<li><input type="number" name="pet_weight" placeholder="몸무게(kg) 입력" min="0" max="999" step="1" class="form-control"></li>
	    		<li>
	    			<input id="male" type="radio" name="pet_gender" value="m" checked>
	    			<label for="male" class="btn btn-primary btn-blank">수컷</label>
	    			<input id="female" type="radio" name="pet_gender" value="f">
	    			<label for="female" class="btn btn-primary btn-blank">암컷</label>
	    		</li>
	    		<%--
	    		<li>
		    		<label for="pet_photo">펫 사진:</label>
					<input type="file" id="pet_photo" name="pet_photo" class="form-control">
				</li>
				--%>
				<li><button type="submit" class="btn btn-lg btn-dark">마이펫 등록</button></li>
	    	</ul>
	    </form>
	    
		<script>
		$(function(){
			$('#pet-search').keyup(function(){
				var value = $(this).val().toLowerCase();
				
				$('.pet-info-wrap > li').filter(function(){
					$(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
				});
			});
		});
		</script>
    	
	    <div class="search-wrap">
			<input type="search" id="pet-search" placeholder="마이펫 입력" class="form-control">
		</div>
		
		<ul class="pet-info-wrap">
		<c:forEach var="petvo" items="${petList}">
			<li>
				<h4>${petvo.pet_name}</h4>
				<%--
				<c:if test="${not empty petvo.pet_photo}">
                <p class="pet-photo">
                    <img src="/upload/pet/${petvo.pet_photo}"
                         alt="${petvo.pet_name}"
                         width="120">
                </p>
	            </c:if>
	            --%>
				<p class="breed">품종 : ${petvo.pet_breed}</p>
				<p>생년월일 : ${petvo.pet_birth}</p>
				<p>몸무게 : ${petvo.pet_weight} kg</p>
				<p>
					성별 : 
					<c:choose>
						<c:when test="${petvo.pet_gender == 'm'}">수컷</c:when>
						<c:when test="${petvo.pet_gender == 'f'}">암컷</c:when>
						<c:otherwise>미입력</c:otherwise>
					</c:choose>
				</p>
				<p>등록일 : <fmt:formatDate value="${petvo.pet_regdate}" pattern="yyyy년 MM월 dd일" /></p>
				<p>수정일 : <fmt:formatDate value="${petvo.pet_moddate}" pattern="yyyy년 MM월 dd일" /></p>
				<c:if test="${member != null}">
				<div class="pet-group-btn">
					<a href="/user/pet/modify?pet_no=${petvo.pet_no}" class="btn btn-success btn-lg">수 정</a>
					<%-- 사용자 요청 URL에 데이터를 포함(URI)하여 전달한다. pet_no 변수에 용품 번호 값을 저장하여 전달한다. --%>
					<button type="button" class="openDelete btn btn-danger btn-lg">삭제</button>
				</div>
				</c:if>
				
				<div class="deleteModal lightbox">
					<div class="lightbox-inner">
					    <p id="deleteText">정말 삭제하시겠습니까?</p>
					    <div class="btn-area">
					        <a href="/user/pet/delete?pet_no=${petvo.pet_no}" class="btn btn-danger">삭 제</a>
					        <button class="cancelDelete btn btn-secondary">취 소</button>
						</div>
					</div>
				</div>
			</li>
		</c:forEach>
		</ul>
    </section>
    
	<script>
		$(function () {
			
		    $(".openDelete").click(function () {
		        $(this).closest("li").find(".deleteModal").fadeIn();
		    });
		    
		    $(".cancelDelete").click(function () {
		        $(this).closest(".deleteModal").fadeOut();
		    });
		    
		});
	</script>

<%@ include file="../include/footer.jsp" %>