package org.walkies.reply.item;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;

@Repository
public class ReplyItemPersistence {
	
	@Inject
	private SqlSession sqlSession;
	
	private static String namespace = "org.walkies.mappers.reply.item";
	
	
	// 용품 댓글 등록
	public void register(ReplyItemVO replyItemVO) throws Exception {
		sqlSession.insert(namespace+".register", replyItemVO);
	}
	
	// 용품 댓글 목록
	public List<ReplyItemVO> getReplyList(int im_no) throws Exception {
		return sqlSession.selectList(namespace+".getReplyList", im_no);
	}
	
	// 용품 댓글 조회
	public ReplyItemVO getReplyItemOne(ReplyItemVO replyItemVO) throws Exception {
		return sqlSession.selectOne(namespace + ".getReplyItemOne", replyItemVO);
	}
	
	// 용품 댓글 수정
	public void modify(ReplyItemVO replyItemVO) throws Exception {
		sqlSession.update(namespace + ".modify", replyItemVO);
	}
	
	// 용품 댓글 삭제
	public void delete(ReplyItemVO replyItemVO) throws Exception {
		sqlSession.delete(namespace + ".delete", replyItemVO);
	}

}