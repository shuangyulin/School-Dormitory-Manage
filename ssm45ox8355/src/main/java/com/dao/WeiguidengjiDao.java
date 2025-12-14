package com.dao;

import com.entity.WeiguidengjiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.WeiguidengjiVO;
import com.entity.view.WeiguidengjiView;


/**
 * 违规登记
 * 
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
public interface WeiguidengjiDao extends BaseMapper<WeiguidengjiEntity> {
	
	List<WeiguidengjiVO> selectListVO(@Param("ew") Wrapper<WeiguidengjiEntity> wrapper);
	
	WeiguidengjiVO selectVO(@Param("ew") Wrapper<WeiguidengjiEntity> wrapper);
	
	List<WeiguidengjiView> selectListView(@Param("ew") Wrapper<WeiguidengjiEntity> wrapper);

	List<WeiguidengjiView> selectListView(Pagination page,@Param("ew") Wrapper<WeiguidengjiEntity> wrapper);

	
	WeiguidengjiView selectView(@Param("ew") Wrapper<WeiguidengjiEntity> wrapper);
	

}
