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

import com.entity.FangkeshenbaoEntity;
import com.entity.view.FangkeshenbaoView;

import com.service.FangkeshenbaoService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;

/**
 * 访客申报
 * 后端接口
 * @author 
 * @email 
 * @date 2025-05-09 17:19:29
 */
@RestController
@RequestMapping("/fangkeshenbao")
public class FangkeshenbaoController {
    @Autowired
    private FangkeshenbaoService fangkeshenbaoService;









    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,FangkeshenbaoEntity fangkeshenbao,
		HttpServletRequest request){

		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("xuesheng")) {
			fangkeshenbao.setXueshengzhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<FangkeshenbaoEntity> ew = new EntityWrapper<FangkeshenbaoEntity>();


        //查询结果
		PageUtils page = fangkeshenbaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, fangkeshenbao), params), params));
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
    public R list(@RequestParam Map<String, Object> params,FangkeshenbaoEntity fangkeshenbao,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<FangkeshenbaoEntity> ew = new EntityWrapper<FangkeshenbaoEntity>();

        //查询结果
		PageUtils page = fangkeshenbaoService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, fangkeshenbao), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( FangkeshenbaoEntity fangkeshenbao){
       	EntityWrapper<FangkeshenbaoEntity> ew = new EntityWrapper<FangkeshenbaoEntity>();
      	ew.allEq(MPUtil.allEQMapPre( fangkeshenbao, "fangkeshenbao"));
        return R.ok().put("data", fangkeshenbaoService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(FangkeshenbaoEntity fangkeshenbao){
        EntityWrapper< FangkeshenbaoEntity> ew = new EntityWrapper< FangkeshenbaoEntity>();
 		ew.allEq(MPUtil.allEQMapPre( fangkeshenbao, "fangkeshenbao"));
		FangkeshenbaoView fangkeshenbaoView =  fangkeshenbaoService.selectView(ew);
		return R.ok("查询访客申报成功").put("data", fangkeshenbaoView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        FangkeshenbaoEntity fangkeshenbao = fangkeshenbaoService.selectById(id);
        fangkeshenbao = fangkeshenbaoService.selectView(new EntityWrapper<FangkeshenbaoEntity>().eq("id", id));
				Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(fangkeshenbao,deSens);
        return R.ok().put("data", fangkeshenbao);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        FangkeshenbaoEntity fangkeshenbao = fangkeshenbaoService.selectById(id);
        fangkeshenbao = fangkeshenbaoService.selectView(new EntityWrapper<FangkeshenbaoEntity>().eq("id", id));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(fangkeshenbao,deSens);
        return R.ok().put("data", fangkeshenbao);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody FangkeshenbaoEntity fangkeshenbao, HttpServletRequest request){
        //ValidatorUtils.validateEntity(fangkeshenbao);

        fangkeshenbaoService.insert(fangkeshenbao);
        return R.ok().put("data",fangkeshenbao.getId());
    }

    /**
     * 前台保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody FangkeshenbaoEntity fangkeshenbao, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(fangkeshenbao);

        fangkeshenbaoService.insert(fangkeshenbao);
        return R.ok().put("data",fangkeshenbao.getId());
    }




    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody FangkeshenbaoEntity fangkeshenbao, HttpServletRequest request){
        //ValidatorUtils.validateEntity(fangkeshenbao);
        //全部更新
        fangkeshenbaoService.updateById(fangkeshenbao);
        return R.ok();
    }

    /**
     * 审核
     */
    @RequestMapping("/shBatch")
    @Transactional
    public R update(@RequestBody Long[] ids, @RequestParam String sfsh, @RequestParam String shhf){
        List<FangkeshenbaoEntity> list = new ArrayList<FangkeshenbaoEntity>();
        for(Long id : ids) {
            FangkeshenbaoEntity fangkeshenbao = fangkeshenbaoService.selectById(id);
            fangkeshenbao.setSfsh(sfsh);
            fangkeshenbao.setShhf(shhf);
            list.add(fangkeshenbao);
        }
        fangkeshenbaoService.updateBatchById(list);
        return R.ok();
    }



    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        fangkeshenbaoService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
