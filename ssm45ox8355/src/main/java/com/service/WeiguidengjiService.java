package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.WeiguidengjiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.WeiguidengjiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.WeiguidengjiView;


/**
 * 违规登记
 *
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
public interface WeiguidengjiService extends IService<WeiguidengjiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WeiguidengjiVO> selectListVO(Wrapper<WeiguidengjiEntity> wrapper);
   	
   	WeiguidengjiVO selectVO(@Param("ew") Wrapper<WeiguidengjiEntity> wrapper);
   	
   	List<WeiguidengjiView> selectListView(Wrapper<WeiguidengjiEntity> wrapper);
   	
   	WeiguidengjiView selectView(@Param("ew") Wrapper<WeiguidengjiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WeiguidengjiEntity> wrapper);

   	

}

