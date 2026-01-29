<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Item </span>MODIFY</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    <script src="/resources/ckeditor/ckeditor.js"></script>
    
    <section>
	    <form action="/admin/item/modify" method="post" enctype="multipart/form-data">
	    	<input type="hidden" name="im_no" value="${modify.im_no}">
	    	<input type="hidden" name="im_thumbnail" value="${modify.im_thumbnail}">
	    	<input type="hidden" name="staff_id" value="${staff.staff_id}">
	    	
	    	<ul class="im-reg-frm">
	    		<li><input type="text" name="im_name" value="${modify.im_name}" autofocus required class="form-control"></li>
	    		<li><input type="text" name="im_brand" value="${modify.im_brand}" required class="form-control"></li>
	    		<li><input type="text" name="im_manufacturer" value="${modify.im_manufacturer}" required class="form-control"></li>
	    		<li><input type="date" name="im_year" value="${modify.im_year}" required class="form-control"></li>
	    		<li><input type="number" name="im_rental_price" value="${modify.im_rental_price}" class="form-control"></li>
	    		<li>
	    			<input id="stroller" type="radio" name="im_type" value="유모차" <c:if test="${modify.im_type eq '유모차'}"> checked </c:if>>
	    			<label for="stroller" class="btn btn-secondary btn-blank">유모차</label>
	    			<input id="toy" type="radio" name="im_type" value="장난감" <c:if test="${modify.im_type eq '장난감'}"> checked </c:if>>
	    			<label for="toy" class="btn btn-secondary btn-blank">장난감</label>
	    			<input id="collar_harness" type="radio" name="im_type" value="목줄/하네스" <c:if test="${modify.im_type eq '목줄/하네스'}"> checked </c:if>>
	    			<label for="collar_harness" class="btn btn-secondary btn-blank">목줄/하네스</label>
	    			<input id="bed_cushion" type="radio" name="im_type" value="침대/방석" <c:if test="${modify.im_type eq '침대/방석'}"> checked </c:if>>
	    			<label for="bed_cushion" class="btn btn-secondary btn-blank">침대/방석</label>
	    		</li>
	    		<li>
	    			<label>용품 사진 : </label>
	    			<input type="file" name="file" class="form-control">
	    			<%-- name 속성값인 file에는 원본 파일명이 저장된다. --%>
	    			<%-- UploadFileService 객체에서 UUID 클래스의 randomUUID()로 랜덤한 값(중복 X)을 얻어서 파일명을 변경한 후 ItemVO의 인스턴스 변수 im_thumbnail에 저장하여 덮어쓰기를 방지한다. --%>
	    		</li>
	    		<li>
	    			<label>용품 상세 설명</label>
	    			<textarea id="contents" name="im_content" class="form-control">${modify.im_content}</textarea>
					<script>
						var ckeditor_config = { // CKEditor 설정
							width: '100%',
							height: '500px',
							resize_enable: false,
							enterMode: CKEDITOR.ENTER_BR, // enter 키를 누르면 줄바꿈
							shiftEnterMode: CKEDITOR.ENTER_P,
							filebrowserUploadUrl: "/common/ckUpload"
							// 사용자 요청 URL(CkUploadController에서 매핑한다.)
						};
				
						CKEDITOR.replace("contents", ckeditor_config);
						// CKEditor가 적용된 <textarea>로 변경한다.
					</script>
	    		</li>
	    		<li><input type="text" name="im_model_no" value="${modify.im_model_no}" required class="form-control"></li>
	    		<li><input type="text" name="im_serial_no" value="${modify.im_serial_no}" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-dark btn-lg">용품 수정</button>
	    			<a href="/admin/item/list" class="btn btn-primary btn-lg">용품 목록</a>
	    		</li>
	    	</ul>
	    </form>
    </section>

<%@ include file="../include/footer.jsp" %>