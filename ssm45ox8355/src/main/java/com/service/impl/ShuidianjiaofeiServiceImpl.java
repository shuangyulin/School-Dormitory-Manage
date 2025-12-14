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


import com.dao.ShuidianjiaofeiDao;
import com.entity.ShuidianjiaofeiEntity;
import com.service.ShuidianjiaofeiService;
import com.entity.vo.ShuidianjiaofeiVO;
import com.entity.view.ShuidianjiaofeiView;

@Service("shuidianjiaofeiService")
public class ShuidianjiaofeiServiceImpl extends ServiceImpl<ShuidianjiaofeiDao, ShuidianjiaofeiEntity> implements ShuidianjiaofeiService {
	

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ShuidianjiaofeiEntity> page = this.selectPage(
                new Query<ShuidianjiaofeiEntity>(params).getPage(),
                new EntityWrapper<ShuidianjiaofeiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ShuidianjiaofeiEntity> wrapper) {
		  Page<ShuidianjiaofeiView> page =new Query<ShuidianjiaofeiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<ShuidianjiaofeiVO> selectListVO(Wrapper<ShuidianjiaofeiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ShuidianjiaofeiVO selectVO(Wrapper<ShuidianjiaofeiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ShuidianjiaofeiView> selectListView(Wrapper<ShuidianjiaofeiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ShuidianjiaofeiView selectView(Wrapper<ShuidianjiaofeiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}

    @Override
    public List<Map<String, Object>> selectValue(Map<String, Object> params, Wrapper<ShuidianjiaofeiEntity> wrapper) {
        return baseMapper.selectValue(params, wrapper);
    }

    @Override
    public List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params, Wrapper<ShuidianjiaofeiEntity> wrapper) {
        return baseMapper.selectTimeStatValue(params, wrapper);
    }

    @Override
    public List<Map<String, Object>> selectGroup(Map<String, Object> params, Wrapper<ShuidianjiaofeiEntity> wrapper) {
        return baseMapper.selectGroup(params, wrapper);
    }



}
