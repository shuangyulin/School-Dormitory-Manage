package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.WeiguifenleiDao;
import com.entity.WeiguifenleiEntity;
import com.service.WeiguifenleiService;
import com.entity.vo.WeiguifenleiVO;
import com.entity.view.WeiguifenleiView;

@Service("weiguifenleiService")
public class WeiguifenleiServiceImpl extends ServiceImpl<WeiguifenleiDao, WeiguifenleiEntity> implements WeiguifenleiService {
	

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<WeiguifenleiEntity> page = this.selectPage(
                new Query<WeiguifenleiEntity>(params).getPage(),
                new EntityWrapper<WeiguifenleiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<WeiguifenleiEntity> wrapper) {
		  Page<WeiguifenleiView> page =new Query<WeiguifenleiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<WeiguifenleiVO> selectListVO(Wrapper<WeiguifenleiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public WeiguifenleiVO selectVO(Wrapper<WeiguifenleiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<WeiguifenleiView> selectListView(Wrapper<WeiguifenleiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public WeiguifenleiView selectView(Wrapper<WeiguifenleiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
