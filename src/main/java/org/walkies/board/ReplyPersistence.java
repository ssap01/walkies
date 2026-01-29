package org.walkies.board;

import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.board.ReplyVO;

@Repository
public class ReplyPersistence {
	
	@Inject
	private SqlSession sql;
	
	private static String namespace="org.walkies.mappers.reply";

	
	public void write(ReplyVO rvo) throws Exception {
		sql.insert(namespace+".write", rvo);
	}

	public List<ReplyVO> getReplyList(int bno) throws Exception {
		return sql.selectList(namespace+".getReplyList", bno);
	}

	public ReplyVO getReplyOne(ReplyVO rvo) throws Exception {
		return sql.selectOne(namespace+".getReplyOne", rvo);
	}
	
	public void boardReplyDelete(int bno) throws Exception {
	    sql.delete(namespace + ".boardReplyDelete", bno);
	}

	public void modify(ReplyVO rvo) throws Exception {
		sql.update(namespace + ".modify", rvo);
	}

	public void delete(ReplyVO rvo) throws Exception {
		sql.delete(namespace + ".delete", rvo);
	}

}