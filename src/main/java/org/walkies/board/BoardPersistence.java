package org.walkies.board;

import java.util.HashMap;
import java.util.List;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Repository;
import org.walkies.board.BoardVO;
import org.walkies.board.ReplyVO;

@Repository
public class BoardPersistence {
	
	@Inject
	private SqlSession sqlSession;
	
	private static String namespace="org.walkies.mappers.board";
	

	// 게시물 목록
	public List<BoardVO> getBoardList() throws Exception {
		return sqlSession.selectList(namespace + ".getBoardList");
	}
	
	// 게시물 개수
	public int getCount() throws Exception {
		return sqlSession.selectOne(namespace + ".getCount");
	}
	
	// 게시물 조회
	public BoardVO getBoardOne(int bno) throws Exception {
		return sqlSession.selectOne(namespace + ".getBoardOne", bno);
	}
	
	// 게시물 조회수 증가
	public void upCount(int bno) throws Exception {
		sqlSession.update(namespace + ".upCount", bno);
	}
	
	// 게시물 등록
	public void register(BoardVO bvo) throws Exception {
		sqlSession.insert(namespace + ".register", bvo);
	}
	
	// 게시물 수정
	public void update(BoardVO bvo) throws Exception {
		sqlSession.update(namespace + ".update", bvo);
	}

	// 게시물 삭제
	public void delete(int bno) throws Exception {
		sqlSession.delete(namespace + ".delete", bno);
	}
	
	// 게시물 댓글수 증가
	public void upReplyCnt(ReplyVO rvo) throws Exception {
		sqlSession.update(namespace + ".upReplyCnt", rvo);
	}
	
	// 게시물 댓글수 감소
	public void downReplyCnt(int bno) throws Exception {
		sqlSession.update(namespace+".downReplyCnt", bno);
	}

	/*
	public void downReplyCnt(int bno, int amount) throws Exception {
		HashMap map = new HashMap();
		
		map.put("bno", bno);
		map.put("amout", amount);
		
		sqlSession.update(namespace+".downReplyCnt", map);
		
	}
	*/

}