package com.dao;

import com.entity.SusheweixiuEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.SusheweixiuVO;
import com.entity.view.SusheweixiuView;


/**
 * 宿舍维修
 * 
 * @author 
 * @email 
 * @date 2025-05-09 17:19:28
 */
public interface SusheweixiuDao extends BaseMapper<SusheweixiuEntity> {
	
	List<SusheweixiuVO> selectListVO(@Param("ew") Wrapper<SusheweixiuEntity> wrapper);
	
	SusheweixiuVO selectVO(@Param("ew") Wrapper<SusheweixiuEntity> wrapper);
	
	List<SusheweixiuView> selectListView(@Param("ew") Wrapper<SusheweixiuEntity> wrapper);

	List<SusheweixiuView> selectListView(Pagination page,@Param("ew") Wrapper<SusheweixiuEntity> wrapper);

	
	SusheweixiuView selectView(@Param("ew") Wrapper<SusheweixiuEntity> wrapper);
	

}
