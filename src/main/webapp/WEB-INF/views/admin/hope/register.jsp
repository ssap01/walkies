<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="../include/header.jsp" %>

    <div class="adm-bn">
    	<h2><span>Hope Item </span>REGISTER</h2>
    </div>
    
    <link rel="stylesheet" href="/resources/css/item.css">
    <script src="/resources/ckeditor/ckeditor.js"></script>
    
    <section>
	    <form action="/admin/hope/register" method="post" enctype="multipart/form-data">
	    	<input type="hidden" name="staff_id" value="${staff.staff_id}">
	    
	    	<ul class="im-reg-frm">
	    		<li><input type="text" name="im_name" value="${hopeItemVO.hi_name}" autofocus required class="form-control"></li>
	    		<li><input type="text" name="im_brand" value="${hopeItemVO.hi_brand}" required class="form-control"></li>
	    		<li><input type="text" name="im_manufacturer" value="${hopeItemVO.hi_manufacturer}" required class="form-control"></li>
	    		<li><input type="date" name="im_year" value="${hopeItemVO.hi_year}" required class="form-control"></li>
	    		<li><input type="number" name="im_rental_price" placeholder="용품 대여 가격" class="form-control"></li>
				<li>
				    <input id="stroller" type="radio" name="im_type" value="유모차" checked>
				    <label for="stroller" class="btn btn-secondary btn-blank">유모차</label>
				    <input id="toy" type="radio" name="im_type" value="장난감">
				    <label for="toy" class="btn btn-secondary btn-blank">장난감</label>
				    <input id="collar_harness" type="radio" name="im_type" value="목줄/하네스">
				    <label for="collar_harness" class="btn btn-secondary btn-blank">목줄/하네스</label>
				    <input id="bed_cushion" type="radio" name="im_type" value="침대/방석">
				    <label for="bed_cushion" class="btn btn-secondary btn-blank">침대/방석</label>
				</li>
	    		<li>
	    			<label>용품 사진 : </label>
	    			<input type="file" name="file" class="form-control">
	    		</li>
	    		<li>
	    			<label>용품 상세 설명</label>
	    			<textarea id="contents" name="im_content" class="form-control"></textarea>
					<script>
						var ckeditor_config = { // CKEditor 설정
							width: '100%',
							height: '500px',
							resize_enable: false,
							enterMode: CKEDITOR.ENTER_BR,
							shiftEnterMode: CKEDITOR.ENTER_P,
							filebrowserUploadUrl: "/common/ckUpload"
						};
				
						CKEDITOR.replace("contents", ckeditor_config);
					</script>
	    		</li>
	    		<li><input type="text" name="im_model_no" placeholder="모델 번호 입력" required class="form-control"></li>
	    		<li><input type="text" name="im_serial_no" placeholder="일련 번호 입력" required class="form-control"></li>
	    		<li>
	    			<button type="submit" class="btn btn-dark btn-lg">신규 용품 등록</button>
	    			<a href="/admin/item/list" class="btn btn-primary btn-lg">용품 목록</a>
	    		</li>
	    	</ul>
	    </form>
    </section>

<%@ include file="../include/footer.jsp" %>