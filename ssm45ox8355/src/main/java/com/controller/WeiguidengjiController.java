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

import com.entity.WeiguidengjiEntity;
import com.entity.view.WeiguidengjiView;

import com.service.WeiguidengjiService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;

/**
 * 违规登记
 * 后端接口
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
@RestController
@RequestMapping("/weiguidengji")
public class WeiguidengjiController {
    @Autowired
    private WeiguidengjiService weiguidengjiService;









    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,WeiguidengjiEntity weiguidengji,
		HttpServletRequest request){

		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("suguan")) {
			weiguidengji.setSuguanzhanghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("xuesheng")) {
			weiguidengji.setXueshengzhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<WeiguidengjiEntity> ew = new EntityWrapper<WeiguidengjiEntity>();


        //查询结果
		PageUtils page = weiguidengjiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, weiguidengji), params), params));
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
    public R list(@RequestParam Map<String, Object> params,WeiguidengjiEntity weiguidengji,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<WeiguidengjiEntity> ew = new EntityWrapper<WeiguidengjiEntity>();

        //查询结果
		PageUtils page = weiguidengjiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, weiguidengji), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( WeiguidengjiEntity weiguidengji){
       	EntityWrapper<WeiguidengjiEntity> ew = new EntityWrapper<WeiguidengjiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( weiguidengji, "weiguidengji"));
        return R.ok().put("data", weiguidengjiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(WeiguidengjiEntity weiguidengji){
        EntityWrapper< WeiguidengjiEntity> ew = new EntityWrapper< WeiguidengjiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( weiguidengji, "weiguidengji"));
		WeiguidengjiView weiguidengjiView =  weiguidengjiService.selectView(ew);
		return R.ok("查询违规登记成功").put("data", weiguidengjiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        WeiguidengjiEntity weiguidengji = weiguidengjiService.selectById(id);
        weiguidengji = weiguidengjiService.selectView(new EntityWrapper<WeiguidengjiEntity>().eq("id", id));
				Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(weiguidengji,deSens);
        return R.ok().put("data", weiguidengji);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        WeiguidengjiEntity weiguidengji = weiguidengjiService.selectById(id);
        weiguidengji = weiguidengjiService.selectView(new EntityWrapper<WeiguidengjiEntity>().eq("id", id));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(weiguidengji,deSens);
        return R.ok().put("data", weiguidengji);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody WeiguidengjiEntity weiguidengji, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weiguidengji);

        weiguidengjiService.insert(weiguidengji);
        return R.ok().put("data",weiguidengji.getId());
    }

    /**
     * 前台保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody WeiguidengjiEntity weiguidengji, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(weiguidengji);

        weiguidengjiService.insert(weiguidengji);
        return R.ok().put("data",weiguidengji.getId());
    }




    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody WeiguidengjiEntity weiguidengji, HttpServletRequest request){
        //ValidatorUtils.validateEntity(weiguidengji);
        //全部更新
        weiguidengjiService.updateById(weiguidengji);
        return R.ok();
    }




    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        weiguidengjiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
