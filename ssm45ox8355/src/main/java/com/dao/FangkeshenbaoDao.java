package com.dao;

import com.entity.FangkeshenbaoEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.FangkeshenbaoVO;
import com.entity.view.FangkeshenbaoView;


/**
 * 访客申报
 * 
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
public interface FangkeshenbaoDao extends BaseMapper<FangkeshenbaoEntity> {
	
	List<FangkeshenbaoVO> selectListVO(@Param("ew") Wrapper<FangkeshenbaoEntity> wrapper);
	
	FangkeshenbaoVO selectVO(@Param("ew") Wrapper<FangkeshenbaoEntity> wrapper);
	
	List<FangkeshenbaoView> selectListView(@Param("ew") Wrapper<FangkeshenbaoEntity> wrapper);

	List<FangkeshenbaoView> selectListView(Pagination page,@Param("ew") Wrapper<FangkeshenbaoEntity> wrapper);

	
	FangkeshenbaoView selectView(@Param("ew") Wrapper<FangkeshenbaoEntity> wrapper);
	

}
