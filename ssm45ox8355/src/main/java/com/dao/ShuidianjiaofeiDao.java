package com.dao;

import com.entity.ShuidianjiaofeiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.ShuidianjiaofeiVO;
import com.entity.view.ShuidianjiaofeiView;


/**
 * 水电缴费
 * 
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
public interface ShuidianjiaofeiDao extends BaseMapper<ShuidianjiaofeiEntity> {
	
	List<ShuidianjiaofeiVO> selectListVO(@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);
	
	ShuidianjiaofeiVO selectVO(@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);
	
	List<ShuidianjiaofeiView> selectListView(@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);

	List<ShuidianjiaofeiView> selectListView(Pagination page,@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);

	
	ShuidianjiaofeiView selectView(@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);
	

    List<Map<String, Object>> selectValue(@Param("params")Map<String, Object> params,@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);

    List<Map<String, Object>> selectGroup(@Param("params") Map<String, Object> params,@Param("ew") Wrapper<ShuidianjiaofeiEntity> wrapper);



}
