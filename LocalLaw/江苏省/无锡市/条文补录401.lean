import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第七条（节选）　申请人应当按照法律、法规和不动产登记规范的规定提交申请材料，并对材料的真实性负责。
并列义务
-/
def check_adf5ac18c003_7 : Clause := .both "申请人" "按照法律、法规和不动产登记规范的规定提交申请材料" "对材料的真实性负责"
theorem rule_adf5ac18c003_7 (f : Key → Fact) :
    evaluate check_adf5ac18c003_7 f = .opposed ↔ Opposed check_adf5ac18c003_7 f :=
  opposed_iff _ _
example : probes check_adf5ac18c003_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第十三条（节选）　需要实地查看的，登记机构应当按照法律、法规的有关规定进行实地查看。
条件义务
-/
def check_adf5ac18c003_13 : Clause := .duty "需要实地查看的" "登记机构" "按照法律、法规的有关规定进行实地查看"
theorem rule_adf5ac18c003_13 (f : Key → Fact) :
    evaluate check_adf5ac18c003_13 f = .opposed ↔ Opposed check_adf5ac18c003_13 f :=
  opposed_iff _ _
example : probes check_adf5ac18c003_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第十五条（节选）　一并申请登记产生多个不同权利的，应当在不动产登记簿上分别记载。
条件义务
-/
def check_adf5ac18c003_15 : Clause := .duty "一并申请登记产生多个不同权利的" "" "在不动产登记簿上分别记载"
theorem rule_adf5ac18c003_15 (f : Key → Fact) :
    evaluate check_adf5ac18c003_15 f = .opposed ↔ Opposed check_adf5ac18c003_15 f :=
  opposed_iff _ _
example : probes check_adf5ac18c003_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第四十一条（节选）　依法以不动产设定抵押申请不动产登记的，当事人应当共同申请抵押权登记。
条件义务
-/
def check_adf5ac18c003_41 : Clause := .duty "依法以不动产设定抵押申请不动产登记的" "当事人" "共同申请抵押权登记"
theorem rule_adf5ac18c003_41 (f : Key → Fact) :
    evaluate check_adf5ac18c003_41 f = .opposed ↔ Opposed check_adf5ac18c003_41 f :=
  opposed_iff _ _
example : probes check_adf5ac18c003_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第四十二条（节选）　以在建房屋等建筑物、构筑物申请抵押登记的，申请人应当提交享有建设用地使用权的不动产权属证书、建设工程规划许可证。
条件义务
-/
def check_adf5ac18c003_42 : Clause := .duty "以在建房屋等建筑物、构筑物申请抵押登记的" "申请人" "提交享有建设用地使用权的不动产权属证书、建设工程规划许可证"
theorem rule_adf5ac18c003_42 (f : Key → Fact) :
    evaluate check_adf5ac18c003_42 f = .opposed ↔ Opposed check_adf5ac18c003_42 f :=
  opposed_iff _ _
example : probes check_adf5ac18c003_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第六十二条（节选）　查询、复制不动产登记资料的，应当提交查询申请书、当事人身份证明、利害关系证明材料。
条件义务
-/
def check_adf5ac18c003_62 : Clause := .duty "查询、复制不动产登记资料的" "" "提交查询申请书、当事人身份证明、利害关系证明材料"
theorem rule_adf5ac18c003_62 (f : Key → Fact) :
    evaluate check_adf5ac18c003_62 f = .opposed ↔ Opposed check_adf5ac18c003_62 f :=
  opposed_iff _ _
example : probes check_adf5ac18c003_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第六十三条（节选）　律师受当事人委托申请查询不动产登记资料的，应当提交查询申请书、委托人身份证明、授权委托书、律师执业证书、律师所在单位证明材料。
条件义务
-/
def check_adf5ac18c003_63 : Clause := .duty "律师受当事人委托申请查询不动产登记资料的" "" "提交查询申请书、委托人身份证明、授权委托书、律师执业证书、律师所在单位证明材料"
theorem rule_adf5ac18c003_63 (f : Key → Fact) :
    evaluate check_adf5ac18c003_63 f = .opposed ↔ Opposed check_adf5ac18c003_63 f :=
  opposed_iff _ _
example : probes check_adf5ac18c003_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第八条（节选）　城市新开发片区、居住小区需要同步设置配建学校的，发展和改革、城乡规划、国土资源、建设等行政管理部门应当按照国家和省有关规定予以安排。
条件义务
-/
def check_823bd5d3c5d8_8 : Clause := .duty "城市新开发片区、居住小区需要同步设置配建学校的" "发展和改革、城乡规划、国土资源、建设等行政管理部门" "按照国家和省有关规定予以安排"
theorem rule_823bd5d3c5d8_8 (f : Key → Fact) :
    evaluate check_823bd5d3c5d8_8 f = .opposed ↔ Opposed check_823bd5d3c5d8_8 f :=
  opposed_iff _ _
example : probes check_823bd5d3c5d8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三十一条（节选）　市、县级市、区教育行政部门应当对本行政区域内义务教育的质量状况进行监测，并将结果向社会公布。
并列义务
-/
def check_823bd5d3c5d8_31 : Clause := .both "市、县级市、区教育行政部门" "对本行政区域内义务教育的质量状况进行监测" "将结果向社会公布"
theorem rule_823bd5d3c5d8_31 (f : Key → Fact) :
    evaluate check_823bd5d3c5d8_31 f = .opposed ↔ Opposed check_823bd5d3c5d8_31 f :=
  opposed_iff _ _
example : probes check_823bd5d3c5d8_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三十二条（节选）　市、县级市、区人民政府应当依法足额征收教育费附加、地方教育附加，并按规定从土地出让净收益中足额计提教育资金。
并列义务
-/
def check_823bd5d3c5d8_32 : Clause := .both "市、县级市、区人民政府" "依法足额征收教育费附加、地方教育附加" "按规定从土地出让净收益中足额计提教育资金"
theorem rule_823bd5d3c5d8_32 (f : Key → Fact) :
    evaluate check_823bd5d3c5d8_32 f = .opposed ↔ Opposed check_823bd5d3c5d8_32 f :=
  opposed_iff _ _
example : probes check_823bd5d3c5d8_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三十四条（节选）　市财政、教育行政部门应当制定城乡统一的校舍维修改造经费基本标准，并根据学校校舍维修改造的实际需要逐步提高。
并列义务
-/
def check_823bd5d3c5d8_34 : Clause := .both "市财政、教育行政部门" "制定城乡统一的校舍维修改造经费基本标准" "根据学校校舍维修改造的实际需要逐步提高"
theorem rule_823bd5d3c5d8_34 (f : Key → Fact) :
    evaluate check_823bd5d3c5d8_34 f = .opposed ↔ Opposed check_823bd5d3c5d8_34 f :=
  opposed_iff _ _
example : probes check_823bd5d3c5d8_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第四十条（节选）　民办学校承担义务教育任务的，市、县级市、区人民政府应当按照规定给予相应的政策扶持和经费支持。
条件义务
-/
def check_823bd5d3c5d8_40 : Clause := .duty "民办学校承担义务教育任务的" "市、县级市、区人民政府" "按照规定给予相应的政策扶持和经费支持"
theorem rule_823bd5d3c5d8_40 (f : Key → Fact) :
    evaluate check_823bd5d3c5d8_40 f = .opposed ↔ Opposed check_823bd5d3c5d8_40 f :=
  opposed_iff _ _
example : probes check_823bd5d3c5d8_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十一条（节选）　公用企事业单位应当对收费项目明码标价，并按照规定履行成本信息报送和公开义务。
并列义务
-/
def check_fdb5285a6d90_51 : Clause := .both "公用企事业单位" "对收费项目明码标价" "按照规定履行成本信息报送和公开义务"
theorem rule_fdb5285a6d90_51 (f : Key → Fact) :
    evaluate check_fdb5285a6d90_51 f = .opposed ↔ Opposed check_fdb5285a6d90_51 f :=
  opposed_iff _ _
example : probes check_fdb5285a6d90_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十五条（节选）　市人民政府有关部门应当按照国家和省有关规定制定并适时调整涉企轻微违法行为不予行政处罚和涉企一般违法行为从轻减轻行政处罚的清单，并及时向社会公布。
并列义务
-/
def check_fdb5285a6d90_55 : Clause := .both "市人民政府有关部门" "按照国家和省有关规定制定并适时调整涉企轻微违法行为不予行政处罚和涉企一般违法行为从轻减轻行政处罚的清单" "及时向社会公布"
theorem rule_fdb5285a6d90_55 (f : Key → Fact) :
    evaluate check_fdb5285a6d90_55 f = .opposed ↔ Opposed check_fdb5285a6d90_55 f :=
  opposed_iff _ _
example : probes check_fdb5285a6d90_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十七条（节选）　行政执法部门对采用非强制性手段能够达到行政管理目的的，不得实施行政强制。
条件禁止
-/
def check_fdb5285a6d90_57 : Clause := .ban "行政执法部门对采用非强制性手段能够达到行政管理目的的" "" "实施行政强制"
theorem rule_fdb5285a6d90_57 (f : Key → Fact) :
    evaluate check_fdb5285a6d90_57 f = .opposed ↔ Opposed check_fdb5285a6d90_57 f :=
  opposed_iff _ _
example : probes check_fdb5285a6d90_57 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第十五条（节选）　新建、改建、扩建的建筑物对水压要求超过供水管网正常服务压力的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_6c0c2b241c1d_15 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过供水管网正常服务压力的" "建设单位" "配套建设二次供水设施"
theorem rule_6c0c2b241c1d_15 (f : Key → Fact) :
    evaluate check_6c0c2b241c1d_15 f = .opposed ↔ Opposed check_6c0c2b241c1d_15 f :=
  opposed_iff _ _
example : probes check_6c0c2b241c1d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第十七条（节选）　已经建成的居民住宅的输配水管网、二次供水设施以及户表工程需要改造的，市、县级市人民政府应当组织供水等相关部门编制改造计划并组织实施。
条件义务
-/
def check_6c0c2b241c1d_17 : Clause := .duty "已经建成的居民住宅的输配水管网、二次供水设施以及户表工程需要改造的" "市、县级市人民政府" "组织供水等相关部门编制改造计划并组织实施"
theorem rule_6c0c2b241c1d_17 (f : Key → Fact) :
    evaluate check_6c0c2b241c1d_17 f = .opposed ↔ Opposed check_6c0c2b241c1d_17 f :=
  opposed_iff _ _
example : probes check_6c0c2b241c1d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三十二条（节选）　用户逾期不支付水费的，应当按照合同约定支付违约金。
条件义务
-/
def check_6c0c2b241c1d_32 : Clause := .duty "用户逾期不支付水费的" "" "按照合同约定支付违约金"
theorem rule_6c0c2b241c1d_32 (f : Key → Fact) :
    evaluate check_6c0c2b241c1d_32 f = .opposed ↔ Opposed check_6c0c2b241c1d_32 f :=
  opposed_iff _ _
example : probes check_6c0c2b241c1d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三十四条（节选）　用户需要供水企业供水或者需要变更用户名称、增加供水量、变更用水类别、暂停供水、终止供水或者恢复供水的，应当到供水营业场所办理有关手续。
条件义务
-/
def check_6c0c2b241c1d_34 : Clause := .duty "用户需要供水企业供水或者需要变更用户名称、增加供水量、变更用水类别、暂停供水、终止供水或者恢复供水的" "" "到供水营业场所办理有关手续"
theorem rule_6c0c2b241c1d_34 (f : Key → Fact) :
    evaluate check_6c0c2b241c1d_34 f = .opposed ↔ Opposed check_6c0c2b241c1d_34 f :=
  opposed_iff _ _
example : probes check_6c0c2b241c1d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第四十条（节选）　事故对居民生活用水造成较大影响或者属人为造成供水设施损坏的，供水企业应当在抢修的同时报告供水行政主管部门。
条件义务
-/
def check_6c0c2b241c1d_40 : Clause := .duty "事故对居民生活用水造成较大影响或者属人为造成供水设施损坏的" "供水企业" "在抢修的同时报告供水行政主管部门"
theorem rule_6c0c2b241c1d_40 (f : Key → Fact) :
    evaluate check_6c0c2b241c1d_40 f = .opposed ↔ Opposed check_6c0c2b241c1d_40 f :=
  opposed_iff _ _
example : probes check_6c0c2b241c1d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第四十五条（节选）　计划用水户实际用水量超出用水计划指标的，应当缴纳超计划用水加价水费。
条件义务
-/
def check_6c0c2b241c1d_45 : Clause := .duty "计划用水户实际用水量超出用水计划指标的" "" "缴纳超计划用水加价水费"
theorem rule_6c0c2b241c1d_45 (f : Key → Fact) :
    evaluate check_6c0c2b241c1d_45 f = .opposed ↔ Opposed check_6c0c2b241c1d_45 f :=
  opposed_iff _ _
example : probes check_6c0c2b241c1d_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十条（节选）　公路勘察设计、施工和工程监理单位应当按照法律、法规、规章、公路工程技术规范和合同约定开展工作，并对公路工程的质量、安全以及环境保护承担相应责任。
并列义务
-/
def check_583625fa1c80_20 : Clause := .both "公路勘察设计、施工和工程监理单位" "按照法律、法规、规章、公路工程技术规范和合同约定开展工作" "对公路工程的质量、安全以及环境保护承担相应责任"
theorem rule_583625fa1c80_20 (f : Key → Fact) :
    evaluate check_583625fa1c80_20 f = .opposed ↔ Opposed check_583625fa1c80_20 f :=
  opposed_iff _ _
example : probes check_583625fa1c80_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十三条（节选）　建设单位应当按照规定及时向有关管理部门和单位办理移交手续，并移交档案资料。
并列义务
-/
def check_583625fa1c80_23 : Clause := .both "建设单位" "按照规定及时向有关管理部门和单位办理移交手续" "移交档案资料"
theorem rule_583625fa1c80_23 (f : Key → Fact) :
    evaluate check_583625fa1c80_23 f = .opposed ↔ Opposed check_583625fa1c80_23 f :=
  opposed_iff _ _
example : probes check_583625fa1c80_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第十三条（节选）　单位和个人养犬的，应当到当地公安部门领取养犬申请表。
条件义务
-/
def check_5109e43796b2_13 : Clause := .duty "单位和个人养犬的" "" "到当地公安部门领取养犬申请表"
theorem rule_5109e43796b2_13 (f : Key → Fact) :
    evaluate check_5109e43796b2_13 f = .opposed ↔ Opposed check_5109e43796b2_13 f :=
  opposed_iff _ _
example : probes check_5109e43796b2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第八条（节选）　出租汽车驾驶员见义勇为或者救死扶伤、主动承担抢险救灾任务的，人民政府、有关部门或者所在单位应当给予表彰、奖励。
条件义务
-/
def check_75b813b18933_8 : Clause := .duty "出租汽车驾驶员见义勇为或者救死扶伤、主动承担抢险救灾任务的" "人民政府、有关部门或者所在单位" "给予表彰、奖励"
theorem rule_75b813b18933_8 (f : Key → Fact) :
    evaluate check_75b813b18933_8 f = .opposed ↔ Opposed check_75b813b18933_8 f :=
  opposed_iff _ _
example : probes check_75b813b18933_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第三十六条（节选）　出租汽车经营者信用考核达到一定记分值的，运输管理机构应当责令其限期整改。
条件义务
-/
def check_75b813b18933_36 : Clause := .duty "出租汽车经营者信用考核达到一定记分值的" "运输管理机构" "责令其限期整改"
theorem rule_75b813b18933_36 (f : Key → Fact) :
    evaluate check_75b813b18933_36 f = .opposed ↔ Opposed check_75b813b18933_36 f :=
  opposed_iff _ _
example : probes check_75b813b18933_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第十七条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_277a9dd402aa_17 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_277a9dd402aa_17 (f : Key → Fact) :
    evaluate check_277a9dd402aa_17 f = .opposed ↔ Opposed check_277a9dd402aa_17 f :=
  opposed_iff _ _
example : probes check_277a9dd402aa_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_277a9dd402aa_19 : Clause := .duty "不列入常务委员会会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_277a9dd402aa_19 (f : Key → Fact) :
    evaluate check_277a9dd402aa_19 f = .opposed ↔ Opposed check_277a9dd402aa_19 f :=
  opposed_iff _ _
example : probes check_277a9dd402aa_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第四十一条（节选）　对有关专门委员会或者常务委员会工作机构重要的审议或者审查意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_277a9dd402aa_41 : Clause := .duty "对有关专门委员会或者常务委员会工作机构重要的审议或者审查意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_277a9dd402aa_41 (f : Key → Fact) :
    evaluate check_277a9dd402aa_41 f = .opposed ↔ Opposed check_277a9dd402aa_41 f :=
  opposed_iff _ _
example : probes check_277a9dd402aa_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第五十八条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_277a9dd402aa_58 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_277a9dd402aa_58 (f : Key → Fact) :
    evaluate check_277a9dd402aa_58 f = .opposed ↔ Opposed check_277a9dd402aa_58 f :=
  opposed_iff _ _
example : probes check_277a9dd402aa_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十条（节选）　有关部门认为需要编制专项规划和区域规划的，应当向同级发展改革部门提出立项建议。
条件义务
-/
def check_f20523b276f8_10 : Clause := .duty "有关部门认为需要编制专项规划和区域规划的" "" "向同级发展改革部门提出立项建议"
theorem rule_f20523b276f8_10 (f : Key → Fact) :
    evaluate check_f20523b276f8_10 f = .opposed ↔ Opposed check_f20523b276f8_10 f :=
  opposed_iff _ _
example : probes check_f20523b276f8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十一条（节选）　开展课题研究、重大项目论证的，应当随附课题研究、重大项目论证报告。
条件义务
-/
def check_f20523b276f8_11 : Clause := .duty "开展课题研究、重大项目论证的" "" "随附课题研究、重大项目论证报告"
theorem rule_f20523b276f8_11 (f : Key → Fact) :
    evaluate check_f20523b276f8_11 f = .opposed ↔ Opposed check_f20523b276f8_11 f :=
  opposed_iff _ _
example : probes check_f20523b276f8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十七条（节选）　未经衔接审查或者衔接审查未通过的，不得提请批准或者决定。
条件禁止
-/
def check_f20523b276f8_17 : Clause := .ban "未经衔接审查或者衔接审查未通过的" "" "提请批准或者决定"
theorem rule_f20523b276f8_17 (f : Key → Fact) :
    evaluate check_f20523b276f8_17 f = .opposed ↔ Opposed check_f20523b276f8_17 f :=
  opposed_iff _ _
example : probes check_f20523b276f8_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十六条（节选）　人大常委会发现司法机关制定的规范性文件与宪法、法律、法规以及人民代表大会及其常务委员会的决议、决定相抵触的，应当责成其及时纠正。
条件义务
-/
def check_1a3fe46da0c2_16 : Clause := .duty "人大常委会发现司法机关制定的规范性文件与宪法、法律、法规以及人民代表大会及其常务委员会的决议、决定相抵触的" "" "责成其及时纠正"
theorem rule_1a3fe46da0c2_16 (f : Key → Fact) :
    evaluate check_1a3fe46da0c2_16 f = .opposed ↔ Opposed check_1a3fe46da0c2_16 f :=
  opposed_iff _ _
example : probes check_1a3fe46da0c2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第三十五条（节选）　使用其他暂用名称的，应当加以注明。
条件义务
-/
def check_38bfce2b8504_35 : Clause := .duty "使用其他暂用名称的" "" "加以注明"
theorem rule_38bfce2b8504_35 (f : Key → Fact) :
    evaluate check_38bfce2b8504_35 f = .opposed ↔ Opposed check_38bfce2b8504_35 f :=
  opposed_iff _ _
example : probes check_38bfce2b8504_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四十二条（节选）　地名标志设置后需要移交管理的，应当在验收合格后办理交接手续。
条件义务
-/
def check_38bfce2b8504_42 : Clause := .duty "地名标志设置后需要移交管理的" "" "在验收合格后办理交接手续"
theorem rule_38bfce2b8504_42 (f : Key → Fact) :
    evaluate check_38bfce2b8504_42 f = .opposed ↔ Opposed check_38bfce2b8504_42 f :=
  opposed_iff _ _
example : probes check_38bfce2b8504_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五十条（节选）　因特殊情况需要更名的，应当按照规定程序办理。
条件义务
-/
def check_38bfce2b8504_50 : Clause := .duty "因特殊情况需要更名的" "" "按照规定程序办理"
theorem rule_38bfce2b8504_50 (f : Key → Fact) :
    evaluate check_38bfce2b8504_50 f = .opposed ↔ Opposed check_38bfce2b8504_50 f :=
  opposed_iff _ _
example : probes check_38bfce2b8504_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第十六条（节选）　从事城市照明设施建设的，建设单位应当向市、县级市城市照明管理机构报送城市照明专业设计方案。
条件义务
-/
def check_40e31bcb6950_16 : Clause := .duty "从事城市照明设施建设的" "建设单位" "向市、县级市城市照明管理机构报送城市照明专业设计方案"
theorem rule_40e31bcb6950_16 (f : Key → Fact) :
    evaluate check_40e31bcb6950_16 f = .opposed ↔ Opposed check_40e31bcb6950_16 f :=
  opposed_iff _ _
example : probes check_40e31bcb6950_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第十八条（节选）　城市照明设施不符合国家有关标准规范的，应当按照城市照明规范要求逐步改造。
条件义务
-/
def check_40e31bcb6950_18 : Clause := .duty "城市照明设施不符合国家有关标准规范的" "" "按照城市照明规范要求逐步改造"
theorem rule_40e31bcb6950_18 (f : Key → Fact) :
    evaluate check_40e31bcb6950_18 f = .opposed ↔ Opposed check_40e31bcb6950_18 f :=
  opposed_iff _ _
example : probes check_40e31bcb6950_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第十九条（节选）　城市照明工程未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_40e31bcb6950_19 : Clause := .ban "城市照明工程未经验收或者验收不合格的" "" "交付使用"
theorem rule_40e31bcb6950_19 (f : Key → Fact) :
    evaluate check_40e31bcb6950_19 f = .opposed ↔ Opposed check_40e31bcb6950_19 f :=
  opposed_iff _ _
example : probes check_40e31bcb6950_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第二十四条（节选）　城市照明设施破损、照明质量或者照明效果不能满足要求或者存在安全隐患的，相关维护和管理单位应当及时予以整改。
条件义务
-/
def check_40e31bcb6950_24 : Clause := .duty "城市照明设施破损、照明质量或者照明效果不能满足要求或者存在安全隐患的" "相关维护和管理单位" "及时予以整改"
theorem rule_40e31bcb6950_24 (f : Key → Fact) :
    evaluate check_40e31bcb6950_24 f = .opposed ↔ Opposed check_40e31bcb6950_24 f :=
  opposed_iff _ _
example : probes check_40e31bcb6950_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第十二条（节选）　新建室外停车场适宜建设林荫停车场的，应当按照相关规范进行建设。
条件义务
-/
def check_de93a6ce8d7a_12 : Clause := .duty "新建室外停车场适宜建设林荫停车场的" "" "按照相关规范进行建设"
theorem rule_de93a6ce8d7a_12 (f : Key → Fact) :
    evaluate check_de93a6ce8d7a_12 f = .opposed ↔ Opposed check_de93a6ce8d7a_12 f :=
  opposed_iff _ _
example : probes check_de93a6ce8d7a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第十八条（节选）　城市绿化行政主管部门应当按照规定对城市园林绿化工程项目实施质量监督管理，并建立信用管理机制。
并列义务
-/
def check_de93a6ce8d7a_18 : Clause := .both "城市绿化行政主管部门" "按照规定对城市园林绿化工程项目实施质量监督管理" "建立信用管理机制"
theorem rule_de93a6ce8d7a_18 (f : Key → Fact) :
    evaluate check_de93a6ce8d7a_18 f = .opposed ↔ Opposed check_de93a6ce8d7a_18 f :=
  opposed_iff _ _
example : probes check_de93a6ce8d7a_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第二十一条（节选）　确需移伐、截干的，必须经城市绿化行政主管部门审批同意。
条件义务
-/
def check_de93a6ce8d7a_21 : Clause := .duty "确需移伐、截干的" "" "经城市绿化行政主管部门审批同意"
theorem rule_de93a6ce8d7a_21 (f : Key → Fact) :
    evaluate check_de93a6ce8d7a_21 f = .opposed ↔ Opposed check_de93a6ce8d7a_21 f :=
  opposed_iff _ _
example : probes check_de93a6ce8d7a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第三十二条（节选）　市、县级市城市绿化行政主管部门应当利用信息化管理手段推进城市园林绿化监督管理，并纳入智慧城市运行管理体系。
并列义务
-/
def check_de93a6ce8d7a_32 : Clause := .both "市、县级市城市绿化行政主管部门" "利用信息化管理手段推进城市园林绿化监督管理" "纳入智慧城市运行管理体系"
theorem rule_de93a6ce8d7a_32 (f : Key → Fact) :
    evaluate check_de93a6ce8d7a_32 f = .opposed ↔ Opposed check_de93a6ce8d7a_32 f :=
  opposed_iff _ _
example : probes check_de93a6ce8d7a_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第十二条（节选）　城市道路建设工程未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_c208b48f7dc5_12 : Clause := .ban "城市道路建设工程未经验收或者验收不合格的" "" "交付使用"
theorem rule_c208b48f7dc5_12 (f : Key → Fact) :
    evaluate check_c208b48f7dc5_12 f = .opposed ↔ Opposed check_c208b48f7dc5_12 f :=
  opposed_iff _ _
example : probes check_c208b48f7dc5_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第十八条（节选）　各类建设工程施工可能损坏城市道路的，建设单位或者施工单位应当在开工前与市政行政主管部门签订保护和赔偿协议。
条件义务
-/
def check_c208b48f7dc5_18 : Clause := .duty "各类建设工程施工可能损坏城市道路的" "建设单位或者施工单位" "在开工前与市政行政主管部门签订保护和赔偿协议"
theorem rule_c208b48f7dc5_18 (f : Key → Fact) :
    evaluate check_c208b48f7dc5_18 f = .opposed ↔ Opposed check_c208b48f7dc5_18 f :=
  opposed_iff _ _
example : probes check_c208b48f7dc5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第二十条（节选）　市、县级市市政行政主管部门应当制定城市道路安全抢险应急预案，并负责应急预案的组织实施工作。
并列义务
-/
def check_c208b48f7dc5_20 : Clause := .both "市、县级市市政行政主管部门" "制定城市道路安全抢险应急预案" "负责应急预案的组织实施工作"
theorem rule_c208b48f7dc5_20 (f : Key → Fact) :
    evaluate check_c208b48f7dc5_20 f = .opposed ↔ Opposed check_c208b48f7dc5_20 f :=
  opposed_iff _ _
example : probes check_c208b48f7dc5_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第二十四条（节选）　经批准占用或者挖掘城市道路的，应当按照批准的位置、面积、期限占用或者挖掘。
条件义务
-/
def check_c208b48f7dc5_24 : Clause := .duty "经批准占用或者挖掘城市道路的" "" "按照批准的位置、面积、期限占用或者挖掘"
theorem rule_c208b48f7dc5_24 (f : Key → Fact) :
    evaluate check_c208b48f7dc5_24 f = .opposed ↔ Opposed check_c208b48f7dc5_24 f :=
  opposed_iff _ _
example : probes check_c208b48f7dc5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第三十二条（节选）　需要挖掘城市道路埋设地下管线的，应当于每年三月底前向市政行政主管部门报送当年管线埋设施工计划。
条件义务
-/
def check_c208b48f7dc5_32 : Clause := .duty "需要挖掘城市道路埋设地下管线的" "" "于每年三月底前向市政行政主管部门报送当年管线埋设施工计划"
theorem rule_c208b48f7dc5_32 (f : Key → Fact) :
    evaluate check_c208b48f7dc5_32 f = .opposed ↔ Opposed check_c208b48f7dc5_32 f :=
  opposed_iff _ _
example : probes check_c208b48f7dc5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第四条（节选）　凡从事外送快餐生产经营活动的，必须取得集体用餐配送食品经营许可。
条件义务
-/
def check_4d530027a2df_4 : Clause := .duty "凡从事外送快餐生产经营活动的" "" "取得集体用餐配送食品经营许可"
theorem rule_4d530027a2df_4 (f : Key → Fact) :
    evaluate check_4d530027a2df_4 f = .opposed ↔ Opposed check_4d530027a2df_4 f :=
  opposed_iff _ _
example : probes check_4d530027a2df_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十七条（节选）　滨水公共空间设施存在污损、毁坏、安全隐患以及无法正常使用等情形的，设施管理养护单位应当及时修补更换。
条件义务
-/
def check_411d801f030f_27 : Clause := .duty "滨水公共空间设施存在污损、毁坏、安全隐患以及无法正常使用等情形的" "设施管理养护单位" "及时修补更换"
theorem rule_411d801f030f_27 (f : Key → Fact) :
    evaluate check_411d801f030f_27 f = .opposed ↔ Opposed check_411d801f030f_27 f :=
  opposed_iff _ _
example : probes check_411d801f030f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第三十条（节选）　在滨水公共空间内开展活动的，应当自觉遵守公共秩序和安全规定。
条件义务
-/
def check_411d801f030f_30 : Clause := .duty "在滨水公共空间内开展活动的" "" "自觉遵守公共秩序和安全规定"
theorem rule_411d801f030f_30 (f : Key → Fact) :
    evaluate check_411d801f030f_30 f = .opposed ↔ Opposed check_411d801f030f_30 f :=
  opposed_iff _ _
example : probes check_411d801f030f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第三十五条（节选）　两河沿岸区人民政府、园区管理机构应当建立健全投诉、举报机制，并会同相关部门通过在滨水公共空间内设置标识等方式向社会公布投诉、举报方式。
并列义务
-/
def check_411d801f030f_35 : Clause := .both "两河沿岸区人民政府、园区管理机构" "建立健全投诉、举报机制" "会同相关部门通过在滨水公共空间内设置标识等方式向社会公布投诉、举报方式"
theorem rule_411d801f030f_35 (f : Key → Fact) :
    evaluate check_411d801f030f_35 f = .opposed ↔ Opposed check_411d801f030f_35 f :=
  opposed_iff _ _
example : probes check_411d801f030f_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第十四条（节选）　公安机关收到见义勇为人员举荐或者发现见义勇为情形的，应当告知见义勇为行为人或者其近亲属享有申报确认的权利。
条件义务
-/
def check_58f8394d5e5b_14 : Clause := .duty "公安机关收到见义勇为人员举荐或者发现见义勇为情形的" "" "告知见义勇为行为人或者其近亲属享有申报确认的权利"
theorem rule_58f8394d5e5b_14 (f : Key → Fact) :
    evaluate check_58f8394d5e5b_14 f = .opposed ↔ Opposed check_58f8394d5e5b_14 f :=
  opposed_iff _ _
example : probes check_58f8394d5e5b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第二十八条（节选）　见义勇为人员获得见义勇为称号的，应当自觉维护见义勇为称号的声誉。
条件义务
-/
def check_58f8394d5e5b_28 : Clause := .duty "见义勇为人员获得见义勇为称号的" "" "自觉维护见义勇为称号的声誉"
theorem rule_58f8394d5e5b_28 (f : Key → Fact) :
    evaluate check_58f8394d5e5b_28 f = .opposed ↔ Opposed check_58f8394d5e5b_28 f :=
  opposed_iff _ _
example : probes check_58f8394d5e5b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十九条（节选）　见义勇为人员自主创业的，有关行政审批部门应当依法优先办理证照、减免有关费用。
条件义务
-/
def check_58f8394d5e5b_39 : Clause := .duty "见义勇为人员自主创业的" "有关行政审批部门" "依法优先办理证照、减免有关费用"
theorem rule_58f8394d5e5b_39 (f : Key → Fact) :
    evaluate check_58f8394d5e5b_39 f = .opposed ↔ Opposed check_58f8394d5e5b_39 f :=
  opposed_iff _ _
example : probes check_58f8394d5e5b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十条（节选）　采矿权人停办、关闭矿山的，应当依法做好矿山安全、水土保持、土地复垦、植被恢复等工作。
条件义务
-/
def check_922c826c40d6_10 : Clause := .duty "采矿权人停办、关闭矿山的" "" "依法做好矿山安全、水土保持、土地复垦、植被恢复等工作"
theorem rule_922c826c40d6_10 (f : Key → Fact) :
    evaluate check_922c826c40d6_10 f = .opposed ↔ Opposed check_922c826c40d6_10 f :=
  opposed_iff _ _
example : probes check_922c826c40d6_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第二十五条（节选）　经批准占用城市道路、公共广场及其附属设施利用充气装置、升空器具、移动灯箱（柱）、撑牌、旗幡、布幔等设置临时性户外广告设施的，应当符合国家和省有关规定。
条件义务
-/
def check_c19bf90261c5_25 : Clause := .duty "经批准占用城市道路、公共广场及其附属设施利用充气装置、升空器具、移动灯箱（柱）、撑牌、旗幡、布幔等设置临时性户外广告设施的" "" "符合国家和省有关规定"
theorem rule_c19bf90261c5_25 (f : Key → Fact) :
    evaluate check_c19bf90261c5_25 f = .opposed ↔ Opposed check_c19bf90261c5_25 f :=
  opposed_iff _ _
example : probes check_c19bf90261c5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第十七条（节选）　建设工程产生建筑垃圾需要处置的，建设单位或者施工单位应当按照国家有关规定向工程所在地城市管理部门申请建筑垃圾处置（产生）核准。
条件义务
-/
def check_48608b8dc31b_17 : Clause := .duty "建设工程产生建筑垃圾需要处置的" "建设单位或者施工单位" "按照国家有关规定向工程所在地城市管理部门申请建筑垃圾处置（产生）核准"
theorem rule_48608b8dc31b_17 (f : Key → Fact) :
    evaluate check_48608b8dc31b_17 f = .opposed ↔ Opposed check_48608b8dc31b_17 f :=
  opposed_iff _ _
example : probes check_48608b8dc31b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第十八条（节选）　因客观条件限制无法设置装修垃圾收集点的，装修垃圾投放管理责任人应当告知装修施工所在地镇人民政府、街道办事处。
条件义务
-/
def check_48608b8dc31b_18 : Clause := .duty "因客观条件限制无法设置装修垃圾收集点的" "装修垃圾投放管理责任人" "告知装修施工所在地镇人民政府、街道办事处"
theorem rule_48608b8dc31b_18 (f : Key → Fact) :
    evaluate check_48608b8dc31b_18 f = .opposed ↔ Opposed check_48608b8dc31b_18 f :=
  opposed_iff _ _
example : probes check_48608b8dc31b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第二十五条（节选）　不具备现场脱水干化处理条件的，工程施工单位应当通过经核准的运输车辆将工程泥浆密闭运送至依法设置的建筑垃圾处置场所进行处置。
条件义务
-/
def check_48608b8dc31b_25 : Clause := .duty "不具备现场脱水干化处理条件的" "工程施工单位" "通过经核准的运输车辆将工程泥浆密闭运送至依法设置的建筑垃圾处置场所进行处置"
theorem rule_48608b8dc31b_25 (f : Key → Fact) :
    evaluate check_48608b8dc31b_25 f = .opposed ↔ Opposed check_48608b8dc31b_25 f :=
  opposed_iff _ _
example : probes check_48608b8dc31b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第十一条（节选）　前两款涉及的相关事项需要依法获得行政许可的，应当办理有关许可手续。
条件义务
-/
def check_ba9e1a2068c9_11 : Clause := .duty "前两款涉及的相关事项需要依法获得行政许可的" "" "办理有关许可手续"
theorem rule_ba9e1a2068c9_11 (f : Key → Fact) :
    evaluate check_ba9e1a2068c9_11 f = .opposed ↔ Opposed check_ba9e1a2068c9_11 f :=
  opposed_iff _ _
example : probes check_ba9e1a2068c9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第四十五条（节选）　建设工程安全生产监督机构应当建立和完善建设工程安全生产监督管理制度，并配备相应的安全监管人员。
并列义务
-/
def check_ba9e1a2068c9_45 : Clause := .both "建设工程安全生产监督机构" "建立和完善建设工程安全生产监督管理制度" "配备相应的安全监管人员"
theorem rule_ba9e1a2068c9_45 (f : Key → Fact) :
    evaluate check_ba9e1a2068c9_45 f = .opposed ↔ Opposed check_ba9e1a2068c9_45 f :=
  opposed_iff _ _
example : probes check_ba9e1a2068c9_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第十五条（节选）　设计文件采用新技术、新工艺、新材料、新设备的，应当明确质量和安全保障措施。
条件义务
-/
def check_baea46f1855e_15 : Clause := .duty "设计文件采用新技术、新工艺、新材料、新设备的" "" "明确质量和安全保障措施"
theorem rule_baea46f1855e_15 (f : Key → Fact) :
    evaluate check_baea46f1855e_15 f = .opposed ↔ Opposed check_baea46f1855e_15 f :=
  opposed_iff _ _
example : probes check_baea46f1855e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第十七条（节选）　勘察、设计、施工总承包单位应当对分包单位进行质量管理，并对分包工程的质量与分包单位承担连带责任。
并列义务
-/
def check_baea46f1855e_17 : Clause := .both "勘察、设计、施工总承包单位" "对分包单位进行质量管理" "对分包工程的质量与分包单位承担连带责任"
theorem rule_baea46f1855e_17 (f : Key → Fact) :
    evaluate check_baea46f1855e_17 f = .opposed ↔ Opposed check_baea46f1855e_17 f :=
  opposed_iff _ _
example : probes check_baea46f1855e_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二十八条（节选）　建设工程由多个单位合作设计的，各设计单位应当以书面形式明确各自工作内容和责任划分。
条件义务
-/
def check_baea46f1855e_28 : Clause := .duty "建设工程由多个单位合作设计的" "各设计单位" "以书面形式明确各自工作内容和责任划分"
theorem rule_baea46f1855e_28 (f : Key → Fact) :
    evaluate check_baea46f1855e_28 f = .opposed ↔ Opposed check_baea46f1855e_28 f :=
  opposed_iff _ _
example : probes check_baea46f1855e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三十一条（节选）　没有设计方案的，不得施工。
条件禁止
-/
def check_baea46f1855e_31 : Clause := .ban "没有设计方案的" "" "施工"
theorem rule_baea46f1855e_31 (f : Key → Fact) :
    evaluate check_baea46f1855e_31 f = .opposed ↔ Opposed check_baea46f1855e_31 f :=
  opposed_iff _ _
example : probes check_baea46f1855e_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第十条（节选）　建筑幕墙或者外墙外保温系统在保修期限内的，建设单位应当依法承担安全责任。
条件义务
-/
def check_f073d67d341c_10 : Clause := .duty "建筑幕墙或者外墙外保温系统在保修期限内的" "建设单位" "依法承担安全责任"
theorem rule_f073d67d341c_10 (f : Key → Fact) :
    evaluate check_f073d67d341c_10 f = .opposed ↔ Opposed check_f073d67d341c_10 f :=
  opposed_iff _ _
example : probes check_f073d67d341c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第十六条（节选）　公共排水设施验收合格的，建设单位应当与排水管理机构办理移交手续。
条件义务
-/
def check_949201351e5f_16 : Clause := .duty "公共排水设施验收合格的" "建设单位" "与排水管理机构办理移交手续"
theorem rule_949201351e5f_16 (f : Key → Fact) :
    evaluate check_949201351e5f_16 f = .opposed ↔ Opposed check_949201351e5f_16 f :=
  opposed_iff _ _
example : probes check_949201351e5f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第十九条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下简称排水户）向公共排水设施排放污水的，应当向排水行政主管部门申请领取污水排入排水管网许可证（以下简称排水许可证）。
条件义务
-/
def check_949201351e5f_19 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下简称排水户）向公共排水设施排放污水的" "" "向排水行政主管部门申请领取污水排入排水管网许可证（以下简称排水许可证）"
theorem rule_949201351e5f_19 (f : Key → Fact) :
    evaluate check_949201351e5f_19 f = .opposed ↔ Opposed check_949201351e5f_19 f :=
  opposed_iff _ _
example : probes check_949201351e5f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第二十八条（节选）　污水水质不符合排入公共排水设施标准的，必须进行预处理并达到排放标准。
条件义务
-/
def check_949201351e5f_28 : Clause := .duty "污水水质不符合排入公共排水设施标准的" "" "进行预处理并达到排放标准"
theorem rule_949201351e5f_28 (f : Key → Fact) :
    evaluate check_949201351e5f_28 f = .opposed ↔ Opposed check_949201351e5f_28 f :=
  opposed_iff _ _
example : probes check_949201351e5f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第三十六条（节选）　因建设工程需要拆除公共排水设施的，应当经排水管理机构同意后方可实施。
条件义务
-/
def check_949201351e5f_36 : Clause := .duty "因建设工程需要拆除公共排水设施的" "" "经排水管理机构同意后方可实施"
theorem rule_949201351e5f_36 (f : Key → Fact) :
    evaluate check_949201351e5f_36 f = .opposed ↔ Opposed check_949201351e5f_36 f :=
  opposed_iff _ _
example : probes check_949201351e5f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第十六条（节选）　督学本人或者被督导单位发现存在可能影响客观公正实施教育督导情形的，应当向教育督导主管部门提出回避申请。
条件义务
-/
def check_a851c0dc8868_16 : Clause := .duty "督学本人或者被督导单位发现存在可能影响客观公正实施教育督导情形的" "" "向教育督导主管部门提出回避申请"
theorem rule_a851c0dc8868_16 (f : Key → Fact) :
    evaluate check_a851c0dc8868_16 f = .opposed ↔ Opposed check_a851c0dc8868_16 f :=
  opposed_iff _ _
example : probes check_a851c0dc8868_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十九条（节选）　确因公共利益或者其他法定事由需要迁移、拆除的，应当依法给予补偿。
条件义务
-/
def check_0274cc242b2c_19 : Clause := .duty "确因公共利益或者其他法定事由需要迁移、拆除的" "" "依法给予补偿"
theorem rule_0274cc242b2c_19 (f : Key → Fact) :
    evaluate check_0274cc242b2c_19 f = .opposed ↔ Opposed check_0274cc242b2c_19 f :=
  opposed_iff _ _
example : probes check_0274cc242b2c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第六条（节选）　村民委员会、居民委员会应当加强文明行为宣传和引导，并协助做好文明行为促进工作。
并列义务
-/
def check_f8e4ccbfedfb_6 : Clause := .both "村民委员会、居民委员会" "加强文明行为宣传和引导" "协助做好文明行为促进工作"
theorem rule_f8e4ccbfedfb_6 (f : Key → Fact) :
    evaluate check_f8e4ccbfedfb_6 f = .opposed ↔ Opposed check_f8e4ccbfedfb_6 f :=
  opposed_iff _ _
example : probes check_f8e4ccbfedfb_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十条（节选）　市、县级市、区精神文明建设工作机构和有关部门应当组织开展道德模范、身边好人、最美人物、优秀志愿者、美德少年等道德先进人物推选活动，并给予表扬奖励。
并列义务
-/
def check_f8e4ccbfedfb_10 : Clause := .both "市、县级市、区精神文明建设工作机构和有关部门" "组织开展道德模范、身边好人、最美人物、优秀志愿者、美德少年等道德先进人物推选活动" "给予表扬奖励"
theorem rule_f8e4ccbfedfb_10 (f : Key → Fact) :
    evaluate check_f8e4ccbfedfb_10 f = .opposed ↔ Opposed check_f8e4ccbfedfb_10 f :=
  opposed_iff _ _
example : probes check_f8e4ccbfedfb_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十一条（节选）　旅游发展规划和专项规划需要修改的，应当依法报请原批准机关批准。
条件义务
-/
def check_f83dc4fde213_11 : Clause := .duty "旅游发展规划和专项规划需要修改的" "" "依法报请原批准机关批准"
theorem rule_f83dc4fde213_11 (f : Key → Fact) :
    evaluate check_f83dc4fde213_11 f = .opposed ↔ Opposed check_f83dc4fde213_11 f :=
  opposed_iff _ _
example : probes check_f83dc4fde213_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第十三条（节选）　以赠送形式向消费者提供旅游服务的，应当向依法设立的旅行社采购。
条件义务
-/
def check_59f5b49100cd_13 : Clause := .duty "以赠送形式向消费者提供旅游服务的" "" "向依法设立的旅行社采购"
theorem rule_59f5b49100cd_13 (f : Key → Fact) :
    evaluate check_59f5b49100cd_13 f = .opposed ↔ Opposed check_59f5b49100cd_13 f :=
  opposed_iff _ _
example : probes check_59f5b49100cd_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第二十八条（节选）　旅游经营者应当依法履行报告义务，并配合人民政府和相关部门做好有关工作。
并列义务
-/
def check_59f5b49100cd_28 : Clause := .both "旅游经营者" "依法履行报告义务" "配合人民政府和相关部门做好有关工作"
theorem rule_59f5b49100cd_28 (f : Key → Fact) :
    evaluate check_59f5b49100cd_28 f = .opposed ↔ Opposed check_59f5b49100cd_28 f :=
  opposed_iff _ _
example : probes check_59f5b49100cd_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第二十七条（节选）　行政机关应当及时向综合档案馆提供主动公开的政府信息，并通过互联网提供现行文件等公开信息的在线利用。
并列义务
-/
def check_494774c1e335_27 : Clause := .both "行政机关" "及时向综合档案馆提供主动公开的政府信息" "通过互联网提供现行文件等公开信息的在线利用"
theorem rule_494774c1e335_27 (f : Key → Fact) :
    evaluate check_494774c1e335_27 f = .opposed ↔ Opposed check_494774c1e335_27 f :=
  opposed_iff _ _
example : probes check_494774c1e335_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第十九条（节选）　情况属实的，检察机关应当作出回避决定。
条件义务
-/
def check_814abf84965b_19 : Clause := .duty "情况属实的" "检察机关" "作出回避决定"
theorem rule_814abf84965b_19 (f : Key → Fact) :
    evaluate check_814abf84965b_19 f = .opposed ↔ Opposed check_814abf84965b_19 f :=
  opposed_iff _ _
example : probes check_814abf84965b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第三十八条（节选）　社会力量举办康复机构的，市、县级市、区人民政府和有关部门应当在准入、执业、基本医疗保险、专业技术人员职称评定、财税政策等方面予以扶持。
条件义务
-/
def check_cd04728146cd_38 : Clause := .duty "社会力量举办康复机构的" "市、县级市、区人民政府和有关部门" "在准入、执业、基本医疗保险、专业技术人员职称评定、财税政策等方面予以扶持"
theorem rule_cd04728146cd_38 (f : Key → Fact) :
    evaluate check_cd04728146cd_38 f = .opposed ↔ Opposed check_cd04728146cd_38 f :=
  opposed_iff _ _
example : probes check_cd04728146cd_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十四条（节选）　市、县级市、区人民政府应当统筹规划建设船舶污染物、废弃物的接收、转运以及处理处置设施，并与污水集中处理设施、城镇生活垃圾处理设施等有效衔接。
并列义务
-/
def check_163d6b0a7b41_34 : Clause := .both "市、县级市、区人民政府" "统筹规划建设船舶污染物、废弃物的接收、转运以及处理处置设施" "与污水集中处理设施、城镇生活垃圾处理设施等有效衔接"
theorem rule_163d6b0a7b41_34 (f : Key → Fact) :
    evaluate check_163d6b0a7b41_34 f = .opposed ↔ Opposed check_163d6b0a7b41_34 f :=
  opposed_iff _ _
example : probes check_163d6b0a7b41_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十二条（节选）　行政区域交界断面水质未达到控制目标的，责任地区人民政府应当向受损害地区人民政府作出补偿。
条件义务
-/
def check_163d6b0a7b41_52 : Clause := .duty "行政区域交界断面水质未达到控制目标的" "责任地区人民政府" "向受损害地区人民政府作出补偿"
theorem rule_163d6b0a7b41_52 (f : Key → Fact) :
    evaluate check_163d6b0a7b41_52 f = .opposed ↔ Opposed check_163d6b0a7b41_52 f :=
  opposed_iff _ _
example : probes check_163d6b0a7b41_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十五条（节选）　县级市、区人民政府应当在行政区域交界处、主要河流入江（湖）口、重点保护河段、饮用水水源地等重点断面设立自动监测装置，并与市级生态环境监测监控系统联网。
并列义务
-/
def check_163d6b0a7b41_55 : Clause := .both "县级市、区人民政府" "在行政区域交界处、主要河流入江（湖）口、重点保护河段、饮用水水源地等重点断面设立自动监测装置" "与市级生态环境监测监控系统联网"
theorem rule_163d6b0a7b41_55 (f : Key → Fact) :
    evaluate check_163d6b0a7b41_55 f = .opposed ↔ Opposed check_163d6b0a7b41_55 f :=
  opposed_iff _ _
example : probes check_163d6b0a7b41_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第十一条（节选）　新建、改建、扩建建设项目需要申请取水许可的，建设单位应当依法进行水资源论证。
条件义务
-/
def check_27c77244cd8b_11 : Clause := .duty "新建、改建、扩建建设项目需要申请取水许可的" "建设单位" "依法进行水资源论证"
theorem rule_27c77244cd8b_11 (f : Key → Fact) :
    evaluate check_27c77244cd8b_11 f = .opposed ↔ Opposed check_27c77244cd8b_11 f :=
  opposed_iff _ _
example : probes check_27c77244cd8b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第十四条（节选）　节水设施没有建成或者没有达到国家规定标准的，不得投入使用。
条件禁止
-/
def check_27c77244cd8b_14 : Clause := .ban "节水设施没有建成或者没有达到国家规定标准的" "" "投入使用"
theorem rule_27c77244cd8b_14 (f : Key → Fact) :
    evaluate check_27c77244cd8b_14 f = .opposed ↔ Opposed check_27c77244cd8b_14 f :=
  opposed_iff _ _
example : probes check_27c77244cd8b_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第十五条（节选）　已建项目未配套建设节水设施的，应当在水行政主管部门或者有关部门规定的期限内进行节水设施的配套建设。
条件义务
-/
def check_27c77244cd8b_15 : Clause := .duty "已建项目未配套建设节水设施的" "" "在水行政主管部门或者有关部门规定的期限内进行节水设施的配套建设"
theorem rule_27c77244cd8b_15 (f : Key → Fact) :
    evaluate check_27c77244cd8b_15 f = .opposed ↔ Opposed check_27c77244cd8b_15 f :=
  opposed_iff _ _
example : probes check_27c77244cd8b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第二十七条（节选）　园区内企业有条件的，应当使用符合用水水质要求的再生水。
条件义务
-/
def check_27c77244cd8b_27 : Clause := .duty "园区内企业有条件的" "" "使用符合用水水质要求的再生水"
theorem rule_27c77244cd8b_27 (f : Key → Fact) :
    evaluate check_27c77244cd8b_27 f = .opposed ↔ Opposed check_27c77244cd8b_27 f :=
  opposed_iff _ _
example : probes check_27c77244cd8b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二十五条（节选）　市、县级市、区人民政府应当建立公众参与信息平台，并聘请有关专业组织、社会公众对河长的履职情况进行监督和评价。
并列义务
-/
def check_5aba2b9d4b26_25 : Clause := .both "市、县级市、区人民政府" "建立公众参与信息平台" "聘请有关专业组织、社会公众对河长的履职情况进行监督和评价"
theorem rule_5aba2b9d4b26_25 (f : Key → Fact) :
    evaluate check_5aba2b9d4b26_25 f = .opposed ↔ Opposed check_5aba2b9d4b26_25 f :=
  opposed_iff _ _
example : probes check_5aba2b9d4b26_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三十二条（节选）　确因城市建设需要填堵原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤的，应当经市、县级市、区人民政府批准。
条件义务
-/
def check_5aba2b9d4b26_32 : Clause := .duty "确因城市建设需要填堵原有河道沟叉、贮水湖塘洼淀和废除原有防洪围堤的" "" "经市、县级市、区人民政府批准"
theorem rule_5aba2b9d4b26_32 (f : Key → Fact) :
    evaluate check_5aba2b9d4b26_32 f = .opposed ↔ Opposed check_5aba2b9d4b26_32 f :=
  opposed_iff _ _
example : probes check_5aba2b9d4b26_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三十三条（节选）　严重影响防洪排涝安全的，水行政主管部门应当报请本级人民政府责令产权人或者管理人限期改建或者拆除。
条件义务
-/
def check_5aba2b9d4b26_33 : Clause := .duty "严重影响防洪排涝安全的" "水行政主管部门" "报请本级人民政府责令产权人或者管理人限期改建或者拆除"
theorem rule_5aba2b9d4b26_33 (f : Key → Fact) :
    evaluate check_5aba2b9d4b26_33 f = .opposed ↔ Opposed check_5aba2b9d4b26_33 f :=
  opposed_iff _ _
example : probes check_5aba2b9d4b26_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第三十九条（节选）　对河道堤防等水工程设施造成损害或者造成河道淤积的，建设单位或者个人应当负责修复、清淤或者承担相应费用。
条件义务
-/
def check_5aba2b9d4b26_39 : Clause := .duty "对河道堤防等水工程设施造成损害或者造成河道淤积的" "建设单位或者个人" "负责修复、清淤或者承担相应费用"
theorem rule_5aba2b9d4b26_39 (f : Key → Fact) :
    evaluate check_5aba2b9d4b26_39 f = .opposed ↔ Opposed check_5aba2b9d4b26_39 f :=
  opposed_iff _ _
example : probes check_5aba2b9d4b26_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第十三条（节选）　使用财政资金建立专业地理信息系统的，应当利用市、县级市统一的基础地理信息系统服务平台。
条件义务
-/
def check_e4502911af3b_13 : Clause := .duty "使用财政资金建立专业地理信息系统的" "" "利用市、县级市统一的基础地理信息系统服务平台"
theorem rule_e4502911af3b_13 (f : Key → Fact) :
    evaluate check_e4502911af3b_13 f = .opposed ↔ Opposed check_e4502911af3b_13 f :=
  opposed_iff _ _
example : probes check_e4502911af3b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第三十七条（节选）　因建设工程需要拆迁永久性测量标志或者使永久性测量标志失去效能的，建设单位应当依法办理迁建手续。
条件义务
-/
def check_e4502911af3b_37 : Clause := .duty "因建设工程需要拆迁永久性测量标志或者使永久性测量标志失去效能的" "建设单位" "依法办理迁建手续"
theorem rule_e4502911af3b_37 (f : Key → Fact) :
    evaluate check_e4502911af3b_37 f = .opposed ↔ Opposed check_e4502911af3b_37 f :=
  opposed_iff _ _
example : probes check_e4502911af3b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十八条（节选）　市住房城乡建设、市政园林、水利、交通运输等部门应当制定行业领域的海绵城市设施运行维护服务标准，并开展监督考核。
并列义务
-/
def check_7af869af640b_28 : Clause := .both "市住房城乡建设、市政园林、水利、交通运输等部门" "制定行业领域的海绵城市设施运行维护服务标准" "开展监督考核"
theorem rule_7af869af640b_28 (f : Key → Fact) :
    evaluate check_7af869af640b_28 f = .opposed ↔ Opposed check_7af869af640b_28 f :=
  opposed_iff _ _
example : probes check_7af869af640b_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第二十三条（节选）　已经交付使用但未在消防车通道、消防车登高操作场地设置标识的，物业服务人应当按照工程建设消防技术标准进行设置。
条件义务
-/
def check_93335003cc38_23 : Clause := .duty "已经交付使用但未在消防车通道、消防车登高操作场地设置标识的" "物业服务人" "按照工程建设消防技术标准进行设置"
theorem rule_93335003cc38_23 (f : Key → Fact) :
    evaluate check_93335003cc38_23 f = .opposed ↔ Opposed check_93335003cc38_23 f :=
  opposed_iff _ _
example : probes check_93335003cc38_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十一条（节选）　劝阻、制止无效的，应当及时向镇人民政府、街道办事处或者消防救援机构报告。
条件义务
-/
def check_93335003cc38_31 : Clause := .duty "劝阻、制止无效的" "" "及时向镇人民政府、街道办事处或者消防救援机构报告"
theorem rule_93335003cc38_31 (f : Key → Fact) :
    evaluate check_93335003cc38_31 f = .opposed ↔ Opposed check_93335003cc38_31 f :=
  opposed_iff _ _
example : probes check_93335003cc38_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四十条（节选）　各级人民政府应当按照国家和省、市有关规定在镇、街道、园区建立政府专职消防救援队，并符合城市消防站建设标准。
并列义务
-/
def check_93335003cc38_40 : Clause := .both "各级人民政府" "按照国家和省、市有关规定在镇、街道、园区建立政府专职消防救援队" "符合城市消防站建设标准"
theorem rule_93335003cc38_40 (f : Key → Fact) :
    evaluate check_93335003cc38_40 f = .opposed ↔ Opposed check_93335003cc38_40 f :=
  opposed_iff _ _
example : probes check_93335003cc38_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第五十条（节选）　火灾现场需要临时加压供水的，供水单位应当予以配合。
条件义务
-/
def check_93335003cc38_50 : Clause := .duty "火灾现场需要临时加压供水的" "供水单位" "予以配合"
theorem rule_93335003cc38_50 (f : Key → Fact) :
    evaluate check_93335003cc38_50 f = .opposed ↔ Opposed check_93335003cc38_50 f :=
  opposed_iff _ _
example : probes check_93335003cc38_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十二条（节选）　有关部门编制规划涉及湿地的，应当征求湿地行政主管部门的意见。
条件义务
-/
def check_11af47361a40_12 : Clause := .duty "有关部门编制规划涉及湿地的" "" "征求湿地行政主管部门的意见"
theorem rule_11af47361a40_12 (f : Key → Fact) :
    evaluate check_11af47361a40_12 f = .opposed ↔ Opposed check_11af47361a40_12 f :=
  opposed_iff _ _
example : probes check_11af47361a40_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第三十六条（节选）　农业生产和经营活动利用湿地的，应当科学合理。
条件义务
-/
def check_11af47361a40_36 : Clause := .duty "农业生产和经营活动利用湿地的" "" "科学合理"
theorem rule_11af47361a40_36 (f : Key → Fact) :
    evaluate check_11af47361a40_36 f = .opposed ↔ Opposed check_11af47361a40_36 f :=
  opposed_iff _ _
example : probes check_11af47361a40_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第四十八条（节选）　湿地行政主管等部门应当设立举报电话，并向社会公布。
并列义务
-/
def check_11af47361a40_48 : Clause := .both "湿地行政主管等部门" "设立举报电话" "向社会公布"
theorem rule_11af47361a40_48 (f : Key → Fact) :
    evaluate check_11af47361a40_48 f = .opposed ↔ Opposed check_11af47361a40_48 f :=
  opposed_iff _ _
example : probes check_11af47361a40_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第二十八条（节选）　燃气经营企业调整供应量、暂停供气或者停业歇业的，应当遵守国家和省有关规定。
条件义务
-/
def check_4034f05c8b82_28 : Clause := .duty "燃气经营企业调整供应量、暂停供气或者停业歇业的" "" "遵守国家和省有关规定"
theorem rule_4034f05c8b82_28 (f : Key → Fact) :
    evaluate check_4034f05c8b82_28 f = .opposed ↔ Opposed check_4034f05c8b82_28 f :=
  opposed_iff _ _
example : probes check_4034f05c8b82_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第三十六条（节选）　市场监管部门应当加强对燃气燃烧器具和燃气用具连接管、气瓶调压器、燃气泄漏安全保护装置等产品质量的监管，并公布不合格产品名单。
并列义务
-/
def check_4034f05c8b82_36 : Clause := .both "市场监管部门" "加强对燃气燃烧器具和燃气用具连接管、气瓶调压器、燃气泄漏安全保护装置等产品质量的监管" "公布不合格产品名单"
theorem rule_4034f05c8b82_36 (f : Key → Fact) :
    evaluate check_4034f05c8b82_36 f = .opposed ↔ Opposed check_4034f05c8b82_36 f :=
  opposed_iff _ _
example : probes check_4034f05c8b82_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第五十一条（节选）　市、县级市发展改革、燃气主管、市场监管等部门应当制定燃气工程安装管理的相关规定，并加强燃气工程质量和工程安装市场秩序的监督管理。
并列义务
-/
def check_4034f05c8b82_51 : Clause := .both "市、县级市发展改革、燃气主管、市场监管等部门" "制定燃气工程安装管理的相关规定" "加强燃气工程质量和工程安装市场秩序的监督管理"
theorem rule_4034f05c8b82_51 (f : Key → Fact) :
    evaluate check_4034f05c8b82_51 f = .opposed ↔ Opposed check_4034f05c8b82_51 f :=
  opposed_iff _ _
example : probes check_4034f05c8b82_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第五十六条（节选）　村（居）民委员会发现其所在区域内生产经营单位有燃气安全隐患或者危害燃气设施行为的，应当及时向镇人民政府（街道办事处）或者燃气主管部门报告。
条件义务
-/
def check_4034f05c8b82_56 : Clause := .duty "村（居）民委员会发现其所在区域内生产经营单位有燃气安全隐患或者危害燃气设施行为的" "" "及时向镇人民政府（街道办事处）或者燃气主管部门报告"
theorem rule_4034f05c8b82_56 (f : Key → Fact) :
    evaluate check_4034f05c8b82_56 f = .opposed ↔ Opposed check_4034f05c8b82_56 f :=
  opposed_iff _ _
example : probes check_4034f05c8b82_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三十一条（节选）　物业服务企业应当依法办理承接查验备案手续，并将承接查验情况在物业管理区域内显著位置公告。
并列义务
-/
def check_0ff0fc08b1af_31 : Clause := .both "物业服务企业" "依法办理承接查验备案手续" "将承接查验情况在物业管理区域内显著位置公告"
theorem rule_0ff0fc08b1af_31 (f : Key → Fact) :
    evaluate check_0ff0fc08b1af_31 f = .opposed ↔ Opposed check_0ff0fc08b1af_31 f :=
  opposed_iff _ _
example : probes check_0ff0fc08b1af_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三十二条（节选）　物业服务企业在非注册地承接物业服务项目的，应当持企业法人营业执照、诚信证明等材料向物业所在地的市、县级市物业管理行政主管部门备案。
条件义务
-/
def check_0ff0fc08b1af_32 : Clause := .duty "物业服务企业在非注册地承接物业服务项目的" "" "持企业法人营业执照、诚信证明等材料向物业所在地的市、县级市物业管理行政主管部门备案"
theorem rule_0ff0fc08b1af_32 (f : Key → Fact) :
    evaluate check_0ff0fc08b1af_32 f = .opposed ↔ Opposed check_0ff0fc08b1af_32 f :=
  opposed_iff _ _
example : probes check_0ff0fc08b1af_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三十九条（节选）　因维护保养不当等原因导致消防、电梯等共用设施设备无法正常使用的，原物业服务人应当履行修复责任或者承担相应费用。
条件义务
-/
def check_0ff0fc08b1af_39 : Clause := .duty "因维护保养不当等原因导致消防、电梯等共用设施设备无法正常使用的" "原物业服务人" "履行修复责任或者承担相应费用"
theorem rule_0ff0fc08b1af_39 (f : Key → Fact) :
    evaluate check_0ff0fc08b1af_39 f = .opposed ↔ Opposed check_0ff0fc08b1af_39 f :=
  opposed_iff _ _
example : probes check_0ff0fc08b1af_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第十五条（节选）　生态补偿区域有交叉、重叠的，不得重复、虚假申报。
条件禁止
-/
def check_1699a8a9a1bc_15 : Clause := .ban "生态补偿区域有交叉、重叠的" "" "重复、虚假申报"
theorem rule_1699a8a9a1bc_15 (f : Key → Fact) :
    evaluate check_1699a8a9a1bc_15 f = .opposed ↔ Opposed check_1699a8a9a1bc_15 f :=
  opposed_iff _ _
example : probes check_1699a8a9a1bc_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第二十二条（节选）　市、县级市、区人民政府应当定期对生态补偿实施情况进行检查，并向同级人民代表大会常务委员会报告。
并列义务
-/
def check_1699a8a9a1bc_22 : Clause := .both "市、县级市、区人民政府" "定期对生态补偿实施情况进行检查" "向同级人民代表大会常务委员会报告"
theorem rule_1699a8a9a1bc_22 (f : Key → Fact) :
    evaluate check_1699a8a9a1bc_22 f = .opposed ↔ Opposed check_1699a8a9a1bc_22 f :=
  opposed_iff _ _
example : probes check_1699a8a9a1bc_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十三条（节选）　已有的生活垃圾收集设施不符合标准和规范的，应当予以改造。
条件义务
-/
def check_9e42d22ba14c_13 : Clause := .duty "已有的生活垃圾收集设施不符合标准和规范的" "" "予以改造"
theorem rule_9e42d22ba14c_13 (f : Key → Fact) :
    evaluate check_9e42d22ba14c_13 f = .opposed ↔ Opposed check_9e42d22ba14c_13 f :=
  opposed_iff _ _
example : probes check_9e42d22ba14c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第五十二条（节选）　市、县级市、区人民政府应当建立和完善生活垃圾分类的综合考核制度，并纳入高质量发展考核评价、机关绩效管理和作风建设综合考评。
并列义务
-/
def check_9e42d22ba14c_52 : Clause := .both "市、县级市、区人民政府" "建立和完善生活垃圾分类的综合考核制度" "纳入高质量发展考核评价、机关绩效管理和作风建设综合考评"
theorem rule_9e42d22ba14c_52 (f : Key → Fact) :
    evaluate check_9e42d22ba14c_52 f = .opposed ↔ Opposed check_9e42d22ba14c_52 f :=
  opposed_iff _ _
example : probes check_9e42d22ba14c_52 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第十条（节选）　使用财政性资金的建设项目设置电梯的，应当将电梯安全性能、故障率以及电梯制造单位和销售单位的售后服务、信用状况等纳入采购或者招标的评定内容。
条件义务
-/
def check_899c1a097606_10 : Clause := .duty "使用财政性资金的建设项目设置电梯的" "" "将电梯安全性能、故障率以及电梯制造单位和销售单位的售后服务、信用状况等纳入采购或者招标的评定内容"
theorem rule_899c1a097606_10 (f : Key → Fact) :
    evaluate check_899c1a097606_10 f = .opposed ↔ Opposed check_899c1a097606_10 f :=
  opposed_iff _ _
example : probes check_899c1a097606_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第二十四条（节选）　公众聚集场所、住宅小区的电梯使用单位应当为电梯配备符合公共安全视频管理规定的视频监控设施，并保证公共安全视频监控设施正常运行。
并列义务
-/
def check_899c1a097606_24 : Clause := .both "公众聚集场所、住宅小区的电梯使用单位" "为电梯配备符合公共安全视频管理规定的视频监控设施" "保证公共安全视频监控设施正常运行"
theorem rule_899c1a097606_24 (f : Key → Fact) :
    evaluate check_899c1a097606_24 f = .opposed ↔ Opposed check_899c1a097606_24 f :=
  opposed_iff _ _
example : probes check_899c1a097606_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第二十五条（节选）　电梯轿厢内安装电子显示屏等设施的，不得影响电梯安全性能。
条件禁止
-/
def check_899c1a097606_25 : Clause := .ban "电梯轿厢内安装电子显示屏等设施的" "" "影响电梯安全性能"
theorem rule_899c1a097606_25 (f : Key → Fact) :
    evaluate check_899c1a097606_25 f = .opposed ↔ Opposed check_899c1a097606_25 f :=
  opposed_iff _ _
example : probes check_899c1a097606_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第四十五条（节选）　因电梯事故造成人身伤害的，电梯使用单位应当做好受伤人员的救助工作。
条件义务
-/
def check_899c1a097606_45 : Clause := .duty "因电梯事故造成人身伤害的" "电梯使用单位" "做好受伤人员的救助工作"
theorem rule_899c1a097606_45 (f : Key → Fact) :
    evaluate check_899c1a097606_45 f = .opposed ↔ Opposed check_899c1a097606_45 f :=
  opposed_iff _ _
example : probes check_899c1a097606_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第六条（节选）　市、县级市人民政府应当将社会医疗机构发展纳入医疗机构设置规划，并为社会医疗机构预留资源配置空间。
并列义务
-/
def check_ae5cdf40cfd9_6 : Clause := .both "市、县级市人民政府" "将社会医疗机构发展纳入医疗机构设置规划" "为社会医疗机构预留资源配置空间"
theorem rule_ae5cdf40cfd9_6 (f : Key → Fact) :
    evaluate check_ae5cdf40cfd9_6 f = .opposed ↔ Opposed check_ae5cdf40cfd9_6 f :=
  opposed_iff _ _
example : probes check_ae5cdf40cfd9_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第九条（节选）　未取得执业许可证的，不得擅自执业。
条件禁止
-/
def check_ae5cdf40cfd9_9 : Clause := .ban "未取得执业许可证的" "" "擅自执业"
theorem rule_ae5cdf40cfd9_9 (f : Key → Fact) :
    evaluate check_ae5cdf40cfd9_9 f = .opposed ↔ Opposed check_ae5cdf40cfd9_9 f :=
  opposed_iff _ _
example : probes check_ae5cdf40cfd9_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第十条（节选）　社会医疗机构变更执业许可证中核准事项的，应当向原审批或者备案机关办理变更手续。
条件义务
-/
def check_ae5cdf40cfd9_10 : Clause := .duty "社会医疗机构变更执业许可证中核准事项的" "" "向原审批或者备案机关办理变更手续"
theorem rule_ae5cdf40cfd9_10 (f : Key → Fact) :
    evaluate check_ae5cdf40cfd9_10 f = .opposed ↔ Opposed check_ae5cdf40cfd9_10 f :=
  opposed_iff _ _
example : probes check_ae5cdf40cfd9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第三十条（节选）　金融机构应当按照规定监测非法金融活动，并依法履行线索报送及风险提示义务。
并列义务
-/
def check_db966d46a0bc_30 : Clause := .both "金融机构" "按照规定监测非法金融活动" "依法履行线索报送及风险提示义务"
theorem rule_db966d46a0bc_30 (f : Key → Fact) :
    evaluate check_db966d46a0bc_30 f = .opposed ↔ Opposed check_db966d46a0bc_30 f :=
  opposed_iff _ _
example : probes check_db966d46a0bc_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四十八条（节选）　村（居）民委员会组织或者动员区域内机关、企业事业单位、社会组织等参与基层社会治理工作的，相关单位应当予以配合。
条件义务
-/
def check_db966d46a0bc_48 : Clause := .duty "村（居）民委员会组织或者动员区域内机关、企业事业单位、社会组织等参与基层社会治理工作的" "相关单位" "予以配合"
theorem rule_db966d46a0bc_48 (f : Key → Fact) :
    evaluate check_db966d46a0bc_48 f = .opposed ↔ Opposed check_db966d46a0bc_48 f :=
  opposed_iff _ _
example : probes check_db966d46a0bc_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四十九条（节选）　县级市、区人民政府应当统一划分网格，并根据社会治理工作需要适时调整。
并列义务
-/
def check_db966d46a0bc_49 : Clause := .both "县级市、区人民政府" "统一划分网格" "根据社会治理工作需要适时调整"
theorem rule_db966d46a0bc_49 (f : Key → Fact) :
    evaluate check_db966d46a0bc_49 f = .opposed ↔ Opposed check_db966d46a0bc_49 f :=
  opposed_iff _ _
example : probes check_db966d46a0bc_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五十一条（节选）　镇人民政府（街道办事处）、村（居）民委员会应当支持和鼓励村（居）民建立生活、养老、特困等互助小组，并为其提供场地、设施等保障。
并列义务
-/
def check_db966d46a0bc_51 : Clause := .both "镇人民政府（街道办事处）、村（居）民委员会" "支持和鼓励村（居）民建立生活、养老、特困等互助小组" "为其提供场地、设施等保障"
theorem rule_db966d46a0bc_51 (f : Key → Fact) :
    evaluate check_db966d46a0bc_51 f = .opposed ↔ Opposed check_db966d46a0bc_51 f :=
  opposed_iff _ _
example : probes check_db966d46a0bc_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第二十五条（节选）　戒毒康复场所组织社区戒毒康复人员参加生产劳动的，应当依法支付劳动报酬。
条件义务
-/
def check_53e35a4c877b_25 : Clause := .duty "戒毒康复场所组织社区戒毒康复人员参加生产劳动的" "" "依法支付劳动报酬"
theorem rule_53e35a4c877b_25 (f : Key → Fact) :
    evaluate check_53e35a4c877b_25 f = .opposed ↔ Opposed check_53e35a4c877b_25 f :=
  opposed_iff _ _
example : probes check_53e35a4c877b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第二十四条（节选）　已经解除强制医疗的对象病情复发且诊断评估需要住院的，监护人应当予以配合。
条件义务
-/
def check_e19c0cc1029a_24 : Clause := .duty "已经解除强制医疗的对象病情复发且诊断评估需要住院的" "监护人" "予以配合"
theorem rule_e19c0cc1029a_24 (f : Key → Fact) :
    evaluate check_e19c0cc1029a_24 f = .opposed ↔ Opposed check_e19c0cc1029a_24 f :=
  opposed_iff _ _
example : probes check_e19c0cc1029a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第二十六条（节选）　精神障碍患者在社区康复期间病情复发的，精神障碍社区康复机构应当将其转介至精神卫生医疗机构。
条件义务
-/
def check_e19c0cc1029a_26 : Clause := .duty "精神障碍患者在社区康复期间病情复发的" "精神障碍社区康复机构" "将其转介至精神卫生医疗机构"
theorem rule_e19c0cc1029a_26 (f : Key → Fact) :
    evaluate check_e19c0cc1029a_26 f = .opposed ↔ Opposed check_e19c0cc1029a_26 f :=
  opposed_iff _ _
example : probes check_e19c0cc1029a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三十八条（节选）　发展改革部门应当会同教育、人力资源社会保障、科技、工业和信息化等部门定期认定产教融合型企业，并按照规定给予金融、财政、土地、信用等支持。
并列义务
-/
def check_1b9d89d6a25f_38 : Clause := .both "发展改革部门" "会同教育、人力资源社会保障、科技、工业和信息化等部门定期认定产教融合型企业" "按照规定给予金融、财政、土地、信用等支持"
theorem rule_1b9d89d6a25f_38 (f : Key → Fact) :
    evaluate check_1b9d89d6a25f_38 f = .opposed ↔ Opposed check_1b9d89d6a25f_38 f :=
  opposed_iff _ _
example : probes check_1b9d89d6a25f_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第八条（节选）　市农业行政部门应当对蔬菜基地总面积实行动态监测，并定期公布监测结果。
并列义务
-/
def check_94962c93f18d_8 : Clause := .both "市农业行政部门" "对蔬菜基地总面积实行动态监测" "定期公布监测结果"
theorem rule_94962c93f18d_8 (f : Key → Fact) :
    evaluate check_94962c93f18d_8 f = .opposed ↔ Opposed check_94962c93f18d_8 f :=
  opposed_iff _ _
example : probes check_94962c93f18d_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第二十九条（节选）　市、县级市、区环境保护行政部门与农业行政部门应当对蔬菜基地环境污染进行监测和评价，并定期向本级人民政府提交蔬菜基地环境质量与发展趋势的报告。
并列义务
-/
def check_94962c93f18d_29 : Clause := .both "市、县级市、区环境保护行政部门与农业行政部门" "对蔬菜基地环境污染进行监测和评价" "定期向本级人民政府提交蔬菜基地环境质量与发展趋势的报告"
theorem rule_94962c93f18d_29 (f : Key → Fact) :
    evaluate check_94962c93f18d_29 f = .opposed ↔ Opposed check_94962c93f18d_29 f :=
  opposed_iff _ _
example : probes check_94962c93f18d_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第十二条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_1c39d13e45bf_12 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_1c39d13e45bf_12 (f : Key → Fact) :
    evaluate check_1c39d13e45bf_12 f = .opposed ↔ Opposed check_1c39d13e45bf_12 f :=
  opposed_iff _ _
example : probes check_1c39d13e45bf_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第十条（节选）　有关单位应当认真整改，并将整改情况及时反馈。
并列义务
-/
def check_5aa3f0165e47_10 : Clause := .both "有关单位" "认真整改" "将整改情况及时反馈"
theorem rule_5aa3f0165e47_10 (f : Key → Fact) :
    evaluate check_5aa3f0165e47_10 f = .opposed ↔ Opposed check_5aa3f0165e47_10 f :=
  opposed_iff _ _
example : probes check_5aa3f0165e47_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
