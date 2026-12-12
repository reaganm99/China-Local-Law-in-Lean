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

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第八条（节选）　涉及国土空间总体规划强制性内容的，应当先修改国土空间总体规划。
条件义务
-/
def check_40258fe1ead0_8 : Clause := .duty "涉及国土空间总体规划强制性内容的" "" "先修改国土空间总体规划"
theorem rule_40258fe1ead0_8 (f : Key → Fact) :
    evaluate check_40258fe1ead0_8 f = .opposed ↔ Opposed check_40258fe1ead0_8 f :=
  opposed_iff _ _
example : probes check_40258fe1ead0_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第十条（节选）　在环城水带保护范围内进行各项开发建设的，应当符合相关规划的要求和相关法律、法规的规定。
条件义务
-/
def check_40258fe1ead0_10 : Clause := .duty "在环城水带保护范围内进行各项开发建设的" "" "符合相关规划的要求和相关法律、法规的规定"
theorem rule_40258fe1ead0_10 (f : Key → Fact) :
    evaluate check_40258fe1ead0_10 f = .opposed ↔ Opposed check_40258fe1ead0_10 f :=
  opposed_iff _ _
example : probes check_40258fe1ead0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第十九条（节选）　利用环城水带内各类场地、设施临时举办宣传、展览、演出等活动的，应当征求园林建设主管部门同意。
条件义务
-/
def check_40258fe1ead0_19 : Clause := .duty "利用环城水带内各类场地、设施临时举办宣传、展览、演出等活动的" "" "征求园林建设主管部门同意"
theorem rule_40258fe1ead0_19 (f : Key → Fact) :
    evaluate check_40258fe1ead0_19 f = .opposed ↔ Opposed check_40258fe1ead0_19 f :=
  opposed_iff _ _
example : probes check_40258fe1ead0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十一条（节选）　不提请常务委员会审议的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_6d9f1df4566d_31 : Clause := .duty "不提请常务委员会审议的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_6d9f1df4566d_31 (f : Key → Fact) :
    evaluate check_6d9f1df4566d_31 f = .opposed ↔ Opposed check_6d9f1df4566d_31 f :=
  opposed_iff _ _
example : probes check_6d9f1df4566d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十八条（节选）　对有关的专门委员会或者常务委员会有关工作机构的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_6d9f1df4566d_38 : Clause := .duty "对有关的专门委员会或者常务委员会有关工作机构的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_6d9f1df4566d_38 (f : Key → Fact) :
    evaluate check_6d9f1df4566d_38 f = .opposed ↔ Opposed check_6d9f1df4566d_38 f :=
  opposed_iff _ _
example : probes check_6d9f1df4566d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第六十一条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_6d9f1df4566d_61 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_6d9f1df4566d_61 (f : Key → Fact) :
    evaluate check_6d9f1df4566d_61 f = .opposed ↔ Opposed check_6d9f1df4566d_61 f :=
  opposed_iff _ _
example : probes check_6d9f1df4566d_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十七条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_c55ad1cb84af_57 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_c55ad1cb84af_57 (f : Key → Fact) :
    evaluate check_c55ad1cb84af_57 f = .opposed ↔ Opposed check_c55ad1cb84af_57 f :=
  opposed_iff _ _
example : probes check_c55ad1cb84af_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第十八条（节选）　蒙药产品获得国药准字号的，市、旗县区人民政府应当给予经费补贴。
条件义务
-/
def check_12f800b63261_18 : Clause := .duty "蒙药产品获得国药准字号的" "市、旗县区人民政府" "给予经费补贴"
theorem rule_12f800b63261_18 (f : Key → Fact) :
    evaluate check_12f800b63261_18 f = .opposed ↔ Opposed check_12f800b63261_18 f :=
  opposed_iff _ _
example : probes check_12f800b63261_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第二十条（节选）　因交通事故造成公路、公路附属设施损坏的，公安机关交通管理部门应当及时通知交通运输主管部门到场调查处理。
条件义务
-/
def check_36fb88c595ba_20 : Clause := .duty "因交通事故造成公路、公路附属设施损坏的" "公安机关交通管理部门" "及时通知交通运输主管部门到场调查处理"
theorem rule_36fb88c595ba_20 (f : Key → Fact) :
    evaluate check_36fb88c595ba_20 f = .opposed ↔ Opposed check_36fb88c595ba_20 f :=
  opposed_iff _ _
example : probes check_36fb88c595ba_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第十三条（节选）　单位具备再生水利用条件的，水行政主管部门应当将再生水用量纳入其用水计划和水量分配指标。
条件义务
-/
def check_f939f8f6d0f4_13 : Clause := .duty "单位具备再生水利用条件的" "水行政主管部门" "将再生水用量纳入其用水计划和水量分配指标"
theorem rule_f939f8f6d0f4_13 (f : Key → Fact) :
    evaluate check_f939f8f6d0f4_13 f = .opposed ↔ Opposed check_f939f8f6d0f4_13 f :=
  opposed_iff _ _
example : probes check_f939f8f6d0f4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第十八条（节选）　需要更换和移动计量设施的，应当经再生水经营单位同意并按设计规范施工。
条件义务
-/
def check_f939f8f6d0f4_18 : Clause := .duty "需要更换和移动计量设施的" "" "经再生水经营单位同意并按设计规范施工"
theorem rule_f939f8f6d0f4_18 (f : Key → Fact) :
    evaluate check_f939f8f6d0f4_18 f = .opposed ↔ Opposed check_f939f8f6d0f4_18 f :=
  opposed_iff _ _
example : probes check_f939f8f6d0f4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十三条（节选）　博物馆未实行免费开放的，应当向未成年人、成年学生、教师、老年人、残疾人和军人等实行免费或者其他优惠。
条件义务
-/
def check_088866b86a31_23 : Clause := .duty "博物馆未实行免费开放的" "" "向未成年人、成年学生、教师、老年人、残疾人和军人等实行免费或者其他优惠"
theorem rule_088866b86a31_23 (f : Key → Fact) :
    evaluate check_088866b86a31_23 f = .opposed ↔ Opposed check_088866b86a31_23 f :=
  opposed_iff _ _
example : probes check_088866b86a31_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第四条（节选）　地名的命名、更名、使用涉及国家领土主权、安全、外交、国防等重大事项的，应当依法报请批准。
条件义务
-/
def check_9eac690d36ba_4 : Clause := .duty "地名的命名、更名、使用涉及国家领土主权、安全、外交、国防等重大事项的" "" "依法报请批准"
theorem rule_9eac690d36ba_4 (f : Key → Fact) :
    evaluate check_9eac690d36ba_4 f = .opposed ↔ Opposed check_9eac690d36ba_4 f :=
  opposed_iff _ _
example : probes check_9eac690d36ba_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第三十条（节选）　因城市建设需要对历史地名保护名录中涉及的地理实体拆除或者迁移的，建设等有关部门应当事先告知当地人民政府地名行政主管部门。
条件义务
-/
def check_9eac690d36ba_30 : Clause := .duty "因城市建设需要对历史地名保护名录中涉及的地理实体拆除或者迁移的" "建设等有关部门" "事先告知当地人民政府地名行政主管部门"
theorem rule_9eac690d36ba_30 (f : Key → Fact) :
    evaluate check_9eac690d36ba_30 f = .opposed ↔ Opposed check_9eac690d36ba_30 f :=
  opposed_iff _ _
example : probes check_9eac690d36ba_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第二十七条（节选）　新建、扩建、改建建筑物、构筑物毗邻各类规划控制线的，应当按照法律、法规、规章的规定和国家标准、技术规范及规划要求退让规划控制线。
条件义务
-/
def check_24cb41f81f3e_27 : Clause := .duty "新建、扩建、改建建筑物、构筑物毗邻各类规划控制线的" "" "按照法律、法规、规章的规定和国家标准、技术规范及规划要求退让规划控制线"
theorem rule_24cb41f81f3e_27 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_27 f = .opposed ↔ Opposed check_24cb41f81f3e_27 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五十五条（节选）　因依法变更或者撤回规划许可给被许可人造成损失的，应当依法补偿。
条件义务
-/
def check_24cb41f81f3e_55 : Clause := .duty "因依法变更或者撤回规划许可给被许可人造成损失的" "" "依法补偿"
theorem rule_24cb41f81f3e_55 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_55 f = .opposed ↔ Opposed check_24cb41f81f3e_55 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五十七条（节选）　城市总体规划、镇总体规划确需修改的，应当按照法定程序和权限进行。
条件义务
-/
def check_24cb41f81f3e_57 : Clause := .duty "城市总体规划、镇总体规划确需修改的" "" "按照法定程序和权限进行"
theorem rule_24cb41f81f3e_57 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_57 f = .opposed ↔ Opposed check_24cb41f81f3e_57 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第七十一条（节选）　已取得规划许可或者规划核实合格证件的，应当予以撤销。
条件义务
-/
def check_24cb41f81f3e_71 : Clause := .duty "已取得规划许可或者规划核实合格证件的" "" "予以撤销"
theorem rule_24cb41f81f3e_71 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_71 f = .opposed ↔ Opposed check_24cb41f81f3e_71 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第四十条（节选）　更换和确需移动水表的，应当经供水企业同意并由其按设计规范施工。
条件义务
-/
def check_b3d531296679_40 : Clause := .duty "更换和确需移动水表的" "" "经供水企业同意并由其按设计规范施工"
theorem rule_b3d531296679_40 (f : Key → Fact) :
    evaluate check_b3d531296679_40 f = .opposed ↔ Opposed check_b3d531296679_40 f :=
  opposed_iff _ _
example : probes check_b3d531296679_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第十六条（节选）　从事城市公共汽车运营的，应当取得线路特许经营权。
条件义务
-/
def check_207b63113ee8_16 : Clause := .duty "从事城市公共汽车运营的" "" "取得线路特许经营权"
theorem rule_207b63113ee8_16 (f : Key → Fact) :
    evaluate check_207b63113ee8_16 f = .opposed ↔ Opposed check_207b63113ee8_16 f :=
  opposed_iff _ _
example : probes check_207b63113ee8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十一条（节选）　市人民政府住房城乡建设主管部门应当会同有关部门制定商品房预售款监管的有关制度，并对房地产开发企业预售监管资金收支情况进行核实。
并列义务
-/
def check_fc7e751185bc_11 : Clause := .both "市人民政府住房城乡建设主管部门" "会同有关部门制定商品房预售款监管的有关制度" "对房地产开发企业预售监管资金收支情况进行核实"
theorem rule_fc7e751185bc_11 (f : Key → Fact) :
    evaluate check_fc7e751185bc_11 f = .opposed ↔ Opposed check_fc7e751185bc_11 f :=
  opposed_iff _ _
example : probes check_fc7e751185bc_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十四条（节选）　通过房地产经纪机构交易的，应当签订存量房交易资金监管协议。
条件义务
-/
def check_fc7e751185bc_14 : Clause := .duty "通过房地产经纪机构交易的" "" "签订存量房交易资金监管协议"
theorem rule_fc7e751185bc_14 (f : Key → Fact) :
    evaluate check_fc7e751185bc_14 f = .opposed ↔ Opposed check_fc7e751185bc_14 f :=
  opposed_iff _ _
example : probes check_fc7e751185bc_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第九条（节选）　确需修改、调整的，应当报原批准机关审查批准。
条件义务
-/
def check_8b736f9ce5ff_9 : Clause := .duty "确需修改、调整的" "" "报原批准机关审查批准"
theorem rule_8b736f9ce5ff_9 (f : Key → Fact) :
    evaluate check_8b736f9ce5ff_9 f = .opposed ↔ Opposed check_8b736f9ce5ff_9 f :=
  opposed_iff _ _
example : probes check_8b736f9ce5ff_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第十五条（节选）　设施维护运营单位应当予以接收，并承担设施的运行养护、安全管理责任。
并列义务
-/
def check_8b736f9ce5ff_15 : Clause := .both "设施维护运营单位" "予以接收" "承担设施的运行养护、安全管理责任"
theorem rule_8b736f9ce5ff_15 (f : Key → Fact) :
    evaluate check_8b736f9ce5ff_15 f = .opposed ↔ Opposed check_8b736f9ce5ff_15 f :=
  opposed_iff _ _
example : probes check_8b736f9ce5ff_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第二十五条（节选）　依法改变城市绿地用途的，应当缴纳绿地补偿费。
条件义务
-/
def check_e4c762e9c138_25 : Clause := .duty "依法改变城市绿地用途的" "" "缴纳绿地补偿费"
theorem rule_e4c762e9c138_25 (f : Key → Fact) :
    evaluate check_e4c762e9c138_25 f = .opposed ↔ Opposed check_e4c762e9c138_25 f :=
  opposed_iff _ _
example : probes check_e4c762e9c138_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三十三条（节选）　临时占用城市绿地或者砍伐、移植、修剪树木的，施工单位应当在现场显著位置设置告示牌。
条件义务
-/
def check_e4c762e9c138_33 : Clause := .duty "临时占用城市绿地或者砍伐、移植、修剪树木的" "施工单位" "在现场显著位置设置告示牌"
theorem rule_e4c762e9c138_33 (f : Key → Fact) :
    evaluate check_e4c762e9c138_33 f = .opposed ↔ Opposed check_e4c762e9c138_33 f :=
  opposed_iff _ _
example : probes check_e4c762e9c138_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十一条（节选）　因修改绿线减少规划绿地的，应当补充落实新的规划绿地。
条件义务
-/
def check_e4c762e9c138_41 : Clause := .duty "因修改绿线减少规划绿地的" "" "补充落实新的规划绿地"
theorem rule_e4c762e9c138_41 (f : Key → Fact) :
    evaluate check_e4c762e9c138_41 f = .opposed ↔ Opposed check_e4c762e9c138_41 f :=
  opposed_iff _ _
example : probes check_e4c762e9c138_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十条（节选）　城市公交、供水、排水、燃气、供热、供电、通信、消防、广告等设施的规划与建设依附于城市道路设施的，应当与城市道路设施建设规划和年度建设计划相协调。
条件义务
-/
def check_096d2dc21377_10 : Clause := .duty "城市公交、供水、排水、燃气、供热、供电、通信、消防、广告等设施的规划与建设依附于城市道路设施的" "" "与城市道路设施建设规划和年度建设计划相协调"
theorem rule_096d2dc21377_10 (f : Key → Fact) :
    evaluate check_096d2dc21377_10 f = .opposed ↔ Opposed check_096d2dc21377_10 f :=
  opposed_iff _ _
example : probes check_096d2dc21377_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十四条（节选）　未经验收合格的，不得交付使用。
条件禁止
-/
def check_096d2dc21377_14 : Clause := .ban "未经验收合格的" "" "交付使用"
theorem rule_096d2dc21377_14 (f : Key → Fact) :
    evaluate check_096d2dc21377_14 f = .opposed ↔ Opposed check_096d2dc21377_14 f :=
  opposed_iff _ _
example : probes check_096d2dc21377_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第二十一条（节选）　因自然灾害、国家政策调整等特殊情况需要挖掘的，市城乡建设行政主管部门应当将下一年度城市道路挖掘施工计划报市人民政府批准。
条件义务
-/
def check_096d2dc21377_21 : Clause := .duty "因自然灾害、国家政策调整等特殊情况需要挖掘的" "市城乡建设行政主管部门" "将下一年度城市道路挖掘施工计划报市人民政府批准"
theorem rule_096d2dc21377_21 (f : Key → Fact) :
    evaluate check_096d2dc21377_21 f = .opposed ↔ Opposed check_096d2dc21377_21 f :=
  opposed_iff _ _
example : probes check_096d2dc21377_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第二十二条（节选）　经批准挖掘城市道路的，建设单位应当向市市政设施管理部门缴纳道路挖掘修复费。
条件义务
-/
def check_096d2dc21377_22 : Clause := .duty "经批准挖掘城市道路的" "建设单位" "向市市政设施管理部门缴纳道路挖掘修复费"
theorem rule_096d2dc21377_22 (f : Key → Fact) :
    evaluate check_096d2dc21377_22 f = .opposed ↔ Opposed check_096d2dc21377_22 f :=
  opposed_iff _ _
example : probes check_096d2dc21377_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第十六条（节选）　经批准征用、占用基本菜田的，应当缴纳新菜地开发建设基金。
条件义务
-/
def check_e87c20c9ba9e_16 : Clause := .duty "经批准征用、占用基本菜田的" "" "缴纳新菜地开发建设基金"
theorem rule_e87c20c9ba9e_16 (f : Key → Fact) :
    evaluate check_e87c20c9ba9e_16 f = .opposed ↔ Opposed check_e87c20c9ba9e_16 f :=
  opposed_iff _ _
example : probes check_e87c20c9ba9e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第十一条（节选）　确需变更或者调整的，应当按照原审批程序报批。
条件义务
-/
def check_ccca55c5d98f_11 : Clause := .duty "确需变更或者调整的" "" "按照原审批程序报批"
theorem rule_ccca55c5d98f_11 (f : Key → Fact) :
    evaluate check_ccca55c5d98f_11 f = .opposed ↔ Opposed check_ccca55c5d98f_11 f :=
  opposed_iff _ _
example : probes check_ccca55c5d98f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第十二条（节选）　已经建成的建筑物、构筑物不符合大青山前坡生态保护专项规划的，应当限期拆除或者逐步迁出。
条件义务
-/
def check_ccca55c5d98f_12 : Clause := .duty "已经建成的建筑物、构筑物不符合大青山前坡生态保护专项规划的" "" "限期拆除或者逐步迁出"
theorem rule_ccca55c5d98f_12 (f : Key → Fact) :
    evaluate check_ccca55c5d98f_12 f = .opposed ↔ Opposed check_ccca55c5d98f_12 f :=
  opposed_iff _ _
example : probes check_ccca55c5d98f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第七条（节选）　市人民政府和土默特左旗、玉泉区、赛罕区人民政府应当将大黑河郊野公园生态保护和管理所需经费纳入本级财政预算，并建立生态保护补偿机制。
并列义务
-/
def check_e2fa5d33bf04_7 : Clause := .both "市人民政府和土默特左旗、玉泉区、赛罕区人民政府" "将大黑河郊野公园生态保护和管理所需经费纳入本级财政预算" "建立生态保护补偿机制"
theorem rule_e2fa5d33bf04_7 (f : Key → Fact) :
    evaluate check_e2fa5d33bf04_7 f = .opposed ↔ Opposed check_e2fa5d33bf04_7 f :=
  opposed_iff _ _
example : probes check_e2fa5d33bf04_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第十四条（节选）　在大黑河郊野公园生态保护区域内从事建设活动的，应当采取有效措施保护绿地植被和生态环境。
条件义务
-/
def check_e2fa5d33bf04_14 : Clause := .duty "在大黑河郊野公园生态保护区域内从事建设活动的" "" "采取有效措施保护绿地植被和生态环境"
theorem rule_e2fa5d33bf04_14 (f : Key → Fact) :
    evaluate check_e2fa5d33bf04_14 f = .opposed ↔ Opposed check_e2fa5d33bf04_14 f :=
  opposed_iff _ _
example : probes check_e2fa5d33bf04_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第三十八条（节选）　对举报、投诉假冒出租汽车经营并经查实的，应当给予奖励。
条件义务
-/
def check_36f1bc958b6e_38 : Clause := .duty "对举报、投诉假冒出租汽车经营并经查实的" "" "给予奖励"
theorem rule_36f1bc958b6e_38 (f : Key → Fact) :
    evaluate check_36f1bc958b6e_38 f = .opposed ↔ Opposed check_36f1bc958b6e_38 f :=
  opposed_iff _ _
example : probes check_36f1bc958b6e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十条（节选）　用人单位委托公共就业服务机构或者人力资源服务机构发布招聘信息的，应当及时向所委托机构反馈人员招聘情况。
条件义务
-/
def check_b867e2a67988_30 : Clause := .duty "用人单位委托公共就业服务机构或者人力资源服务机构发布招聘信息的" "" "及时向所委托机构反馈人员招聘情况"
theorem rule_b867e2a67988_30 (f : Key → Fact) :
    evaluate check_b867e2a67988_30 f = .opposed ↔ Opposed check_b867e2a67988_30 f :=
  opposed_iff _ _
example : probes check_b867e2a67988_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第五十一条（节选）　受理部门应当依法及时处理，并对举报人信息予以保密。
并列义务
-/
def check_b867e2a67988_51 : Clause := .both "受理部门" "依法及时处理" "对举报人信息予以保密"
theorem rule_b867e2a67988_51 (f : Key → Fact) :
    evaluate check_b867e2a67988_51 f = .opposed ↔ Opposed check_b867e2a67988_51 f :=
  opposed_iff _ _
example : probes check_b867e2a67988_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十二条（节选）　不具备上述条件的，招标人应当委托招标代理机构代理招标。
条件义务
-/
def check_ec59706402f5_12 : Clause := .duty "不具备上述条件的" "招标人" "委托招标代理机构代理招标"
theorem rule_ec59706402f5_12 (f : Key → Fact) :
    evaluate check_ec59706402f5_12 f = .opposed ↔ Opposed check_ec59706402f5_12 f :=
  opposed_iff _ _
example : probes check_ec59706402f5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十四条（节选）　招标文件设置资格、技术、标准、业绩、财务、信誉等条件的，不得对潜在投标人提出与招标工程实际要求不符的过高的资质等级要求和其他要求。
条件禁止
-/
def check_ec59706402f5_14 : Clause := .ban "招标文件设置资格、技术、标准、业绩、财务、信誉等条件的" "" "对潜在投标人提出与招标工程实际要求不符的过高的资质等级要求和其他要求"
theorem rule_ec59706402f5_14 (f : Key → Fact) :
    evaluate check_ec59706402f5_14 f = .opposed ↔ Opposed check_ec59706402f5_14 f :=
  opposed_iff _ _
example : probes check_ec59706402f5_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十一条（节选）　依法需要办理相关建设手续的，应当按照相关规定办理。
条件义务
-/
def check_c6254c05db57_11 : Clause := .duty "依法需要办理相关建设手续的" "" "按照相关规定办理"
theorem rule_c6254c05db57_11 (f : Key → Fact) :
    evaluate check_c6254c05db57_11 f = .opposed ↔ Opposed check_c6254c05db57_11 f :=
  opposed_iff _ _
example : probes check_c6254c05db57_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第十七条（节选）　未取得《旅行社业务经营许可证》的，不得经营旅行社业务或者变相经营旅行社业务。
条件禁止
-/
def check_664afed4335e_17 : Clause := .ban "未取得《旅行社业务经营许可证》的" "" "经营旅行社业务或者变相经营旅行社业务"
theorem rule_664afed4335e_17 (f : Key → Fact) :
    evaluate check_664afed4335e_17 f = .opposed ↔ Opposed check_664afed4335e_17 f :=
  opposed_iff _ _
example : probes check_664afed4335e_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第十四条（节选）　需要延长使用期限的，应当按照原审批程序重新办理手续。
条件义务
-/
def check_5da3b8f500b4_14 : Clause := .duty "需要延长使用期限的" "" "按照原审批程序重新办理手续"
theorem rule_5da3b8f500b4_14 (f : Key → Fact) :
    evaluate check_5da3b8f500b4_14 f = .opposed ↔ Opposed check_5da3b8f500b4_14 f :=
  opposed_iff _ _
example : probes check_5da3b8f500b4_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第二十九条（节选）　确需要砍伐的，必须经林业管理部门批准。
条件义务
-/
def check_5da3b8f500b4_29 : Clause := .duty "确需要砍伐的" "" "经林业管理部门批准"
theorem rule_5da3b8f500b4_29 (f : Key → Fact) :
    evaluate check_5da3b8f500b4_29 f = .opposed ↔ Opposed check_5da3b8f500b4_29 f :=
  opposed_iff _ _
example : probes check_5da3b8f500b4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第十二条（节选）　民办特殊教育学校或者机构接受义务教育阶段适龄残疾儿童、少年的，各级人民政府应当向其足额拨付义务教育经费。
条件义务
-/
def check_b0f34160bb11_12 : Clause := .duty "民办特殊教育学校或者机构接受义务教育阶段适龄残疾儿童、少年的" "各级人民政府" "向其足额拨付义务教育经费"
theorem rule_b0f34160bb11_12 (f : Key → Fact) :
    evaluate check_b0f34160bb11_12 f = .opposed ↔ Opposed check_b0f34160bb11_12 f :=
  opposed_iff _ _
example : probes check_b0f34160bb11_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第二十条（节选）　对采取海葬、树葬、草坪葬等不占土地、不保留骨灰方式进行生态安葬的，市、旗县区人民政府应当给予适当奖励补贴。
条件义务
-/
def check_8804e5c6d0ff_20 : Clause := .duty "对采取海葬、树葬、草坪葬等不占土地、不保留骨灰方式进行生态安葬的" "市、旗县区人民政府" "给予适当奖励补贴"
theorem rule_8804e5c6d0ff_20 (f : Key → Fact) :
    evaluate check_8804e5c6d0ff_20 f = .opposed ↔ Opposed check_8804e5c6d0ff_20 f :=
  opposed_iff _ _
example : probes check_8804e5c6d0ff_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二十五条（节选）　市、旗县区人民政府应当组织气象主管机构及有关部门确定气象灾害防御重点单位，并向社会公布。
并列义务
-/
def check_0b71e1d3bd4a_25 : Clause := .both "市、旗县区人民政府" "组织气象主管机构及有关部门确定气象灾害防御重点单位" "向社会公布"
theorem rule_0b71e1d3bd4a_25 (f : Key → Fact) :
    evaluate check_0b71e1d3bd4a_25 f = .opposed ↔ Opposed check_0b71e1d3bd4a_25 f :=
  opposed_iff _ _
example : probes check_0b71e1d3bd4a_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第七条（节选）　市、旗县区人民政府水行政主管部门应当建立违法行为投诉、举报受理制度，并向社会公布受理投诉、举报电话。
并列义务
-/
def check_15edd20c3e19_7 : Clause := .both "市、旗县区人民政府水行政主管部门" "建立违法行为投诉、举报受理制度" "向社会公布受理投诉、举报电话"
theorem rule_15edd20c3e19_7 (f : Key → Fact) :
    evaluate check_15edd20c3e19_7 f = .opposed ↔ Opposed check_15edd20c3e19_7 f :=
  opposed_iff _ _
example : probes check_15edd20c3e19_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第十一条（节选）　未经论证或者论证不符合水资源刚性约束要求的，规划审批部门不得批准。
条件禁止
-/
def check_254c8a2a0995_11 : Clause := .ban "未经论证或者论证不符合水资源刚性约束要求的" "规划审批部门" "批准"
theorem rule_254c8a2a0995_11 (f : Key → Fact) :
    evaluate check_254c8a2a0995_11 f = .opposed ↔ Opposed check_254c8a2a0995_11 f :=
  opposed_iff _ _
example : probes check_254c8a2a0995_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第二十三条（节选）　矿产资源开采、地下工程建设、建设项目施工降水年疏干排水量1万立方米及以上的，应当开展水资源论证、办理取水许可、安装排水计量设施。
条件义务
-/
def check_254c8a2a0995_23 : Clause := .duty "矿产资源开采、地下工程建设、建设项目施工降水年疏干排水量1万立方米及以上的" "" "开展水资源论证、办理取水许可、安装排水计量设施"
theorem rule_254c8a2a0995_23 (f : Key → Fact) :
    evaluate check_254c8a2a0995_23 f = .opposed ↔ Opposed check_254c8a2a0995_23 f :=
  opposed_iff _ _
example : probes check_254c8a2a0995_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第三十七条（节选）　单位或者个人申请新装用电设施或者增容用电用于取用水进行农牧业灌溉的，应当申请取水。
条件义务
-/
def check_254c8a2a0995_37 : Clause := .duty "单位或者个人申请新装用电设施或者增容用电用于取用水进行农牧业灌溉的" "" "申请取水"
theorem rule_254c8a2a0995_37 (f : Key → Fact) :
    evaluate check_254c8a2a0995_37 f = .opposed ↔ Opposed check_254c8a2a0995_37 f :=
  opposed_iff _ _
example : probes check_254c8a2a0995_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第二十三条（节选）　公安机关应当对燃放作业方案进行审查，并对燃放活动进行监督检查。
并列义务
-/
def check_f589ed6a6f43_23 : Clause := .both "公安机关" "对燃放作业方案进行审查" "对燃放活动进行监督检查"
theorem rule_f589ed6a6f43_23 (f : Key → Fact) :
    evaluate check_f589ed6a6f43_23 f = .opposed ↔ Opposed check_f589ed6a6f43_23 f :=
  opposed_iff _ _
example : probes check_f589ed6a6f43_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第二十四条（节选）　未成年人燃放烟花爆竹的，应当在其监护人或者成年人指导下燃放。
条件义务
-/
def check_f589ed6a6f43_24 : Clause := .duty "未成年人燃放烟花爆竹的" "" "在其监护人或者成年人指导下燃放"
theorem rule_f589ed6a6f43_24 (f : Key → Fact) :
    evaluate check_f589ed6a6f43_24 f = .opposed ↔ Opposed check_f589ed6a6f43_24 f :=
  opposed_iff _ _
example : probes check_f589ed6a6f43_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第十二条（节选）　暂不具备建设条件的，应当预留燃气设施配套建设用地。
条件义务
-/
def check_88d370355f8e_12 : Clause := .duty "暂不具备建设条件的" "" "预留燃气设施配套建设用地"
theorem rule_88d370355f8e_12 (f : Key → Fact) :
    evaluate check_88d370355f8e_12 f = .opposed ↔ Opposed check_88d370355f8e_12 f :=
  opposed_iff _ _
example : probes check_88d370355f8e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第五十条（节选）　经现场排查鉴定的安全隐患属于一般维修的，应当在二十四小时内派出维修人员维修。
条件义务
-/
def check_88d370355f8e_50 : Clause := .duty "经现场排查鉴定的安全隐患属于一般维修的" "" "在二十四小时内派出维修人员维修"
theorem rule_88d370355f8e_50 (f : Key → Fact) :
    evaluate check_88d370355f8e_50 f = .opposed ↔ Opposed check_88d370355f8e_50 f :=
  opposed_iff _ _
example : probes check_88d370355f8e_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第九条（节选）　应急管理部门、消防救援机构应当加强消防法律、法规的宣传，并督促、指导、协助有关单位做好电动自行车消防宣传教育工作。
并列义务
-/
def check_fd4f3347fa18_9 : Clause := .both "应急管理部门、消防救援机构" "加强消防法律、法规的宣传" "督促、指导、协助有关单位做好电动自行车消防宣传教育工作"
theorem rule_fd4f3347fa18_9 (f : Key → Fact) :
    evaluate check_fd4f3347fa18_9 f = .opposed ↔ Opposed check_fd4f3347fa18_9 f :=
  opposed_iff _ _
example : probes check_fd4f3347fa18_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十九条（节选）　市、旗县区人民政府应当定期公布国家关于节水型设备和器具的选型（技术）标准，并做好相关的示范推广服务工作。
并列义务
-/
def check_f1a076bad943_19 : Clause := .both "市、旗县区人民政府" "定期公布国家关于节水型设备和器具的选型（技术）标准" "做好相关的示范推广服务工作"
theorem rule_f1a076bad943_19 (f : Key → Fact) :
    evaluate check_f1a076bad943_19 f = .opposed ↔ Opposed check_f1a076bad943_19 f :=
  opposed_iff _ _
example : probes check_f1a076bad943_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第二十二条（节选）　在文化轴带内开展活动的，应当自觉遵守公共秩序和安全规定。
条件义务
-/
def check_81a747b44da5_22 : Clause := .duty "在文化轴带内开展活动的" "" "自觉遵守公共秩序和安全规定"
theorem rule_81a747b44da5_22 (f : Key → Fact) :
    evaluate check_81a747b44da5_22 f = .opposed ↔ Opposed check_81a747b44da5_22 f :=
  opposed_iff _ _
example : probes check_81a747b44da5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二十一条（节选）　长城点段辟为参观游览区的，应当符合国务院《长城保护条例》规定的条件和程序。
条件义务
-/
def check_c3a324e72b22_21 : Clause := .duty "长城点段辟为参观游览区的" "" "符合国务院《长城保护条例》规定的条件和程序"
theorem rule_c3a324e72b22_21 (f : Key → Fact) :
    evaluate check_c3a324e72b22_21 f = .opposed ↔ Opposed check_c3a324e72b22_21 f :=
  opposed_iff _ _
example : probes check_c3a324e72b22_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二十二条（节选）　已辟为参观游览区的，应当制定相应的保护管理制度。
条件义务
-/
def check_c3a324e72b22_22 : Clause := .duty "已辟为参观游览区的" "" "制定相应的保护管理制度"
theorem rule_c3a324e72b22_22 (f : Key → Fact) :
    evaluate check_c3a324e72b22_22 f = .opposed ↔ Opposed check_c3a324e72b22_22 f :=
  opposed_iff _ _
example : probes check_c3a324e72b22_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第二十一条（节选）　患者或者其监护人因自身原因拒绝接受已经派出的救护车提供急救服务的，应当支付已经发生的救护车使用费及其他相关费用。
条件义务
-/
def check_46212efc5109_21 : Clause := .duty "患者或者其监护人因自身原因拒绝接受已经派出的救护车提供急救服务的" "" "支付已经发生的救护车使用费及其他相关费用"
theorem rule_46212efc5109_21 (f : Key → Fact) :
    evaluate check_46212efc5109_21 f = .opposed ↔ Opposed check_46212efc5109_21 f :=
  opposed_iff _ _
example : probes check_46212efc5109_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
