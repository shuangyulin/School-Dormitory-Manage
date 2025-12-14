package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.SusheweixiuEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.SusheweixiuVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.SusheweixiuView;


/**
 * 宿舍维修
 *
 * @author 
 * @email 
 * @date 2025-05-09 17:19:28
 */
public interface SusheweixiuService extends IService<SusheweixiuEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<SusheweixiuVO> selectListVO(Wrapper<SusheweixiuEntity> wrapper);
   	
   	SusheweixiuVO selectVO(@Param("ew") Wrapper<SusheweixiuEntity> wrapper);
   	
   	List<SusheweixiuView> selectListView(Wrapper<SusheweixiuEntity> wrapper);
   	
   	SusheweixiuView selectView(@Param("ew") Wrapper<SusheweixiuEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<SusheweixiuEntity> wrapper);

   	

}

