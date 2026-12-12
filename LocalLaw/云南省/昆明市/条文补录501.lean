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

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第十四条（节选）　常委会、议案审查委员会、有关专门委员会在审议代表议案时，应当邀请代表议案领衔人列席会议。
阶段义务
-/
def check_d6e0292b4402_14 : Clause := .duty "常委会、议案审查委员会、有关专门委员会在审议代表议案时" "" "邀请代表议案领衔人列席会议"
theorem rule_d6e0292b4402_14 (f : Key → Fact) :
    evaluate check_d6e0292b4402_14 f = .opposed ↔ Opposed check_d6e0292b4402_14 f :=
  opposed_iff _ _
example : probes check_d6e0292b4402_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十五条（节选）　常务委员会会议第一次审议地方性法规案后，有关委员会应当研究并整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_ad2f08168a05_35 : Clause := .duty "常务委员会会议第一次审议地方性法规案后" "有关委员会" "研究并整理常务委员会组成人员的审议意见"
theorem rule_ad2f08168a05_35 (f : Key → Fact) :
    evaluate check_ad2f08168a05_35 f = .opposed ↔ Opposed check_ad2f08168a05_35 f :=
  opposed_iff _ _
example : probes check_ad2f08168a05_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十九条（节选）　市人民代表大会常务委员会决定接受辞职后，应当报市人民代表大会下次会议备案。
阶段义务
-/
def check_2a43a59234a9_59 : Clause := .duty "市人民代表大会常务委员会决定接受辞职后" "" "报市人民代表大会下次会议备案"
theorem rule_2a43a59234a9_59 (f : Key → Fact) :
    evaluate check_2a43a59234a9_59 f = .opposed ↔ Opposed check_2a43a59234a9_59 f :=
  opposed_iff _ _
example : probes check_2a43a59234a9_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第十一条（节选）　编制控制性详细规划、土地利用总体规划时，应当优先保障公共汽车客运服务设施用地。
阶段义务
-/
def check_d63762267307_11 : Clause := .duty "编制控制性详细规划、土地利用总体规划时" "" "优先保障公共汽车客运服务设施用地"
theorem rule_d63762267307_11 (f : Key → Fact) :
    evaluate check_d63762267307_11 f = .opposed ↔ Opposed check_d63762267307_11 f :=
  opposed_iff _ _
example : probes check_d63762267307_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第十四条（节选）　有关行政管理部门在审查公共汽车客运服务设施建设工程项目设计方案前，应当征求交通运输行政管理部门、公安机关交通管理部门意见。
阶段义务
-/
def check_d63762267307_14 : Clause := .duty "有关行政管理部门在审查公共汽车客运服务设施建设工程项目设计方案前" "" "征求交通运输行政管理部门、公安机关交通管理部门意见"
theorem rule_d63762267307_14 (f : Key → Fact) :
    evaluate check_d63762267307_14 f = .opposed ↔ Opposed check_d63762267307_14 f :=
  opposed_iff _ _
example : probes check_d63762267307_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第二十条（节选）　公共汽车客运管理机构在审查公共汽车客运线路许可申请时，应当考虑公共汽车客运市场的供求状况、普遍服务和方便群众等因素。
阶段义务
-/
def check_d63762267307_20 : Clause := .duty "公共汽车客运管理机构在审查公共汽车客运线路许可申请时" "" "考虑公共汽车客运市场的供求状况、普遍服务和方便群众等因素"
theorem rule_d63762267307_20 (f : Key → Fact) :
    evaluate check_d63762267307_20 f = .opposed ↔ Opposed check_d63762267307_20 f :=
  opposed_iff _ _
example : probes check_d63762267307_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十条（节选）　新建住宅小区配套建设的养老服务用房等设施竣工后，住房城乡建设部门应当会同民政部门参加联合验收。
阶段义务
-/
def check_314241a8136c_10 : Clause := .duty "新建住宅小区配套建设的养老服务用房等设施竣工后" "住房城乡建设部门" "会同民政部门参加联合验收"
theorem rule_314241a8136c_10 (f : Key → Fact) :
    evaluate check_314241a8136c_10 f = .opposed ↔ Opposed check_314241a8136c_10 f :=
  opposed_iff _ _
example : probes check_314241a8136c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二十七条（节选）　市、县（市、区）人民政府及有关部门在发展规划的实施过程中，应当主动接受人大、政协、行政监察机关、上级行政主管部门、公众和舆论的监督。
阶段义务
-/
def check_849a9b82c6da_27 : Clause := .duty "市、县（市、区）人民政府及有关部门在发展规划的实施过程中" "" "主动接受人大、政协、行政监察机关、上级行政主管部门、公众和舆论的监督"
theorem rule_849a9b82c6da_27 (f : Key → Fact) :
    evaluate check_849a9b82c6da_27 f = .opposed ↔ Opposed check_849a9b82c6da_27 f :=
  opposed_iff _ _
example : probes check_849a9b82c6da_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十六条（节选）　村庄规划报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_56aa018d56cd_16 : Clause := .duty "村庄规划报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_56aa018d56cd_16 (f : Key → Fact) :
    evaluate check_56aa018d56cd_16 f = .opposed ↔ Opposed check_56aa018d56cd_16 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十八条（节选）　在编制总体规划和控制性详细规划时，应当开展城市设计工作。
阶段义务
-/
def check_56aa018d56cd_18 : Clause := .duty "在编制总体规划和控制性详细规划时" "" "开展城市设计工作"
theorem rule_56aa018d56cd_18 (f : Key → Fact) :
    evaluate check_56aa018d56cd_18 f = .opposed ↔ Opposed check_56aa018d56cd_18 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第三十二条（节选）　城乡规划主管部门和其他有关部门在办理建设用地规划许可证、建设工程规划许可证、签订国有建设用地使用权出让合同等其他相关手续时，不得擅自变更规划条件。
阶段禁止
-/
def check_56aa018d56cd_32 : Clause := .ban "城乡规划主管部门和其他有关部门在办理建设用地规划许可证、建设工程规划许可证、签订国有建设用地使用权出让合同等其他相关手续时" "" "擅自变更规划条件"
theorem rule_56aa018d56cd_32 (f : Key → Fact) :
    evaluate check_56aa018d56cd_32 f = .opposed ↔ Opposed check_56aa018d56cd_32 f :=
  opposed_iff _ _
example : probes check_56aa018d56cd_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第二十条（节选）　任何单位或者个人发现城市供水、二次供水水质安全隐患或者安全事故后，应当向城市供水单位、二次供水管理单位或者城市供水用水行政主管部门报告。
阶段义务
-/
def check_bc9b53592022_20 : Clause := .duty "任何单位或者个人发现城市供水、二次供水水质安全隐患或者安全事故后" "" "向城市供水单位、二次供水管理单位或者城市供水用水行政主管部门报告"
theorem rule_bc9b53592022_20 (f : Key → Fact) :
    evaluate check_bc9b53592022_20 f = .opposed ↔ Opposed check_bc9b53592022_20 f :=
  opposed_iff _ _
example : probes check_bc9b53592022_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十一条（节选）　地下管线工程覆土前，建设单位应当委托具有测绘资质的单位进行跟踪测量。
阶段义务
-/
def check_7ada2b8e38d2_11 : Clause := .duty "地下管线工程覆土前" "建设单位" "委托具有测绘资质的单位进行跟踪测量"
theorem rule_7ada2b8e38d2_11 (f : Key → Fact) :
    evaluate check_7ada2b8e38d2_11 f = .opposed ↔ Opposed check_7ada2b8e38d2_11 f :=
  opposed_iff _ _
example : probes check_7ada2b8e38d2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第十条（节选）　未经城市管理部门或者自然资源规划行政部门批准，不得在道路两侧和其他公共场所搭建临时建（构）筑物或者其他设施。
批准或同意等前提
-/
def check_b2c1eed80d09_10 : Clause := .ban "未经城市管理部门或者自然资源规划行政部门批准" "" "在道路两侧和其他公共场所搭建临时建（构）筑物或者其他设施"
theorem rule_b2c1eed80d09_10 (f : Key → Fact) :
    evaluate check_b2c1eed80d09_10 f = .opposed ↔ Opposed check_b2c1eed80d09_10 f :=
  opposed_iff _ _
example : probes check_b2c1eed80d09_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第三十六条（节选）　在城市新区开发和旧区改造时，应当按照规定建设环境卫生设施。
阶段义务
-/
def check_b2c1eed80d09_36 : Clause := .duty "在城市新区开发和旧区改造时" "" "按照规定建设环境卫生设施"
theorem rule_b2c1eed80d09_36 (f : Key → Fact) :
    evaluate check_b2c1eed80d09_36 f = .opposed ↔ Opposed check_b2c1eed80d09_36 f :=
  opposed_iff _ _
example : probes check_b2c1eed80d09_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十九条（节选）　采取行政强制措施时，应当当场告知当事人采取行政强制措施的理由、依据以及当事人依法享有的权利、救济途径。
阶段义务
-/
def check_e0b7f11ad147_19 : Clause := .duty "采取行政强制措施时" "" "当场告知当事人采取行政强制措施的理由、依据以及当事人依法享有的权利、救济途径"
theorem rule_e0b7f11ad147_19 (f : Key → Fact) :
    evaluate check_e0b7f11ad147_19 f = .opposed ↔ Opposed check_e0b7f11ad147_19 f :=
  opposed_iff _ _
example : probes check_e0b7f11ad147_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第二十一条（节选）　解除扣押后，城市管理综合行政执法部门应当在二十四小时内通知当事人认领。
阶段义务
-/
def check_e0b7f11ad147_21 : Clause := .duty "解除扣押后" "城市管理综合行政执法部门" "在二十四小时内通知当事人认领"
theorem rule_e0b7f11ad147_21 (f : Key → Fact) :
    evaluate check_e0b7f11ad147_21 f = .opposed ↔ Opposed check_e0b7f11ad147_21 f :=
  opposed_iff _ _
example : probes check_e0b7f11ad147_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第二十二条（节选）　城市管理综合行政执法部门在作出行政处罚决定前，应当告知当事人作出行政处罚决定的事实、理由、依据以及当事人依法享有的权利。
阶段义务
-/
def check_e0b7f11ad147_22 : Clause := .duty "城市管理综合行政执法部门在作出行政处罚决定前" "" "告知当事人作出行政处罚决定的事实、理由、依据以及当事人依法享有的权利"
theorem rule_e0b7f11ad147_22 (f : Key → Fact) :
    evaluate check_e0b7f11ad147_22 f = .opposed ↔ Opposed check_e0b7f11ad147_22 f :=
  opposed_iff _ _
example : probes check_e0b7f11ad147_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第二十三条（节选）　建设项目竣工后，市节约用水管理机构应当对节水设施进行验收。
阶段义务
-/
def check_07a174633bef_23 : Clause := .duty "建设项目竣工后" "市节约用水管理机构" "对节水设施进行验收"
theorem rule_07a174633bef_23 (f : Key → Fact) :
    evaluate check_07a174633bef_23 f = .opposed ↔ Opposed check_07a174633bef_23 f :=
  opposed_iff _ _
example : probes check_07a174633bef_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第三十八条（节选）　建设单位组织专家对设计方案论证后，应当到市节约用水管理机构办理建设备案。
阶段义务
-/
def check_07a174633bef_38 : Clause := .duty "建设单位组织专家对设计方案论证后" "" "到市节约用水管理机构办理建设备案"
theorem rule_07a174633bef_38 (f : Key → Fact) :
    evaluate check_07a174633bef_38 f = .opposed ↔ Opposed check_07a174633bef_38 f :=
  opposed_iff _ _
example : probes check_07a174633bef_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第十七条（节选）　对城镇排水与污水处理设施进行雨水、污水分流改造时，涉及的排水单位和个人应当予以配合。
阶段义务
-/
def check_b731d81dfe0d_17 : Clause := .duty "对城镇排水与污水处理设施进行雨水、污水分流改造时" "涉及的排水单位和个人" "予以配合"
theorem rule_b731d81dfe0d_17 (f : Key → Fact) :
    evaluate check_b731d81dfe0d_17 f = .opposed ↔ Opposed check_b731d81dfe0d_17 f :=
  opposed_iff _ _
example : probes check_b731d81dfe0d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第十九条（节选）　未经城镇排水主管部门同意，任何单位或者个人不得将雨水、污水管道接驳到城镇排水设施。
批准或同意等前提
-/
def check_b731d81dfe0d_19 : Clause := .ban "未经城镇排水主管部门同意" "任何单位或者个人" "将雨水、污水管道接驳到城镇排水设施"
theorem rule_b731d81dfe0d_19 (f : Key → Fact) :
    evaluate check_b731d81dfe0d_19 f = .opposed ↔ Opposed check_b731d81dfe0d_19 f :=
  opposed_iff _ _
example : probes check_b731d81dfe0d_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第二十八条（节选）　城镇排水主管部门或者生态环境主管部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_b731d81dfe0d_28 : Clause := .duty "城镇排水主管部门或者生态环境主管部门接到报告后" "" "及时核查处理"
theorem rule_b731d81dfe0d_28 (f : Key → Fact) :
    evaluate check_b731d81dfe0d_28 f = .opposed ↔ Opposed check_b731d81dfe0d_28 f :=
  opposed_iff _ _
example : probes check_b731d81dfe0d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第四十条（节选）　维护、抢修城镇排水与污水处理设施时，有关单位和个人应当积极配合。
阶段义务
-/
def check_b731d81dfe0d_40 : Clause := .duty "维护、抢修城镇排水与污水处理设施时" "有关单位和个人" "积极配合"
theorem rule_b731d81dfe0d_40 (f : Key → Fact) :
    evaluate check_b731d81dfe0d_40 f = .opposed ↔ Opposed check_b731d81dfe0d_40 f :=
  opposed_iff _ _
example : probes check_b731d81dfe0d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第四十三条（节选）　建设工程开工前，建设单位应当查明工程建设范围内地下城镇排水与污水处理设施的相关情况。
阶段义务
-/
def check_b731d81dfe0d_43 : Clause := .duty "建设工程开工前" "建设单位" "查明工程建设范围内地下城镇排水与污水处理设施的相关情况"
theorem rule_b731d81dfe0d_43 (f : Key → Fact) :
    evaluate check_b731d81dfe0d_43 f = .opposed ↔ Opposed check_b731d81dfe0d_43 f :=
  opposed_iff _ _
example : probes check_b731d81dfe0d_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第二十四条（节选）　巡游车驾驶员从事营运活动时，不得拒载。
阶段禁止
-/
def check_b8e5cba23f30_24 : Clause := .ban "巡游车驾驶员从事营运活动时" "" "拒载"
theorem rule_b8e5cba23f30_24 (f : Key → Fact) :
    evaluate check_b8e5cba23f30_24 f = .opposed ↔ Opposed check_b8e5cba23f30_24 f :=
  opposed_iff _ _
example : probes check_b8e5cba23f30_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第十五条（节选）　志愿者组织在组织志愿服务活动前，应当对志愿者进行与志愿服务相关的知识、技能培训和安全教育。
阶段义务
-/
def check_1c29325dfb70_15 : Clause := .duty "志愿者组织在组织志愿服务活动前" "" "对志愿者进行与志愿服务相关的知识、技能培训和安全教育"
theorem rule_1c29325dfb70_15 (f : Key → Fact) :
    evaluate check_1c29325dfb70_15 f = .opposed ↔ Opposed check_1c29325dfb70_15 f :=
  opposed_iff _ _
example : probes check_1c29325dfb70_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第二十条（节选）　志愿者开展志愿服务活动时，应当佩戴统一的志愿服务标识。
阶段义务
-/
def check_1c29325dfb70_20 : Clause := .duty "志愿者开展志愿服务活动时" "" "佩戴统一的志愿服务标识"
theorem rule_1c29325dfb70_20 (f : Key → Fact) :
    evaluate check_1c29325dfb70_20 f = .opposed ↔ Opposed check_1c29325dfb70_20 f :=
  opposed_iff _ _
example : probes check_1c29325dfb70_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十条（节选）　不可移动文物修缮或者迁移时，文物行政主管部门应当对施工单位的资质进行查验。
阶段义务
-/
def check_1205c19a06f3_20 : Clause := .duty "不可移动文物修缮或者迁移时" "文物行政主管部门" "对施工单位的资质进行查验"
theorem rule_1205c19a06f3_20 (f : Key → Fact) :
    evaluate check_1205c19a06f3_20 f = .opposed ↔ Opposed check_1205c19a06f3_20 f :=
  opposed_iff _ _
example : probes check_1205c19a06f3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十二条（节选）　利用过程中，应当接受当地文物行政主管部门的监督。
阶段义务
-/
def check_1205c19a06f3_22 : Clause := .duty "利用过程中" "" "接受当地文物行政主管部门的监督"
theorem rule_1205c19a06f3_22 (f : Key → Fact) :
    evaluate check_1205c19a06f3_22 f = .opposed ↔ Opposed check_1205c19a06f3_22 f :=
  opposed_iff _ _
example : probes check_1205c19a06f3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十六条（节选）　在合理利用国有文物保护单位时，不得将文物保护单位作为企业资产经营。
阶段禁止
-/
def check_1205c19a06f3_26 : Clause := .ban "在合理利用国有文物保护单位时" "" "将文物保护单位作为企业资产经营"
theorem rule_1205c19a06f3_26 (f : Key → Fact) :
    evaluate check_1205c19a06f3_26 f = .opposed ↔ Opposed check_1205c19a06f3_26 f :=
  opposed_iff _ _
example : probes check_1205c19a06f3_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十六条（节选）　利用实体档案时，不得采用勾抹、描摹、涂改或者伪造、剪裁、抽取等行为改变档案原貌。
阶段禁止
-/
def check_89fe06818301_36 : Clause := .ban "利用实体档案时" "" "采用勾抹、描摹、涂改或者伪造、剪裁、抽取等行为改变档案原貌"
theorem rule_89fe06818301_36 (f : Key → Fact) :
    evaluate check_89fe06818301_36 f = .opposed ↔ Opposed check_89fe06818301_36 f :=
  opposed_iff _ _
example : probes check_89fe06818301_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第十七条（节选）　在丧事和祭祀活动中，应当遵守法律、法规和规章的规定。
阶段义务
-/
def check_966939bbf22f_17 : Clause := .duty "在丧事和祭祀活动中" "" "遵守法律、法规和规章的规定"
theorem rule_966939bbf22f_17 (f : Key → Fact) :
    evaluate check_966939bbf22f_17 f = .opposed ↔ Opposed check_966939bbf22f_17 f :=
  opposed_iff _ _
example : probes check_966939bbf22f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第四条（节选）　其合法权益受侵害时，有关部门应当依法予以维护。
阶段义务
-/
def check_3ea0235e0099_4 : Clause := .duty "其合法权益受侵害时" "有关部门" "依法予以维护"
theorem rule_3ea0235e0099_4 (f : Key → Fact) :
    evaluate check_3ea0235e0099_4 f = .opposed ↔ Opposed check_3ea0235e0099_4 f :=
  opposed_iff _ _
example : probes check_3ea0235e0099_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四十五条（节选）　未经消防救援机构、公安派出所同意，任何单位和个人不得擅自进入火灾现场、清理和移动火灾现场物品。
批准或同意等前提
-/
def check_30b2145e9465_45 : Clause := .ban "未经消防救援机构、公安派出所同意" "任何单位和个人" "擅自进入火灾现场、清理和移动火灾现场物品"
theorem rule_30b2145e9465_45 (f : Key → Fact) :
    evaluate check_30b2145e9465_45 f = .opposed ↔ Opposed check_30b2145e9465_45 f :=
  opposed_iff _ _
example : probes check_30b2145e9465_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十五条（节选）　单位和个人在开展病媒生物预防控制时，应当使用符合国家规定的药物和器械。
阶段义务
-/
def check_52a38d29d67c_35 : Clause := .duty "单位和个人在开展病媒生物预防控制时" "" "使用符合国家规定的药物和器械"
theorem rule_52a38d29d67c_35 (f : Key → Fact) :
    evaluate check_52a38d29d67c_35 f = .opposed ↔ Opposed check_52a38d29d67c_35 f :=
  opposed_iff _ _
example : probes check_52a38d29d67c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十九条（节选）　爱国卫生监督员在实施爱国卫生指导监督工作时，应当主动出示证件。
阶段义务
-/
def check_52a38d29d67c_39 : Clause := .duty "爱国卫生监督员在实施爱国卫生指导监督工作时" "" "主动出示证件"
theorem rule_52a38d29d67c_39 (f : Key → Fact) :
    evaluate check_52a38d29d67c_39 f = .opposed ↔ Opposed check_52a38d29d67c_39 f :=
  opposed_iff _ _
example : probes check_52a38d29d67c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十五条（节选）　未经业主同意，任何单位和个人不得占用物业管理区域内的共用部位、共用设施设备。
批准或同意等前提
-/
def check_d9b6de488bcc_25 : Clause := .ban "未经业主同意" "任何单位和个人" "占用物业管理区域内的共用部位、共用设施设备"
theorem rule_d9b6de488bcc_25 (f : Key → Fact) :
    evaluate check_d9b6de488bcc_25 f = .opposed ↔ Opposed check_d9b6de488bcc_25 f :=
  opposed_iff _ _
example : probes check_d9b6de488bcc_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第五十条（节选）　专项维修资金增值收益在扣除必要管理成本后，应当转入专项维修资金滚存使用。
阶段义务
-/
def check_d9b6de488bcc_50 : Clause := .duty "专项维修资金增值收益在扣除必要管理成本后" "" "转入专项维修资金滚存使用"
theorem rule_d9b6de488bcc_50 (f : Key → Fact) :
    evaluate check_d9b6de488bcc_50 f = .opposed ↔ Opposed check_d9b6de488bcc_50 f :=
  opposed_iff _ _
example : probes check_d9b6de488bcc_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第三十三条（节选）　在开展文明单位、文明家庭、文明校园等精神文明创建活动时，评选单位应当将生活垃圾的分类管理和实施情况列入评选内容。
阶段义务
-/
def check_8e05d4791ce3_33 : Clause := .duty "在开展文明单位、文明家庭、文明校园等精神文明创建活动时" "评选单位" "将生活垃圾的分类管理和实施情况列入评选内容"
theorem rule_8e05d4791ce3_33 (f : Key → Fact) :
    evaluate check_8e05d4791ce3_33 f = .opposed ↔ Opposed check_8e05d4791ce3_33 f :=
  opposed_iff _ _
example : probes check_8e05d4791ce3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第七条（节选）　在组织编制乡规划、镇规划和村庄规划时，应当征求石林风景名胜区管理机构以及风景名胜区行业主管部门的意见。
阶段义务
-/
def check_55771e4f3040_7 : Clause := .duty "在组织编制乡规划、镇规划和村庄规划时" "" "征求石林风景名胜区管理机构以及风景名胜区行业主管部门的意见"
theorem rule_55771e4f3040_7 (f : Key → Fact) :
    evaluate check_55771e4f3040_7 f = .opposed ↔ Opposed check_55771e4f3040_7 f :=
  opposed_iff _ _
example : probes check_55771e4f3040_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十八条（节选）　老年人丧失或者部分丧失民事行为能力时，村（居）民委员会或者老年人组织应当督促监护人履行监护职责。
阶段义务
-/
def check_5e3c948f57b0_18 : Clause := .duty "老年人丧失或者部分丧失民事行为能力时" "村（居）民委员会或者老年人组织" "督促监护人履行监护职责"
theorem rule_5e3c948f57b0_18 (f : Key → Fact) :
    evaluate check_5e3c948f57b0_18 f = .opposed ↔ Opposed check_5e3c948f57b0_18 f :=
  opposed_iff _ _
example : probes check_5e3c948f57b0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第二十五条（节选）　在销售商品房时，房地产开发企业应当在商品房住宅质量保证书、住宅使用说明书中载明所售商品房的能源消耗指标及采用的节能设施等。
阶段义务
-/
def check_961704906fb9_25 : Clause := .duty "在销售商品房时" "房地产开发企业" "在商品房住宅质量保证书、住宅使用说明书中载明所售商品房的能源消耗指标及采用的节能设施等"
theorem rule_961704906fb9_25 (f : Key → Fact) :
    evaluate check_961704906fb9_25 f = .opposed ↔ Opposed check_961704906fb9_25 f :=
  opposed_iff _ _
example : probes check_961704906fb9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第三十三条（节选）　遇有紧急情况时，应当立即驶离。
阶段义务
-/
def check_fbea430a187b_33 : Clause := .duty "遇有紧急情况时" "" "立即驶离"
theorem rule_fbea430a187b_33 (f : Key → Fact) :
    evaluate check_fbea430a187b_33 f = .opposed ↔ Opposed check_fbea430a187b_33 f :=
  opposed_iff _ _
example : probes check_fbea430a187b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
