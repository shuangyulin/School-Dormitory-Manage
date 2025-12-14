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


import com.dao.SushehuodongDao;
import com.entity.SushehuodongEntity;
import com.service.SushehuodongService;
import com.entity.vo.SushehuodongVO;
import com.entity.view.SushehuodongView;

@Service("sushehuodongService")
public class SushehuodongServiceImpl extends ServiceImpl<SushehuodongDao, SushehuodongEntity> implements SushehuodongService {
	

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<SushehuodongEntity> page = this.selectPage(
                new Query<SushehuodongEntity>(params).getPage(),
                new EntityWrapper<SushehuodongEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<SushehuodongEntity> wrapper) {
		  Page<SushehuodongView> page =new Query<SushehuodongView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<SushehuodongVO> selectListVO(Wrapper<SushehuodongEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public SushehuodongVO selectVO(Wrapper<SushehuodongEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<SushehuodongView> selectListView(Wrapper<SushehuodongEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public SushehuodongView selectView(Wrapper<SushehuodongEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
