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

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第十五条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_b5313527971d_15 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_b5313527971d_15 (f : Key → Fact) :
    evaluate check_b5313527971d_15 f = .opposed ↔ Opposed check_b5313527971d_15 f :=
  opposed_iff _ _
example : probes check_b5313527971d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当由主任会议向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_b5313527971d_26 : Clause := .duty "不列入常务委员会会议议程的" "" "由主任会议向常务委员会会议报告或者向提案人说明"
theorem rule_b5313527971d_26 (f : Key → Fact) :
    evaluate check_b5313527971d_26 f = .opposed ↔ Opposed check_b5313527971d_26 f :=
  opposed_iff _ _
example : probes check_b5313527971d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第三十一条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_b5313527971d_31 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_b5313527971d_31 (f : Key → Fact) :
    evaluate check_b5313527971d_31 f = .opposed ↔ Opposed check_b5313527971d_31 f :=
  opposed_iff _ _
example : probes check_b5313527971d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第十条（节选）　地方铁路线路停止使用六个月以上的，产权或者使用单位应当报地方铁路管理机构及相关部门备案。
条件义务
-/
def check_970e82d344b8_10 : Clause := .duty "地方铁路线路停止使用六个月以上的" "产权或者使用单位" "报地方铁路管理机构及相关部门备案"
theorem rule_970e82d344b8_10 (f : Key → Fact) :
    evaluate check_970e82d344b8_10 f = .opposed ↔ Opposed check_970e82d344b8_10 f :=
  opposed_iff _ _
example : probes check_970e82d344b8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第十四条（节选）　因建设项目规划选址需要调整城乡规划的，应当先依法调整城乡规划后再核发建设项目选址意见书。
条件义务
-/
def check_65f26fa73389_14 : Clause := .duty "因建设项目规划选址需要调整城乡规划的" "" "先依法调整城乡规划后再核发建设项目选址意见书"
theorem rule_65f26fa73389_14 (f : Key → Fact) :
    evaluate check_65f26fa73389_14 f = .opposed ↔ Opposed check_65f26fa73389_14 f :=
  opposed_iff _ _
example : probes check_65f26fa73389_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第十九条（节选）　由于规划条件修改对利害关系人造成不利影响的，城乡规划主管部门应当征求利害关系人的意见。
条件义务
-/
def check_65f26fa73389_19 : Clause := .duty "由于规划条件修改对利害关系人造成不利影响的" "城乡规划主管部门" "征求利害关系人的意见"
theorem rule_65f26fa73389_19 (f : Key → Fact) :
    evaluate check_65f26fa73389_19 f = .opposed ↔ Opposed check_65f26fa73389_19 f :=
  opposed_iff _ _
example : probes check_65f26fa73389_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二十一条（节选）　临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全等的，城乡规划主管部门不得批准。
条件禁止
-/
def check_65f26fa73389_21 : Clause := .ban "临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全等的" "城乡规划主管部门" "批准"
theorem rule_65f26fa73389_21 (f : Key → Fact) :
    evaluate check_65f26fa73389_21 f = .opposed ↔ Opposed check_65f26fa73389_21 f :=
  opposed_iff _ _
example : probes check_65f26fa73389_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二十四条（节选）　新建、扩建、改建的建筑物毗邻各类规划控制线的，应当按照法律、法规和国家标准、技术规范的规定退让规划控制线。
条件义务
-/
def check_65f26fa73389_24 : Clause := .duty "新建、扩建、改建的建筑物毗邻各类规划控制线的" "" "按照法律、法规和国家标准、技术规范的规定退让规划控制线"
theorem rule_65f26fa73389_24 (f : Key → Fact) :
    evaluate check_65f26fa73389_24 f = .opposed ↔ Opposed check_65f26fa73389_24 f :=
  opposed_iff _ _
example : probes check_65f26fa73389_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二十五条（节选）　附着地面建筑进行地下工程建设的，应当随地面建筑一并向城乡规划主管部门申请办理规划许可手续。
条件义务
-/
def check_65f26fa73389_25 : Clause := .duty "附着地面建筑进行地下工程建设的" "" "随地面建筑一并向城乡规划主管部门申请办理规划许可手续"
theorem rule_65f26fa73389_25 (f : Key → Fact) :
    evaluate check_65f26fa73389_25 f = .opposed ↔ Opposed check_65f26fa73389_25 f :=
  opposed_iff _ _
example : probes check_65f26fa73389_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第二十条（节选）　因施工危害市政供水设施安全的，建设单位或者拆迁单位应当与供水企业商定采取相应的保护措施。
条件义务
-/
def check_80292d0d0b18_20 : Clause := .duty "因施工危害市政供水设施安全的" "建设单位或者拆迁单位" "与供水企业商定采取相应的保护措施"
theorem rule_80292d0d0b18_20 (f : Key → Fact) :
    evaluate check_80292d0d0b18_20 f = .opposed ↔ Opposed check_80292d0d0b18_20 f :=
  opposed_iff _ _
example : probes check_80292d0d0b18_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第三十一条（节选）　因抢修造成用户损失的，供水企业应当予以补偿。
条件义务
-/
def check_80292d0d0b18_31 : Clause := .duty "因抢修造成用户损失的" "供水企业" "予以补偿"
theorem rule_80292d0d0b18_31 (f : Key → Fact) :
    evaluate check_80292d0d0b18_31 f = .opposed ↔ Opposed check_80292d0d0b18_31 f :=
  opposed_iff _ _
example : probes check_80292d0d0b18_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第七条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_8169b94bbb00_7 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_8169b94bbb00_7 (f : Key → Fact) :
    evaluate check_8169b94bbb00_7 f = .opposed ↔ Opposed check_8169b94bbb00_7 f :=
  opposed_iff _ _
example : probes check_8169b94bbb00_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第十四条（节选）　在供热设施保护范围内进行施工的，应当保证供热设施安全。
条件义务
-/
def check_8169b94bbb00_14 : Clause := .duty "在供热设施保护范围内进行施工的" "" "保证供热设施安全"
theorem rule_8169b94bbb00_14 (f : Key → Fact) :
    evaluate check_8169b94bbb00_14 f = .opposed ↔ Opposed check_8169b94bbb00_14 f :=
  opposed_iff _ _
example : probes check_8169b94bbb00_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第十五条（节选）　因工程建设确需改建、拆除、迁移供热设施的，施工单位应当与供热单位、产权单位协商确定方案后方可实施。
条件义务
-/
def check_8169b94bbb00_15 : Clause := .duty "因工程建设确需改建、拆除、迁移供热设施的" "施工单位" "与供热单位、产权单位协商确定方案后方可实施"
theorem rule_8169b94bbb00_15 (f : Key → Fact) :
    evaluate check_8169b94bbb00_15 f = .opposed ↔ Opposed check_8169b94bbb00_15 f :=
  opposed_iff _ _
example : probes check_8169b94bbb00_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第十九条（节选）　用户发生变更的，应当与供热单位办理合同变更手续。
条件义务
-/
def check_8169b94bbb00_19 : Clause := .duty "用户发生变更的" "" "与供热单位办理合同变更手续"
theorem rule_8169b94bbb00_19 (f : Key → Fact) :
    evaluate check_8169b94bbb00_19 f = .opposed ↔ Opposed check_8169b94bbb00_19 f :=
  opposed_iff _ _
example : probes check_8169b94bbb00_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第三十二条（节选）　供热单位对未达标温度没有异议的，应当及时采取改进措施。
条件义务
-/
def check_8169b94bbb00_32 : Clause := .duty "供热单位对未达标温度没有异议的" "" "及时采取改进措施"
theorem rule_8169b94bbb00_32 (f : Key → Fact) :
    evaluate check_8169b94bbb00_32 f = .opposed ↔ Opposed check_8169b94bbb00_32 f :=
  opposed_iff _ _
example : probes check_8169b94bbb00_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第十六条（节选）　运营企业合并、分立的，应当向交通运输主管部门申请终止其原有线路运营权。
条件义务
-/
def check_3b5b6e0a5ba0_16 : Clause := .duty "运营企业合并、分立的" "" "向交通运输主管部门申请终止其原有线路运营权"
theorem rule_3b5b6e0a5ba0_16 (f : Key → Fact) :
    evaluate check_3b5b6e0a5ba0_16 f = .opposed ↔ Opposed check_3b5b6e0a5ba0_16 f :=
  opposed_iff _ _
example : probes check_3b5b6e0a5ba0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第十五条（节选）　建筑物、构筑物设立分界的，应当选用透景、半透景围墙或者绿篱、花坛（池）、栅栏作为分界。
条件义务
-/
def check_f03b27fc5762_15 : Clause := .duty "建筑物、构筑物设立分界的" "" "选用透景、半透景围墙或者绿篱、花坛（池）、栅栏作为分界"
theorem rule_f03b27fc5762_15 (f : Key → Fact) :
    evaluate check_f03b27fc5762_15 f = .opposed ↔ Opposed check_f03b27fc5762_15 f :=
  opposed_iff _ _
example : probes check_f03b27fc5762_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二十条（节选）　车体缺损、污秽不洁、标志残缺不全以及货车无后挡板、罐装车无接漏器的，不得在市区内行驶。
条件禁止
-/
def check_f03b27fc5762_20 : Clause := .ban "车体缺损、污秽不洁、标志残缺不全以及货车无后挡板、罐装车无接漏器的" "" "在市区内行驶"
theorem rule_f03b27fc5762_20 (f : Key → Fact) :
    evaluate check_f03b27fc5762_20 f = .opposed ↔ Opposed check_f03b27fc5762_20 f :=
  opposed_iff _ _
example : probes check_f03b27fc5762_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二十三条（节选）　户外广告设施陈旧、破损、到期或者失去使用价值的，应当及时维修或者拆除。
条件义务
-/
def check_f03b27fc5762_23 : Clause := .duty "户外广告设施陈旧、破损、到期或者失去使用价值的" "" "及时维修或者拆除"
theorem rule_f03b27fc5762_23 (f : Key → Fact) :
    evaluate check_f03b27fc5762_23 f = .opposed ↔ Opposed check_f03b27fc5762_23 f :=
  opposed_iff _ _
example : probes check_f03b27fc5762_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二十六条（节选）　破损、陈旧、污秽、字迹残缺的，应当及时维修、更换或者拆除。
条件义务
-/
def check_f03b27fc5762_26 : Clause := .duty "破损、陈旧、污秽、字迹残缺的" "" "及时维修、更换或者拆除"
theorem rule_f03b27fc5762_26 (f : Key → Fact) :
    evaluate check_f03b27fc5762_26 f = .opposed ↔ Opposed check_f03b27fc5762_26 f :=
  opposed_iff _ _
example : probes check_f03b27fc5762_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二十七条（节选）　陈旧破损、画面污损、字体残缺和存在安全隐患的，应当及时维护、更新、加固或者更换。
条件义务
-/
def check_f03b27fc5762_27 : Clause := .duty "陈旧破损、画面污损、字体残缺和存在安全隐患的" "" "及时维护、更新、加固或者更换"
theorem rule_f03b27fc5762_27 (f : Key → Fact) :
    evaluate check_f03b27fc5762_27 f = .opposed ↔ Opposed check_f03b27fc5762_27 f :=
  opposed_iff _ _
example : probes check_f03b27fc5762_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第三十一条（节选）　景观灯饰的图案、文字、灯光显示不全或者设施污浊、腐蚀、陈旧、损坏的，应当及时清理、修复、更换。
条件义务
-/
def check_f03b27fc5762_31 : Clause := .duty "景观灯饰的图案、文字、灯光显示不全或者设施污浊、腐蚀、陈旧、损坏的" "" "及时清理、修复、更换"
theorem rule_f03b27fc5762_31 (f : Key → Fact) :
    evaluate check_f03b27fc5762_31 f = .opposed ↔ Opposed check_f03b27fc5762_31 f :=
  opposed_iff _ _
example : probes check_f03b27fc5762_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第十四条（节选）　确需拆迁环境卫生设施或者改变其使用性质的，必须经市城市环境卫生行政主管部门批准。
条件义务
-/
def check_06e405dce61d_14 : Clause := .duty "确需拆迁环境卫生设施或者改变其使用性质的" "" "经市城市环境卫生行政主管部门批准"
theorem rule_06e405dce61d_14 (f : Key → Fact) :
    evaluate check_06e405dce61d_14 f = .opposed ↔ Opposed check_06e405dce61d_14 f :=
  opposed_iff _ _
example : probes check_06e405dce61d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第五条（节选）　市城市绿化行政主管部门应当依据城市总体规划编制城市绿化规划、近期实施规划和年度计划，并组织实施。
并列义务
-/
def check_f6ee7d367eff_5 : Clause := .both "市城市绿化行政主管部门" "依据城市总体规划编制城市绿化规划、近期实施规划和年度计划" "组织实施"
theorem rule_f6ee7d367eff_5 (f : Key → Fact) :
    evaluate check_f6ee7d367eff_5 f = .opposed ↔ Opposed check_f6ee7d367eff_5 f :=
  opposed_iff _ _
example : probes check_f6ee7d367eff_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第十八条（节选）　电力、电讯等部门为维护管线安全需要修剪树木的，应当经所在区、县城市绿化行政管理部门同意。
条件义务
-/
def check_f6ee7d367eff_18 : Clause := .duty "电力、电讯等部门为维护管线安全需要修剪树木的" "" "经所在区、县城市绿化行政管理部门同意"
theorem rule_f6ee7d367eff_18 (f : Key → Fact) :
    evaluate check_f6ee7d367eff_18 f = .opposed ↔ Opposed check_f6ee7d367eff_18 f :=
  opposed_iff _ _
example : probes check_f6ee7d367eff_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十一条（节选）　城市道路建设工程未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_2a502540e6cd_11 : Clause := .ban "城市道路建设工程未经验收或者验收不合格的" "" "交付使用"
theorem rule_2a502540e6cd_11 (f : Key → Fact) :
    evaluate check_2a502540e6cd_11 f = .opposed ↔ Opposed check_2a502540e6cd_11 f :=
  opposed_iff _ _
example : probes check_2a502540e6cd_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第二十八条（节选）　在允许挖掘期间因工程建设需要挖掘城市道路的，应当于每年三月末前将本年度挖掘计划报城市道路管理行政部门统一安排。
条件义务
-/
def check_2a502540e6cd_28 : Clause := .duty "在允许挖掘期间因工程建设需要挖掘城市道路的" "" "于每年三月末前将本年度挖掘计划报城市道路管理行政部门统一安排"
theorem rule_2a502540e6cd_28 (f : Key → Fact) :
    evaluate check_2a502540e6cd_28 f = .opposed ↔ Opposed check_2a502540e6cd_28 f :=
  opposed_iff _ _
example : probes check_2a502540e6cd_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第十二条（节选）　取得道路运输经营许可的客运出租汽车经营者暂停营业的，应当在暂停营业前7日内报请批准其经营的道路运输管理机构批准。
条件义务
-/
def check_b84f5c8a54a7_12 : Clause := .duty "取得道路运输经营许可的客运出租汽车经营者暂停营业的" "" "在暂停营业前7日内报请批准其经营的道路运输管理机构批准"
theorem rule_b84f5c8a54a7_12 (f : Key → Fact) :
    evaluate check_b84f5c8a54a7_12 f = .opposed ↔ Opposed check_b84f5c8a54a7_12 f :=
  opposed_iff _ _
example : probes check_b84f5c8a54a7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十二条（节选）　经法定程序拆除或者改变居家养老服务设施用途的，建设单位应当按照不低于原有规模和标准优先原地重建或者就近建设、配置。
条件义务
-/
def check_2adb98857260_12 : Clause := .duty "经法定程序拆除或者改变居家养老服务设施用途的" "建设单位" "按照不低于原有规模和标准优先原地重建或者就近建设、配置"
theorem rule_2adb98857260_12 (f : Key → Fact) :
    evaluate check_2adb98857260_12 f = .opposed ↔ Opposed check_2adb98857260_12 f :=
  opposed_iff _ _
example : probes check_2adb98857260_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第十二条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_dab99ad0a425_12 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_dab99ad0a425_12 (f : Key → Fact) :
    evaluate check_dab99ad0a425_12 f = .opposed ↔ Opposed check_dab99ad0a425_12 f :=
  opposed_iff _ _
example : probes check_dab99ad0a425_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第十六条（节选）　排水户向排水管网及附属设施排放污水的，应当申请领取污水排入排水管网许可证。
条件义务
-/
def check_dab99ad0a425_16 : Clause := .duty "排水户向排水管网及附属设施排放污水的" "" "申请领取污水排入排水管网许可证"
theorem rule_dab99ad0a425_16 (f : Key → Fact) :
    evaluate check_dab99ad0a425_16 f = .opposed ↔ Opposed check_dab99ad0a425_16 f :=
  opposed_iff _ _
example : probes check_dab99ad0a425_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二十一条（节选）　排水户和个人直接或者间接向公共排水设施排放污水的，应当按照规定缴纳污水处理费。
条件义务
-/
def check_dab99ad0a425_21 : Clause := .duty "排水户和个人直接或者间接向公共排水设施排放污水的" "" "按照规定缴纳污水处理费"
theorem rule_dab99ad0a425_21 (f : Key → Fact) :
    evaluate check_dab99ad0a425_21 f = .opposed ↔ Opposed check_dab99ad0a425_21 f :=
  opposed_iff _ _
example : probes check_dab99ad0a425_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二十六条（节选）　单位、个人确需改动或者临时占用排水设施的，应当经排水主管部门批准。
条件义务
-/
def check_dab99ad0a425_26 : Clause := .duty "单位、个人确需改动或者临时占用排水设施的" "" "经排水主管部门批准"
theorem rule_dab99ad0a425_26 (f : Key → Fact) :
    evaluate check_dab99ad0a425_26 f = .opposed ↔ Opposed check_dab99ad0a425_26 f :=
  opposed_iff _ _
example : probes check_dab99ad0a425_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二十九条（节选）　污水处理运营单位应当委托第三方监测机构开展水质、水量的监测工作，并为监测设备、设施提供正常安全运行的条件。
并列义务
-/
def check_dab99ad0a425_29 : Clause := .both "污水处理运营单位" "委托第三方监测机构开展水质、水量的监测工作" "为监测设备、设施提供正常安全运行的条件"
theorem rule_dab99ad0a425_29 (f : Key → Fact) :
    evaluate check_dab99ad0a425_29 f = .opposed ↔ Opposed check_dab99ad0a425_29 f :=
  opposed_iff _ _
example : probes check_dab99ad0a425_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第三十三条（节选）　污水处理运营单位处理的污水连续三天自动监测系统验报不符合国家标准的，排水主管部门应当责令其限期整改。
条件义务
-/
def check_dab99ad0a425_33 : Clause := .duty "污水处理运营单位处理的污水连续三天自动监测系统验报不符合国家标准的" "排水主管部门" "责令其限期整改"
theorem rule_dab99ad0a425_33 (f : Key → Fact) :
    evaluate check_dab99ad0a425_33 f = .opposed ↔ Opposed check_dab99ad0a425_33 f :=
  opposed_iff _ _
example : probes check_dab99ad0a425_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第十九条（节选）　市、县（区）精神文明建设指导委员会办事机构应当定期对文明行为促进工作情况进行督查和社会调查，并向社会公开督查、调查情况。
并列义务
-/
def check_87b01219eacf_19 : Clause := .both "市、县（区）精神文明建设指导委员会办事机构" "定期对文明行为促进工作情况进行督查和社会调查" "向社会公开督查、调查情况"
theorem rule_87b01219eacf_19 (f : Key → Fact) :
    evaluate check_87b01219eacf_19 f = .opposed ↔ Opposed check_87b01219eacf_19 f :=
  opposed_iff _ _
example : probes check_87b01219eacf_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第二十条（节选）　对难以判明是否成年的，应当要求其出示身份证件。
条件义务
-/
def check_010531181eae_20 : Clause := .duty "对难以判明是否成年的" "" "要求其出示身份证件"
theorem rule_010531181eae_20 (f : Key → Fact) :
    evaluate check_010531181eae_20 f = .opposed ↔ Opposed check_010531181eae_20 f :=
  opposed_iff _ _
example : probes check_010531181eae_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第十六条（节选）　申请建设停车场的，应当按照建设工程基本建设程序依法办理有关审批手续。
条件义务
-/
def check_6ed75a1ca7b4_16 : Clause := .duty "申请建设停车场的" "" "按照建设工程基本建设程序依法办理有关审批手续"
theorem rule_6ed75a1ca7b4_16 (f : Key → Fact) :
    evaluate check_6ed75a1ca7b4_16 f = .opposed ↔ Opposed check_6ed75a1ca7b4_16 f :=
  opposed_iff _ _
example : probes check_6ed75a1ca7b4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第十五条（节选）　建设项目需要使用林地的，用地单位或者个人应当向林地所在地的县（区）林业主管部门提出申请。
条件义务
-/
def check_6de4a3562e15_15 : Clause := .duty "建设项目需要使用林地的" "用地单位或者个人" "向林地所在地的县（区）林业主管部门提出申请"
theorem rule_6de4a3562e15_15 (f : Key → Fact) :
    evaluate check_6de4a3562e15_15 f = .opposed ↔ Opposed check_6de4a3562e15_15 f :=
  opposed_iff _ _
example : probes check_6de4a3562e15_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第十七条（节选）　需要临时使用林地的，应当经县级以上人民政府林业主管部门批准。
条件义务
-/
def check_6de4a3562e15_17 : Clause := .duty "需要临时使用林地的" "" "经县级以上人民政府林业主管部门批准"
theorem rule_6de4a3562e15_17 (f : Key → Fact) :
    evaluate check_6de4a3562e15_17 f = .opposed ↔ Opposed check_6de4a3562e15_17 f :=
  opposed_iff _ _
example : probes check_6de4a3562e15_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第八条（节选）　实行土葬的，应当在指定区域内安葬。
条件义务
-/
def check_7540a8dd8169_8 : Clause := .duty "实行土葬的" "" "在指定区域内安葬"
theorem rule_7540a8dd8169_8 (f : Key → Fact) :
    evaluate check_7540a8dd8169_8 f = .opposed ↔ Opposed check_7540a8dd8169_8 f :=
  opposed_iff _ _
example : probes check_7540a8dd8169_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十一条（节选）　因特殊原因确需运回原籍的，必须经当地民政部门批准。
条件义务
-/
def check_7540a8dd8169_11 : Clause := .duty "因特殊原因确需运回原籍的" "" "经当地民政部门批准"
theorem rule_7540a8dd8169_11 (f : Key → Fact) :
    evaluate check_7540a8dd8169_11 f = .opposed ↔ Opposed check_7540a8dd8169_11 f :=
  opposed_iff _ _
example : probes check_7540a8dd8169_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十五条（节选）　信教群众办丧事作道场的，必须在政府批准开放的指定宗教活动场所内进行。
条件义务
-/
def check_7540a8dd8169_15 : Clause := .duty "信教群众办丧事作道场的" "" "在政府批准开放的指定宗教活动场所内进行"
theorem rule_7540a8dd8169_15 (f : Key → Fact) :
    evaluate check_7540a8dd8169_15 f = .opposed ↔ Opposed check_7540a8dd8169_15 f :=
  opposed_iff _ _
example : probes check_7540a8dd8169_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第十一条（节选）　占地面积在三万平方米以上或者挖填土石方总量在三万立方米以上的，应当编制水土保持方案报告书。
条件义务
-/
def check_6a6006ead327_11 : Clause := .duty "占地面积在三万平方米以上或者挖填土石方总量在三万立方米以上的" "" "编制水土保持方案报告书"
theorem rule_6a6006ead327_11 (f : Key → Fact) :
    evaluate check_6a6006ead327_11 f = .opposed ↔ Opposed check_6a6006ead327_11 f :=
  opposed_iff _ _
example : probes check_6a6006ead327_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二十条（节选）　已经开垦种植和建设的，应当按照国家有关规定逐步退耕还林还草。
条件义务
-/
def check_6a6006ead327_20 : Clause := .duty "已经开垦种植和建设的" "" "按照国家有关规定逐步退耕还林还草"
theorem rule_6a6006ead327_20 (f : Key → Fact) :
    evaluate check_6a6006ead327_20 f = .opposed ↔ Opposed check_6a6006ead327_20 f :=
  opposed_iff _ _
example : probes check_6a6006ead327_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第十五条（节选）　水行政主管部门应当对涉及堤防安全的新建工程设施进行监督、检查，并参加验收。
并列义务
-/
def check_7bc2d5dfc859_15 : Clause := .both "水行政主管部门" "对涉及堤防安全的新建工程设施进行监督、检查" "参加验收"
theorem rule_7bc2d5dfc859_15 (f : Key → Fact) :
    evaluate check_7bc2d5dfc859_15 f = .opposed ↔ Opposed check_7bc2d5dfc859_15 f :=
  opposed_iff _ _
example : probes check_7bc2d5dfc859_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第二十三条（节选）　确需利用堤顶或者戗台兼做公路的，必须经上级河道管理部门批准。
条件义务
-/
def check_7bc2d5dfc859_23 : Clause := .duty "确需利用堤顶或者戗台兼做公路的" "" "经上级河道管理部门批准"
theorem rule_7bc2d5dfc859_23 (f : Key → Fact) :
    evaluate check_7bc2d5dfc859_23 f = .opposed ↔ Opposed check_7bc2d5dfc859_23 f :=
  opposed_iff _ _
example : probes check_7bc2d5dfc859_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四十九条（节选）　物业费收费标准调整的，应当由业主大会决定并在物业管理区域内公示。
条件义务
-/
def check_59f22f234ef8_49 : Clause := .duty "物业费收费标准调整的" "" "由业主大会决定并在物业管理区域内公示"
theorem rule_59f22f234ef8_49 (f : Key → Fact) :
    evaluate check_59f22f234ef8_49 f = .opposed ↔ Opposed check_59f22f234ef8_49 f :=
  opposed_iff _ _
example : probes check_59f22f234ef8_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第五十三条（节选）　业主逾期不支付物业费的，业主委员会应当配合物业服务人督促其支付。
条件义务
-/
def check_59f22f234ef8_53 : Clause := .duty "业主逾期不支付物业费的" "业主委员会" "配合物业服务人督促其支付"
theorem rule_59f22f234ef8_53 (f : Key → Fact) :
    evaluate check_59f22f234ef8_53 f = .opposed ↔ Opposed check_59f22f234ef8_53 f :=
  opposed_iff _ _
example : probes check_59f22f234ef8_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第六十条（节选）　业主、物业使用人对机动车辆有保管要求的，应当与物业服务人另行约定。
条件义务
-/
def check_59f22f234ef8_60 : Clause := .duty "业主、物业使用人对机动车辆有保管要求的" "" "与物业服务人另行约定"
theorem rule_59f22f234ef8_60 (f : Key → Fact) :
    evaluate check_59f22f234ef8_60 f = .opposed ↔ Opposed check_59f22f234ef8_60 f :=
  opposed_iff _ _
example : probes check_59f22f234ef8_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第六十二条（节选）　供水、供电、供气、供热、通信、有线电视等专业经营单位应当向最终用户收取费用，并依法承担相关管线、线路和设施设备等的维修、运行、养护责任。
并列义务
-/
def check_59f22f234ef8_62 : Clause := .both "供水、供电、供气、供热、通信、有线电视等专业经营单位" "向最终用户收取费用" "依法承担相关管线、线路和设施设备等的维修、运行、养护责任"
theorem rule_59f22f234ef8_62 (f : Key → Fact) :
    evaluate check_59f22f234ef8_62 f = .opposed ↔ Opposed check_59f22f234ef8_62 f :=
  opposed_iff _ _
example : probes check_59f22f234ef8_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第十八条（节选）　青少年组织、学校应当对青少年进行维护老年人合法权益的法制教育和敬老、养老、助老的道德教育，并组织参加为老年人服务的相关活动。
并列义务
-/
def check_1d737ae02982_18 : Clause := .both "青少年组织、学校" "对青少年进行维护老年人合法权益的法制教育和敬老、养老、助老的道德教育" "组织参加为老年人服务的相关活动"
theorem rule_1d737ae02982_18 (f : Key → Fact) :
    evaluate check_1d737ae02982_18 f = .opposed ↔ Opposed check_1d737ae02982_18 f :=
  opposed_iff _ _
example : probes check_1d737ae02982_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第三十四条（节选）　尚未达到国家规定能耗标准的，应当按照规定进行节能改造或者更新。
条件义务
-/
def check_8cf206011961_34 : Clause := .duty "尚未达到国家规定能耗标准的" "" "按照规定进行节能改造或者更新"
theorem rule_8cf206011961_34 (f : Key → Fact) :
    evaluate check_8cf206011961_34 f = .opposed ↔ Opposed check_8cf206011961_34 f :=
  opposed_iff _ _
example : probes check_8cf206011961_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
