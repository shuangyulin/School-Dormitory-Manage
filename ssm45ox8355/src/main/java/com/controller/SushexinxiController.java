package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;

import com.utils.ValidatorUtils;
import com.utils.DeSensUtil;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;

import com.entity.SushexinxiEntity;
import com.entity.view.SushexinxiView;

import com.service.SushexinxiService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;

/**
 * 宿舍信息
 * 后端接口
 * @author 
 * @email 
 * @date 2025-05-09 17:19:28
 */
@RestController
@RequestMapping("/sushexinxi")
public class SushexinxiController {
    @Autowired
    private SushexinxiService sushexinxiService;









    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,SushexinxiEntity sushexinxi,
		HttpServletRequest request){

		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("suguan")) {
			sushexinxi.setSuguanzhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<SushexinxiEntity> ew = new EntityWrapper<SushexinxiEntity>();


        //查询结果
		PageUtils page = sushexinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, sushexinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }

    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,SushexinxiEntity sushexinxi,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<SushexinxiEntity> ew = new EntityWrapper<SushexinxiEntity>();

        //查询结果
		PageUtils page = sushexinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, sushexinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( SushexinxiEntity sushexinxi){
       	EntityWrapper<SushexinxiEntity> ew = new EntityWrapper<SushexinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( sushexinxi, "sushexinxi"));
        return R.ok().put("data", sushexinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(SushexinxiEntity sushexinxi){
        EntityWrapper< SushexinxiEntity> ew = new EntityWrapper< SushexinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( sushexinxi, "sushexinxi"));
		SushexinxiView sushexinxiView =  sushexinxiService.selectView(ew);
		return R.ok("查询宿舍信息成功").put("data", sushexinxiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        SushexinxiEntity sushexinxi = sushexinxiService.selectById(id);
        sushexinxi = sushexinxiService.selectView(new EntityWrapper<SushexinxiEntity>().eq("id", id));
				Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(sushexinxi,deSens);
        return R.ok().put("data", sushexinxi);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        SushexinxiEntity sushexinxi = sushexinxiService.selectById(id);
        sushexinxi = sushexinxiService.selectView(new EntityWrapper<SushexinxiEntity>().eq("id", id));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(sushexinxi,deSens);
        return R.ok().put("data", sushexinxi);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody SushexinxiEntity sushexinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(sushexinxi);

        sushexinxiService.insert(sushexinxi);
        return R.ok().put("data",sushexinxi.getId());
    }

    /**
     * 前台保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody SushexinxiEntity sushexinxi, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(sushexinxi);

        sushexinxiService.insert(sushexinxi);
        return R.ok().put("data",sushexinxi.getId());
    }




    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody SushexinxiEntity sushexinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(sushexinxi);
        //全部更新
        sushexinxiService.updateById(sushexinxi);
        return R.ok();
    }




    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        sushexinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
