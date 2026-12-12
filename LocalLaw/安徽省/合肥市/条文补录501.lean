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

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第二十六条（节选）　市人民代表大会常务委员会各工作委员会之间对法规案中的重要问题意见经协商后仍不一致时，法制委员会应当向主任会议报告。
阶段义务
-/
def check_85032ca7f8cb_26 : Clause := .duty "市人民代表大会常务委员会各工作委员会之间对法规案中的重要问题意见经协商后仍不一致时" "法制委员会" "向主任会议报告"
theorem rule_85032ca7f8cb_26 (f : Key → Fact) :
    evaluate check_85032ca7f8cb_26 f = .opposed ↔ Opposed check_85032ca7f8cb_26 f :=
  opposed_iff _ _
example : probes check_85032ca7f8cb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十二条（节选）　业主转让物业时，应当结清物业服务费。
阶段义务
-/
def check_acefd529c497_32 : Clause := .duty "业主转让物业时" "" "结清物业服务费"
theorem rule_acefd529c497_32 (f : Key → Fact) :
    evaluate check_acefd529c497_32 f = .opposed ↔ Opposed check_acefd529c497_32 f :=
  opposed_iff _ _
example : probes check_acefd529c497_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二十四条（节选）　公共建设项目、政府投资项目和政府采购项目在招标时，不得对民营经济组织设置歧视性条件。
阶段禁止
-/
def check_a9054735f30c_24 : Clause := .ban "公共建设项目、政府投资项目和政府采购项目在招标时" "" "对民营经济组织设置歧视性条件"
theorem rule_a9054735f30c_24 (f : Key → Fact) :
    evaluate check_a9054735f30c_24 f = .opposed ↔ Opposed check_a9054735f30c_24 f :=
  opposed_iff _ _
example : probes check_a9054735f30c_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十五条（节选）　市、县（市）区人民政府有关部门在行政执法过程中，应当依法保护民营企业的合法权益。
阶段义务
-/
def check_a9054735f30c_35 : Clause := .duty "市、县（市）区人民政府有关部门在行政执法过程中" "" "依法保护民营企业的合法权益"
theorem rule_a9054735f30c_35 (f : Key → Fact) :
    evaluate check_a9054735f30c_35 f = .opposed ↔ Opposed check_a9054735f30c_35 f :=
  opposed_iff _ _
example : probes check_a9054735f30c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第七条（节选）　有关部门在组织编制涉及全民健身场地设施建设相关规划时，应当征求同级体育行政主管部门意见。
阶段义务
-/
def check_f42f52b7c44c_7 : Clause := .duty "有关部门在组织编制涉及全民健身场地设施建设相关规划时" "" "征求同级体育行政主管部门意见"
theorem rule_f42f52b7c44c_7 (f : Key → Fact) :
    evaluate check_f42f52b7c44c_7 f = .opposed ↔ Opposed check_f42f52b7c44c_7 f :=
  opposed_iff _ _
example : probes check_f42f52b7c44c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第十一条（节选）　在新建、改建或者扩建公园时，应当按照规定配套建设健身场地或者设施。
阶段义务
-/
def check_f42f52b7c44c_11 : Clause := .duty "在新建、改建或者扩建公园时" "" "按照规定配套建设健身场地或者设施"
theorem rule_f42f52b7c44c_11 (f : Key → Fact) :
    evaluate check_f42f52b7c44c_11 f = .opposed ↔ Opposed check_f42f52b7c44c_11 f :=
  opposed_iff _ _
example : probes check_f42f52b7c44c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十一条（节选）　有关部门在制定道路年度建设计划时，应当提前告知有关管线行业管理部门和管线单位。
阶段义务
-/
def check_7e4dea7042cf_11 : Clause := .duty "有关部门在制定道路年度建设计划时" "" "提前告知有关管线行业管理部门和管线单位"
theorem rule_7e4dea7042cf_11 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_11 f = .opposed ↔ Opposed check_7e4dea7042cf_11 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第十九条（节选）　在既有地下管线区域内进行各类工程建设时，建设单位应当组织施工单位与既有地下管线单位签订保护协议。
阶段义务
-/
def check_7e4dea7042cf_19 : Clause := .duty "在既有地下管线区域内进行各类工程建设时" "建设单位" "组织施工单位与既有地下管线单位签订保护协议"
theorem rule_7e4dea7042cf_19 (f : Key → Fact) :
    evaluate check_7e4dea7042cf_19 f = .opposed ↔ Opposed check_7e4dea7042cf_19 f :=
  opposed_iff _ _
example : probes check_7e4dea7042cf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三十二条（节选）　建设单位在签订地下空间使用权出让合同后，应当向城乡规划主管部门申请办理建设用地规划许可证。
阶段义务
-/
def check_17f0adbb0342_32 : Clause := .duty "建设单位在签订地下空间使用权出让合同后" "" "向城乡规划主管部门申请办理建设用地规划许可证"
theorem rule_17f0adbb0342_32 (f : Key → Fact) :
    evaluate check_17f0adbb0342_32 f = .opposed ↔ Opposed check_17f0adbb0342_32 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三十四条（节选）　建设工程开工前，建设单位应当委托具有相应测绘资质的单位依据建设工程规划许可证进行实地定位、放线。
阶段义务
-/
def check_17f0adbb0342_34 : Clause := .duty "建设工程开工前" "建设单位" "委托具有相应测绘资质的单位依据建设工程规划许可证进行实地定位、放线"
theorem rule_17f0adbb0342_34 (f : Key → Fact) :
    evaluate check_17f0adbb0342_34 f = .opposed ↔ Opposed check_17f0adbb0342_34 f :=
  opposed_iff _ _
example : probes check_17f0adbb0342_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十七条（节选）　涉及城市供水设施的建设工程开工前，建设单位或者施工单位应当向城市供水单位查询地下供水管网情况。
阶段义务
-/
def check_26073ceee461_47 : Clause := .duty "涉及城市供水设施的建设工程开工前" "建设单位或者施工单位" "向城市供水单位查询地下供水管网情况"
theorem rule_26073ceee461_47 (f : Key → Fact) :
    evaluate check_26073ceee461_47 f = .opposed ↔ Opposed check_26073ceee461_47 f :=
  opposed_iff _ _
example : probes check_26073ceee461_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第十六条（节选）　城市更新项目纳入年度实施计划前，应当确定项目实施主体。
阶段义务
-/
def check_efbf6f3cbffc_16 : Clause := .duty "城市更新项目纳入年度实施计划前" "" "确定项目实施主体"
theorem rule_efbf6f3cbffc_16 (f : Key → Fact) :
    evaluate check_efbf6f3cbffc_16 f = .opposed ↔ Opposed check_efbf6f3cbffc_16 f :=
  opposed_iff _ _
example : probes check_efbf6f3cbffc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第十一条（节选）　建设单位在新建、扩建城市道路、居住区时，应当安排绿化建设费用。
阶段义务
-/
def check_b01603cd0151_11 : Clause := .duty "建设单位在新建、扩建城市道路、居住区时" "" "安排绿化建设费用"
theorem rule_b01603cd0151_11 (f : Key → Fact) :
    evaluate check_b01603cd0151_11 f = .opposed ↔ Opposed check_b01603cd0151_11 f :=
  opposed_iff _ _
example : probes check_b01603cd0151_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第二十六条（节选）　居住区建设工程项目配套绿化工程竣工验收合格后，建设单位应当在居住区的显著位置公示绿地平面图。
阶段义务
-/
def check_b01603cd0151_26 : Clause := .duty "居住区建设工程项目配套绿化工程竣工验收合格后" "建设单位" "在居住区的显著位置公示绿地平面图"
theorem rule_b01603cd0151_26 (f : Key → Fact) :
    evaluate check_b01603cd0151_26 f = .opposed ↔ Opposed check_b01603cd0151_26 f :=
  opposed_iff _ _
example : probes check_b01603cd0151_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第四十条（节选）　市城乡建设部门在办理安全保护区范围内建设项目施工许可审批前，应当征求城市轨道交通建设运营单位意见。
阶段义务
-/
def check_e1d4b77b5a38_40 : Clause := .duty "市城乡建设部门在办理安全保护区范围内建设项目施工许可审批前" "" "征求城市轨道交通建设运营单位意见"
theorem rule_e1d4b77b5a38_40 (f : Key → Fact) :
    evaluate check_e1d4b77b5a38_40 f = .opposed ↔ Opposed check_e1d4b77b5a38_40 f :=
  opposed_iff _ _
example : probes check_e1d4b77b5a38_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十四条（节选）　新建建筑选用热、冷源时，应当优先采用已建成的热电联产、区域分布式能源系统等。
阶段义务
-/
def check_ee7cbd50941c_14 : Clause := .duty "新建建筑选用热、冷源时" "" "优先采用已建成的热电联产、区域分布式能源系统等"
theorem rule_ee7cbd50941c_14 (f : Key → Fact) :
    evaluate check_ee7cbd50941c_14 f = .opposed ↔ Opposed check_ee7cbd50941c_14 f :=
  opposed_iff _ _
example : probes check_ee7cbd50941c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十条（节选）　土地利用总体规划经依法修改后，应当自规划批准之日起六个月内调整基本农田布局。
阶段义务
-/
def check_3f953737490f_10 : Clause := .duty "土地利用总体规划经依法修改后" "" "自规划批准之日起六个月内调整基本农田布局"
theorem rule_3f953737490f_10 (f : Key → Fact) :
    evaluate check_3f953737490f_10 f = .opposed ↔ Opposed check_3f953737490f_10 f :=
  opposed_iff _ _
example : probes check_3f953737490f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十二条（节选）　划定基本农田保护区时，不得改变土地承包者的承包经营权。
阶段禁止
-/
def check_3f953737490f_12 : Clause := .ban "划定基本农田保护区时" "" "改变土地承包者的承包经营权"
theorem rule_3f953737490f_12 (f : Key → Fact) :
    evaluate check_3f953737490f_12 f = .opposed ↔ Opposed check_3f953737490f_12 f :=
  opposed_iff _ _
example : probes check_3f953737490f_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十四条（节选）　基本农田保护区经依法划定后，任何单位和个人不得擅自占用或者改变。
阶段禁止
-/
def check_3f953737490f_14 : Clause := .ban "基本农田保护区经依法划定后" "任何单位和个人" "擅自占用或者改变"
theorem rule_3f953737490f_14 (f : Key → Fact) :
    evaluate check_3f953737490f_14 f = .opposed ↔ Opposed check_3f953737490f_14 f :=
  opposed_iff _ _
example : probes check_3f953737490f_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第二十六条（节选）　建设项目竣工验收时，应当同时验收防治污染基本农田的设施。
阶段义务
-/
def check_3f953737490f_26 : Clause := .duty "建设项目竣工验收时" "" "同时验收防治污染基本农田的设施"
theorem rule_3f953737490f_26 (f : Key → Fact) :
    evaluate check_3f953737490f_26 f = .opposed ↔ Opposed check_3f953737490f_26 f :=
  opposed_iff _ _
example : probes check_3f953737490f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十二条（节选）　国有公共服务设施或者城乡社区公共资源调整用途时，应当优先用于居家养老服务。
阶段义务
-/
def check_de787ca0874e_22 : Clause := .duty "国有公共服务设施或者城乡社区公共资源调整用途时" "" "优先用于居家养老服务"
theorem rule_de787ca0874e_22 (f : Key → Fact) :
    evaluate check_de787ca0874e_22 f = .opposed ↔ Opposed check_de787ca0874e_22 f :=
  opposed_iff _ _
example : probes check_de787ca0874e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第五十九条（节选）　城市管理部门在作出行政处罚决定之前，应当告知当事人作出行政处罚决定的事实、理由、依据以及当事人依法享有的权利。
阶段义务
-/
def check_de04d8fbddfd_59 : Clause := .duty "城市管理部门在作出行政处罚决定之前" "" "告知当事人作出行政处罚决定的事实、理由、依据以及当事人依法享有的权利"
theorem rule_de04d8fbddfd_59 (f : Key → Fact) :
    evaluate check_de04d8fbddfd_59 f = .opposed ↔ Opposed check_de04d8fbddfd_59 f :=
  opposed_iff _ _
example : probes check_de04d8fbddfd_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十二条（节选）　新建、改建、扩建城市道路时，应当同步建设城市道路排水出水口。
阶段义务
-/
def check_bf2c6b460b4e_12 : Clause := .duty "新建、改建、扩建城市道路时" "" "同步建设城市道路排水出水口"
theorem rule_bf2c6b460b4e_12 (f : Key → Fact) :
    evaluate check_bf2c6b460b4e_12 f = .opposed ↔ Opposed check_bf2c6b460b4e_12 f :=
  opposed_iff _ _
example : probes check_bf2c6b460b4e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二十四条（节选）　在法定重大节日及前5日和全市性重大活动期间，不得挖掘城市道路。
阶段禁止
-/
def check_bf2c6b460b4e_24 : Clause := .ban "在法定重大节日及前5日和全市性重大活动期间" "" "挖掘城市道路"
theorem rule_bf2c6b460b4e_24 (f : Key → Fact) :
    evaluate check_bf2c6b460b4e_24 f = .opposed ↔ Opposed check_bf2c6b460b4e_24 f :=
  opposed_iff _ _
example : probes check_bf2c6b460b4e_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第十九条（节选）　建筑垃圾运输单位在承运建筑垃圾前，应当将建筑垃圾运输合同、利用处置场所接收材料、运输时间、线路、车辆车牌号等报送市、县（市）区城市管理主管部门。
阶段义务
-/
def check_5a8f058c4f93_19 : Clause := .duty "建筑垃圾运输单位在承运建筑垃圾前" "" "将建筑垃圾运输合同、利用处置场所接收材料、运输时间、线路、车辆车牌号等报送市、县（市）区城市管理主管部门"
theorem rule_5a8f058c4f93_19 (f : Key → Fact) :
    evaluate check_5a8f058c4f93_19 f = .opposed ↔ Opposed check_5a8f058c4f93_19 f :=
  opposed_iff _ _
example : probes check_5a8f058c4f93_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第二十条（节选）　志愿者参加志愿服务活动时，应当佩戴统一的志愿服务标志。
阶段义务
-/
def check_badc40058ed6_20 : Clause := .duty "志愿者参加志愿服务活动时" "" "佩戴统一的志愿服务标志"
theorem rule_badc40058ed6_20 (f : Key → Fact) :
    evaluate check_badc40058ed6_20 f = .opposed ↔ Opposed check_badc40058ed6_20 f :=
  opposed_iff _ _
example : probes check_badc40058ed6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十三条（节选）　有关行政部门在批准前，应当征求生态环境、水行政主管部门的意见。
阶段义务
-/
def check_9dc5c5065217_13 : Clause := .duty "有关行政部门在批准前" "" "征求生态环境、水行政主管部门的意见"
theorem rule_9dc5c5065217_13 (f : Key → Fact) :
    evaluate check_9dc5c5065217_13 f = .opposed ↔ Opposed check_9dc5c5065217_13 f :=
  opposed_iff _ _
example : probes check_9dc5c5065217_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第三十条（节选）　发展改革、规划、生态环境等行政部门在提出建设项目规划设计条件和审查项目立项、初步设计、环境影响评价时，应当征求城镇排水主管部门的意见。
阶段义务
-/
def check_9dc5c5065217_30 : Clause := .duty "发展改革、规划、生态环境等行政部门在提出建设项目规划设计条件和审查项目立项、初步设计、环境影响评价时" "" "征求城镇排水主管部门的意见"
theorem rule_9dc5c5065217_30 (f : Key → Fact) :
    evaluate check_9dc5c5065217_30 f = .opposed ↔ Opposed check_9dc5c5065217_30 f :=
  opposed_iff _ _
example : probes check_9dc5c5065217_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第九条（节选）　发展和改革、自然资源和规划、生态环境、城乡建设、交通运输、农业农村、林业等部门在编制涉及河道管理的相关规划时，应当征求水行政主管部门的意见。
阶段义务
-/
def check_537a7c9d3a5a_9 : Clause := .duty "发展和改革、自然资源和规划、生态环境、城乡建设、交通运输、农业农村、林业等部门在编制涉及河道管理的相关规划时" "" "征求水行政主管部门的意见"
theorem rule_537a7c9d3a5a_9 (f : Key → Fact) :
    evaluate check_537a7c9d3a5a_9 f = .opposed ↔ Opposed check_537a7c9d3a5a_9 f :=
  opposed_iff _ _
example : probes check_537a7c9d3a5a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三十一条（节选）　人员密集场所在生产、营业、使用期间，不得违反规定进行电焊、气焊等明火作业以及其他危害消防安全的行为。
阶段禁止
-/
def check_d236f17a97c9_31 : Clause := .ban "人员密集场所在生产、营业、使用期间" "" "违反规定进行电焊、气焊等明火作业以及其他危害消防安全的行为"
theorem rule_d236f17a97c9_31 (f : Key → Fact) :
    evaluate check_d236f17a97c9_31 f = .opposed ↔ Opposed check_d236f17a97c9_31 f :=
  opposed_iff _ _
example : probes check_d236f17a97c9_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第三十三条（节选）　发生火灾等突发事件时，现场工作人员应当及时引导、协助乘客疏散、逃生。
阶段义务
-/
def check_d236f17a97c9_33 : Clause := .duty "发生火灾等突发事件时" "现场工作人员" "及时引导、协助乘客疏散、逃生"
theorem rule_d236f17a97c9_33 (f : Key → Fact) :
    evaluate check_d236f17a97c9_33 f = .opposed ↔ Opposed check_d236f17a97c9_33 f :=
  opposed_iff _ _
example : probes check_d236f17a97c9_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第十条（节选）　自然资源和规划部门在燃气工程选址或者对影响燃气安全的建设项目审查时，应当依法征求城乡建设等有关部门意见。
阶段义务
-/
def check_4025f028eb97_10 : Clause := .duty "自然资源和规划部门在燃气工程选址或者对影响燃气安全的建设项目审查时" "" "依法征求城乡建设等有关部门意见"
theorem rule_4025f028eb97_10 (f : Key → Fact) :
    evaluate check_4025f028eb97_10 f = .opposed ↔ Opposed check_4025f028eb97_10 f :=
  opposed_iff _ _
example : probes check_4025f028eb97_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第十一条（节选）　市、县（市）、区人民政府发展改革行政主管部门在固定资产投资项目节能评估和审查时，应当将绿色建筑等级和技术指标纳入评估和审查内容。
阶段义务
-/
def check_70211215ceab_11 : Clause := .duty "市、县（市）、区人民政府发展改革行政主管部门在固定资产投资项目节能评估和审查时" "" "将绿色建筑等级和技术指标纳入评估和审查内容"
theorem rule_70211215ceab_11 (f : Key → Fact) :
    evaluate check_70211215ceab_11 f = .opposed ↔ Opposed check_70211215ceab_11 f :=
  opposed_iff _ _
example : probes check_70211215ceab_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第十三条（节选）　建设单位在进行项目立项、设计招标或者委托设计时，应当明确绿色建筑等级和技术指标。
阶段义务
-/
def check_70211215ceab_13 : Clause := .duty "建设单位在进行项目立项、设计招标或者委托设计时" "" "明确绿色建筑等级和技术指标"
theorem rule_70211215ceab_13 (f : Key → Fact) :
    evaluate check_70211215ceab_13 f = .opposed ↔ Opposed check_70211215ceab_13 f :=
  opposed_iff _ _
example : probes check_70211215ceab_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十三条（节选）　新建民用建筑选用冷、热源时，应当优先采用已建成的区域分布式能源系统或者楼宇分布式能源系统。
阶段义务
-/
def check_70211215ceab_33 : Clause := .duty "新建民用建筑选用冷、热源时" "" "优先采用已建成的区域分布式能源系统或者楼宇分布式能源系统"
theorem rule_70211215ceab_33 (f : Key → Fact) :
    evaluate check_70211215ceab_33 f = .opposed ↔ Opposed check_70211215ceab_33 f :=
  opposed_iff _ _
example : probes check_70211215ceab_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十七条（节选）　车辆进出村庄、住宅区、学校、机关、工厂和其他企事业单位时，应当让在道路上的行人、正常行驶的车辆优先通行。
阶段义务
-/
def check_c8b59d605363_27 : Clause := .duty "车辆进出村庄、住宅区、学校、机关、工厂和其他企事业单位时" "" "让在道路上的行人、正常行驶的车辆优先通行"
theorem rule_c8b59d605363_27 (f : Key → Fact) :
    evaluate check_c8b59d605363_27 f = .opposed ↔ Opposed check_c8b59d605363_27 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第二十九条（节选）　机动车通过有方向指示信号灯并设置转弯待行区的交叉路口时，应当根据信号指示依次进入待行区停车等候。
阶段义务
-/
def check_c8b59d605363_29 : Clause := .duty "机动车通过有方向指示信号灯并设置转弯待行区的交叉路口时" "" "根据信号指示依次进入待行区停车等候"
theorem rule_c8b59d605363_29 (f : Key → Fact) :
    evaluate check_c8b59d605363_29 f = .opposed ↔ Opposed check_c8b59d605363_29 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第三十四条（节选）　在高架道路、立交桥桥面或者下穿道路行驶时，不得倒车或者停车。
阶段禁止
-/
def check_c8b59d605363_34 : Clause := .ban "在高架道路、立交桥桥面或者下穿道路行驶时" "" "倒车或者停车"
theorem rule_c8b59d605363_34 (f : Key → Fact) :
    evaluate check_c8b59d605363_34 f = .opposed ↔ Opposed check_c8b59d605363_34 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第三十七条（节选）　在公安机关交通管理部门允许通行非机动车的人行道上行驶时，应当避让行人。
阶段义务
-/
def check_c8b59d605363_37 : Clause := .duty "在公安机关交通管理部门允许通行非机动车的人行道上行驶时" "" "避让行人"
theorem rule_c8b59d605363_37 (f : Key → Fact) :
    evaluate check_c8b59d605363_37 f = .opposed ↔ Opposed check_c8b59d605363_37 f :=
  opposed_iff _ _
example : probes check_c8b59d605363_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十九条（节选）　在全市防震减灾宣传、演练月期间，应当集中开展防震减灾宣传教育和地震应急救援演练等活动。
阶段义务
-/
def check_4c977261ece8_29 : Clause := .duty "在全市防震减灾宣传、演练月期间" "" "集中开展防震减灾宣传教育和地震应急救援演练等活动"
theorem rule_4c977261ece8_29 (f : Key → Fact) :
    evaluate check_4c977261ece8_29 f = .opposed ↔ Opposed check_4c977261ece8_29 f :=
  opposed_iff _ _
example : probes check_4c977261ece8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十二条（节选）　市、县（区）人民政府确需对当年预算收入超收部分作当年支出安排时，应当用于重大自然灾害救灾、应对突发事件、偿还陈欠以及安排法定和政策性支出。
阶段义务
-/
def check_b0a200cd1d0b_22 : Clause := .duty "市、县（区）人民政府确需对当年预算收入超收部分作当年支出安排时" "" "用于重大自然灾害救灾、应对突发事件、偿还陈欠以及安排法定和政策性支出"
theorem rule_b0a200cd1d0b_22 (f : Key → Fact) :
    evaluate check_b0a200cd1d0b_22 f = .opposed ↔ Opposed check_b0a200cd1d0b_22 f :=
  opposed_iff _ _
example : probes check_b0a200cd1d0b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
