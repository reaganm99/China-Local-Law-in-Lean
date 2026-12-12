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

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十二条（节选）　未经依法批准，不得将校舍、场地和教育教学设施设备转让、出租或者改变用途。
批准或同意等前提
-/
def check_ff0a24b463c4_32 : Clause := .ban "未经依法批准" "" "将校舍、场地和教育教学设施设备转让、出租或者改变用途"
theorem rule_ff0a24b463c4_32 (f : Key → Fact) :
    evaluate check_ff0a24b463c4_32 f = .opposed ↔ Opposed check_ff0a24b463c4_32 f :=
  opposed_iff _ _
example : probes check_ff0a24b463c4_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十三条（节选）　城乡规划行政部门在办理学校周边建设工程规划许可证时，应当征求学校意见。
阶段义务
-/
def check_ff0a24b463c4_33 : Clause := .duty "城乡规划行政部门在办理学校周边建设工程规划许可证时" "" "征求学校意见"
theorem rule_ff0a24b463c4_33 (f : Key → Fact) :
    evaluate check_ff0a24b463c4_33 f = .opposed ↔ Opposed check_ff0a24b463c4_33 f :=
  opposed_iff _ _
example : probes check_ff0a24b463c4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第四条（节选）　乡镇人民政府对重大事项作出决策前，应当向本级人民代表大会报告。
阶段义务
-/
def check_520d7301fdcd_4 : Clause := .duty "乡镇人民政府对重大事项作出决策前" "" "向本级人民代表大会报告"
theorem rule_520d7301fdcd_4 (f : Key → Fact) :
    evaluate check_520d7301fdcd_4 f = .opposed ↔ Opposed check_520d7301fdcd_4 f :=
  opposed_iff _ _
example : probes check_520d7301fdcd_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第二十条（节选）　有关部门在收取交通建设相关费用时，应当出具法律、法规、规章依据和国家或者省级物价财政部门核定的征收标准。
阶段义务
-/
def check_23f9fa0dddb8_20 : Clause := .duty "有关部门在收取交通建设相关费用时" "" "出具法律、法规、规章依据和国家或者省级物价财政部门核定的征收标准"
theorem rule_23f9fa0dddb8_20 (f : Key → Fact) :
    evaluate check_23f9fa0dddb8_20 f = .opposed ↔ Opposed check_23f9fa0dddb8_20 f :=
  opposed_iff _ _
example : probes check_23f9fa0dddb8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十六条（节选）　承办单位在代表建议、批评和意见全部办结后，应当及时向省人民代表大会常务委员会工作机构报告办理工作情况。
阶段义务
-/
def check_b3036c6a0651_26 : Clause := .duty "承办单位在代表建议、批评和意见全部办结后" "" "及时向省人民代表大会常务委员会工作机构报告办理工作情况"
theorem rule_b3036c6a0651_26 (f : Key → Fact) :
    evaluate check_b3036c6a0651_26 f = .opposed ↔ Opposed check_b3036c6a0651_26 f :=
  opposed_iff _ _
example : probes check_b3036c6a0651_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第十六条（节选）　省人民政府编制立法计划时，应当加强与省人民代表大会常务委员会立法计划的衔接。
阶段义务
-/
def check_52bf21deac90_16 : Clause := .duty "省人民政府编制立法计划时" "" "加强与省人民代表大会常务委员会立法计划的衔接"
theorem rule_52bf21deac90_16 (f : Key → Fact) :
    evaluate check_52bf21deac90_16 f = .opposed ↔ Opposed check_52bf21deac90_16 f :=
  opposed_iff _ _
example : probes check_52bf21deac90_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四十一条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_52bf21deac90_41 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_52bf21deac90_41 (f : Key → Fact) :
    evaluate check_52bf21deac90_41 f = .opposed ↔ Opposed check_52bf21deac90_41 f :=
  opposed_iff _ _
example : probes check_52bf21deac90_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第七条（节选）　在省人民代表大会举行会议前，常务委员会应当组织代表通过视察或者其他方式听取原选举单位和人民群众的意见。
阶段义务
-/
def check_84590a6880d3_7 : Clause := .duty "在省人民代表大会举行会议前" "常务委员会" "组织代表通过视察或者其他方式听取原选举单位和人民群众的意见"
theorem rule_84590a6880d3_7 (f : Key → Fact) :
    evaluate check_84590a6880d3_7 f = .opposed ↔ Opposed check_84590a6880d3_7 f :=
  opposed_iff _ _
example : probes check_84590a6880d3_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十四条（节选）　审议工作报告时，报告机关应当派有关负责人听取意见。
阶段义务
-/
def check_84590a6880d3_34 : Clause := .duty "审议工作报告时" "报告机关" "派有关负责人听取意见"
theorem rule_84590a6880d3_34 (f : Key → Fact) :
    evaluate check_84590a6880d3_34 f = .opposed ↔ Opposed check_84590a6880d3_34 f :=
  opposed_iff _ _
example : probes check_84590a6880d3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第三十八条（节选）　举报、投诉事项办结后，应当及时将办理结果告知举报、投诉者。
阶段义务
-/
def check_6de1381e0511_38 : Clause := .duty "举报、投诉事项办结后" "" "及时将办理结果告知举报、投诉者"
theorem rule_6de1381e0511_38 (f : Key → Fact) :
    evaluate check_6de1381e0511_38 f = .opposed ↔ Opposed check_6de1381e0511_38 f :=
  opposed_iff _ _
example : probes check_6de1381e0511_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第二十二条（节选）　未经履行出资人职责的机构同意，国有独资企业、国有独资公司的董事、高级管理人员不得在其他企业兼职。
批准或同意等前提
-/
def check_1607f82761db_22 : Clause := .ban "未经履行出资人职责的机构同意" "国有独资企业、国有独资公司的董事、高级管理人员" "在其他企业兼职"
theorem rule_1607f82761db_22 (f : Key → Fact) :
    evaluate check_1607f82761db_22 f = .opposed ↔ Opposed check_1607f82761db_22 f :=
  opposed_iff _ _
example : probes check_1607f82761db_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二十一条（节选）　举报、投诉事项办结后，有关行政机关应当将办理结果以书面或者口头方式告知举报、投诉者。
阶段义务
-/
def check_26ab622a738a_21 : Clause := .duty "举报、投诉事项办结后" "有关行政机关" "将办理结果以书面或者口头方式告知举报、投诉者"
theorem rule_26ab622a738a_21 (f : Key → Fact) :
    evaluate check_26ab622a738a_21 f = .opposed ↔ Opposed check_26ab622a738a_21 f :=
  opposed_iff _ _
example : probes check_26ab622a738a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第十六条（节选）　县级以上人民政府建设规划主管部门审查居民住宅区工程建设设计方案时，应当同步审查该居民住宅区公共文化设施的建设设计方案。
阶段义务
-/
def check_944564c8d6fe_16 : Clause := .duty "县级以上人民政府建设规划主管部门审查居民住宅区工程建设设计方案时" "" "同步审查该居民住宅区公共文化设施的建设设计方案"
theorem rule_944564c8d6fe_16 (f : Key → Fact) :
    evaluate check_944564c8d6fe_16 f = .opposed ↔ Opposed check_944564c8d6fe_16 f :=
  opposed_iff _ _
example : probes check_944564c8d6fe_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第三十一条（节选）　货运车辆途经超限检测站点和收费公路入口处时，应当按照执法人员的引导接受检测。
阶段义务
-/
def check_90ef4a6a5fc5_31 : Clause := .duty "货运车辆途经超限检测站点和收费公路入口处时" "" "按照执法人员的引导接受检测"
theorem rule_90ef4a6a5fc5_31 (f : Key → Fact) :
    evaluate check_90ef4a6a5fc5_31 f = .opposed ↔ Opposed check_90ef4a6a5fc5_31 f :=
  opposed_iff _ _
example : probes check_90ef4a6a5fc5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第十一条（节选）　县级以上人民政府自然资源部门在提出居住用地规划条件时，应当明确配套建设养老服务设施要求。
阶段义务
-/
def check_1fe3565e0c3c_11 : Clause := .duty "县级以上人民政府自然资源部门在提出居住用地规划条件时" "" "明确配套建设养老服务设施要求"
theorem rule_1fe3565e0c3c_11 (f : Key → Fact) :
    evaluate check_1fe3565e0c3c_11 f = .opposed ↔ Opposed check_1fe3565e0c3c_11 f :=
  opposed_iff _ _
example : probes check_1fe3565e0c3c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二十八条（节选）　发生重大、特大农机事故时，农机监理机构应当及时报告当地人民政府及有关部门。
阶段义务
-/
def check_8b7b746f2e6a_28 : Clause := .duty "发生重大、特大农机事故时" "农机监理机构" "及时报告当地人民政府及有关部门"
theorem rule_8b7b746f2e6a_28 (f : Key → Fact) :
    evaluate check_8b7b746f2e6a_28 f = .opposed ↔ Opposed check_8b7b746f2e6a_28 f :=
  opposed_iff _ _
example : probes check_8b7b746f2e6a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二十九条（节选）　处理完毕后，应当及时将所扣证件归还当事人。
阶段义务
-/
def check_8b7b746f2e6a_29 : Clause := .duty "处理完毕后" "" "及时将所扣证件归还当事人"
theorem rule_8b7b746f2e6a_29 (f : Key → Fact) :
    evaluate check_8b7b746f2e6a_29 f = .opposed ↔ Opposed check_8b7b746f2e6a_29 f :=
  opposed_iff _ _
example : probes check_8b7b746f2e6a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第二十二条（节选）　农村公路养护单位、组织或者个人在进行养护作业时，应当设置必要的交通安全设施与安全警示标志。
阶段义务
-/
def check_d1ff492bedb4_22 : Clause := .duty "农村公路养护单位、组织或者个人在进行养护作业时" "" "设置必要的交通安全设施与安全警示标志"
theorem rule_d1ff492bedb4_22 (f : Key → Fact) :
    evaluate check_d1ff492bedb4_22 f = .opposed ↔ Opposed check_d1ff492bedb4_22 f :=
  opposed_iff _ _
example : probes check_d1ff492bedb4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第二十三条（节选）　因严重自然灾害致使农村公路中断或者严重损坏时，县级、乡（镇）人民政府和村民委员会应当及时组织修复。
阶段义务
-/
def check_d1ff492bedb4_23 : Clause := .duty "因严重自然灾害致使农村公路中断或者严重损坏时" "县级、乡（镇）人民政府和村民委员会" "及时组织修复"
theorem rule_d1ff492bedb4_23 (f : Key → Fact) :
    evaluate check_d1ff492bedb4_23 f = .opposed ↔ Opposed check_d1ff492bedb4_23 f :=
  opposed_iff _ _
example : probes check_d1ff492bedb4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十七条（节选）　扶贫项目建设完成后，项目审批部门应当组织项目验收。
阶段义务
-/
def check_26c40f5c1c83_37 : Clause := .duty "扶贫项目建设完成后" "项目审批部门" "组织项目验收"
theorem rule_26c40f5c1c83_37 (f : Key → Fact) :
    evaluate check_26c40f5c1c83_37 f = .opposed ↔ Opposed check_26c40f5c1c83_37 f :=
  opposed_iff _ _
example : probes check_26c40f5c1c83_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十一条（节选）　筹资筹劳方案通过后，应当由乡（镇）人民政府负责农民负担监督管理工作的机构报县级农民负担主管部门审核后实施。
阶段义务
-/
def check_b9f8042eab38_11 : Clause := .duty "筹资筹劳方案通过后" "" "由乡（镇）人民政府负责农民负担监督管理工作的机构报县级农民负担主管部门审核后实施"
theorem rule_b9f8042eab38_11 (f : Key → Fact) :
    evaluate check_b9f8042eab38_11 f = .opposed ↔ Opposed check_b9f8042eab38_11 f :=
  opposed_iff _ _
example : probes check_b9f8042eab38_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第二十八条（节选）　司法鉴定机构受理鉴定委托后，应当指派本机构具有该鉴定事项执业资格的司法鉴定人进行鉴定。
阶段义务
-/
def check_8d9affa2c75a_28 : Clause := .duty "司法鉴定机构受理鉴定委托后" "" "指派本机构具有该鉴定事项执业资格的司法鉴定人进行鉴定"
theorem rule_8d9affa2c75a_28 (f : Key → Fact) :
    evaluate check_8d9affa2c75a_28 f = .opposed ↔ Opposed check_8d9affa2c75a_28 f :=
  opposed_iff _ _
example : probes check_8d9affa2c75a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第十条（节选）　补选出上一级人民代表大会代表之后，县级以上地方各级人民代表大会常务委员会应当向上一级人民代表大会常务委员会报送有关补选的文件材料。
阶段义务
-/
def check_c3099b1ff433_10 : Clause := .duty "补选出上一级人民代表大会代表之后" "县级以上地方各级人民代表大会常务委员会" "向上一级人民代表大会常务委员会报送有关补选的文件材料"
theorem rule_c3099b1ff433_10 (f : Key → Fact) :
    evaluate check_c3099b1ff433_10 f = .opposed ↔ Opposed check_c3099b1ff433_10 f :=
  opposed_iff _ _
example : probes check_c3099b1ff433_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十四条（节选）　人大常委会举行会议前，应当将人事任免议案印发人大常委会组成人员。
阶段义务
-/
def check_6d0701d9bc1f_34 : Clause := .duty "人大常委会举行会议前" "" "将人事任免议案印发人大常委会组成人员"
theorem rule_6d0701d9bc1f_34 (f : Key → Fact) :
    evaluate check_6d0701d9bc1f_34 f = .opposed ↔ Opposed check_6d0701d9bc1f_34 f :=
  opposed_iff _ _
example : probes check_6d0701d9bc1f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第三十五条（节选）　审查要求或者审查建议办理结束后，备案审查工作机构应当将办理结果向提出审查要求的国家机关或者审查建议提出人进行反馈。
阶段义务
-/
def check_062169a98956_35 : Clause := .duty "审查要求或者审查建议办理结束后" "备案审查工作机构" "将办理结果向提出审查要求的国家机关或者审查建议提出人进行反馈"
theorem rule_062169a98956_35 (f : Key → Fact) :
    evaluate check_062169a98956_35 f = .opposed ↔ Opposed check_062169a98956_35 f :=
  opposed_iff _ _
example : probes check_062169a98956_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第四条（节选）　市场监督管理部门和其他有关行政主管部门为社会提供服务时，不得泄露国家秘密、商业秘密和个人隐私。
阶段禁止
-/
def check_9334f90994ee_4 : Clause := .ban "市场监督管理部门和其他有关行政主管部门为社会提供服务时" "" "泄露国家秘密、商业秘密和个人隐私"
theorem rule_9334f90994ee_4 (f : Key → Fact) :
    evaluate check_9334f90994ee_4 f = .opposed ↔ Opposed check_9334f90994ee_4 f :=
  opposed_iff _ _
example : probes check_9334f90994ee_4 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第三十四条（节选）　土壤污染控制、修复活动完成后，应当按照国家规定进行评估、评审。
阶段义务
-/
def check_b306c911ce54_34 : Clause := .duty "土壤污染控制、修复活动完成后" "" "按照国家规定进行评估、评审"
theorem rule_b306c911ce54_34 (f : Key → Fact) :
    evaluate check_b306c911ce54_34 f = .opposed ↔ Opposed check_b306c911ce54_34 f :=
  opposed_iff _ _
example : probes check_b306c911ce54_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十二条（节选）　市（县）人民政府在编制市（县）域城镇体系规划时，应当提出市（县）域村庄布局的指导意见。
阶段义务
-/
def check_8182a9dcd187_12 : Clause := .duty "市（县）人民政府在编制市（县）域城镇体系规划时" "" "提出市（县）域村庄布局的指导意见"
theorem rule_8182a9dcd187_12 (f : Key → Fact) :
    evaluate check_8182a9dcd187_12 f = .opposed ↔ Opposed check_8182a9dcd187_12 f :=
  opposed_iff _ _
example : probes check_8182a9dcd187_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十四条（节选）　村庄规划报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_8182a9dcd187_14 : Clause := .duty "村庄规划报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_8182a9dcd187_14 (f : Key → Fact) :
    evaluate check_8182a9dcd187_14 f = .opposed ↔ Opposed check_8182a9dcd187_14 f :=
  opposed_iff _ _
example : probes check_8182a9dcd187_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第二十一条（节选）　编制地质灾害易发区的城乡规划时，应当组织进行地质灾害危险性评估。
阶段义务
-/
def check_8182a9dcd187_21 : Clause := .duty "编制地质灾害易发区的城乡规划时" "" "组织进行地质灾害危险性评估"
theorem rule_8182a9dcd187_21 (f : Key → Fact) :
    evaluate check_8182a9dcd187_21 f = .opposed ↔ Opposed check_8182a9dcd187_21 f :=
  opposed_iff _ _
example : probes check_8182a9dcd187_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第二十三条（节选）　城乡规划及单独编制的各类专项规划和重要地段的建设工程设计方案批准前，审批机关应当组织专家和有关部门进行审查。
阶段义务
-/
def check_8182a9dcd187_23 : Clause := .duty "城乡规划及单独编制的各类专项规划和重要地段的建设工程设计方案批准前" "审批机关" "组织专家和有关部门进行审查"
theorem rule_8182a9dcd187_23 (f : Key → Fact) :
    evaluate check_8182a9dcd187_23 f = .opposed ↔ Opposed check_8182a9dcd187_23 f :=
  opposed_iff _ _
example : probes check_8182a9dcd187_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第二十八条（节选）　城乡规划修改后，应当依照原审批程序报批。
阶段义务
-/
def check_8182a9dcd187_28 : Clause := .duty "城乡规划修改后" "" "依照原审批程序报批"
theorem rule_8182a9dcd187_28 (f : Key → Fact) :
    evaluate check_8182a9dcd187_28 f = .opposed ↔ Opposed check_8182a9dcd187_28 f :=
  opposed_iff _ _
example : probes check_8182a9dcd187_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第四十二条（节选）　城乡规划主管部门在建设工程竣工验收前，应当对建设工程是否符合规划条件予以核实。
阶段义务
-/
def check_8182a9dcd187_42 : Clause := .duty "城乡规划主管部门在建设工程竣工验收前" "" "对建设工程是否符合规划条件予以核实"
theorem rule_8182a9dcd187_42 (f : Key → Fact) :
    evaluate check_8182a9dcd187_42 f = .opposed ↔ Opposed check_8182a9dcd187_42 f :=
  opposed_iff _ _
example : probes check_8182a9dcd187_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第十六条（节选）　城镇供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等有关部门。
阶段义务
-/
def check_8d89cff50cae_16 : Clause := .duty "城镇供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等有关部门"
theorem rule_8d89cff50cae_16 (f : Key → Fact) :
    evaluate check_8d89cff50cae_16 f = .opposed ↔ Opposed check_8d89cff50cae_16 f :=
  opposed_iff _ _
example : probes check_8d89cff50cae_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十一条（节选）　出现可能影响学校安全的自然灾害、事故灾难、公共卫生事件和社会安全事件风险时，县级以上人民政府应当及时通知学校采取停课、暂避、疏散、管控以及其他必要措施。
阶段义务
-/
def check_baff3bd55a11_41 : Clause := .duty "出现可能影响学校安全的自然灾害、事故灾难、公共卫生事件和社会安全事件风险时" "县级以上人民政府" "及时通知学校采取停课、暂避、疏散、管控以及其他必要措施"
theorem rule_baff3bd55a11_41 (f : Key → Fact) :
    evaluate check_baff3bd55a11_41 f = .opposed ↔ Opposed check_baff3bd55a11_41 f :=
  opposed_iff _ _
example : probes check_baff3bd55a11_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第五十九条（节选）　相关部门和社会公共管理平台接到生产安全事故报告后，应当立即转报应急管理部门。
阶段义务
-/
def check_aada10e7d458_59 : Clause := .duty "相关部门和社会公共管理平台接到生产安全事故报告后" "" "立即转报应急管理部门"
theorem rule_aada10e7d458_59 (f : Key → Fact) :
    evaluate check_aada10e7d458_59 f = .opposed ↔ Opposed check_aada10e7d458_59 f :=
  opposed_iff _ _
example : probes check_aada10e7d458_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十八条（节选）　涉及宗教团体、宗教院校、宗教活动场所不动产权属变更或者转移时，不动产登记机构应当征求同级宗教事务部门的意见。
阶段义务
-/
def check_eb60720ae008_48 : Clause := .duty "涉及宗教团体、宗教院校、宗教活动场所不动产权属变更或者转移时" "不动产登记机构" "征求同级宗教事务部门的意见"
theorem rule_eb60720ae008_48 (f : Key → Fact) :
    evaluate check_eb60720ae008_48 f = .opposed ↔ Opposed check_eb60720ae008_48 f :=
  opposed_iff _ _
example : probes check_eb60720ae008_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第十九条（节选）　未经人民防空主管部门批准，不得擅自拆除和迁移人民防空警报设施。
批准或同意等前提
-/
def check_fdfd2162f3a1_19 : Clause := .ban "未经人民防空主管部门批准" "" "擅自拆除和迁移人民防空警报设施"
theorem rule_fdfd2162f3a1_19 (f : Key → Fact) :
    evaluate check_fdfd2162f3a1_19 f = .opposed ↔ Opposed check_fdfd2162f3a1_19 f :=
  opposed_iff _ _
example : probes check_fdfd2162f3a1_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十四条（节选）　单位负责人或其授权的人员在签署经济业务处理意见时，必须签署明确意见。
阶段义务
-/
def check_b2205d435db5_14 : Clause := .duty "单位负责人或其授权的人员在签署经济业务处理意见时" "" "签署明确意见"
theorem rule_b2205d435db5_14 (f : Key → Fact) :
    evaluate check_b2205d435db5_14 f = .opposed ↔ Opposed check_b2205d435db5_14 f :=
  opposed_iff _ _
example : probes check_b2205d435db5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第五十六条（节选）　少数民族代表执行代表职务时，有关部门和单位应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_8ce4bcdbcd26_56 : Clause := .duty "少数民族代表执行代表职务时" "有关部门和单位" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_8ce4bcdbcd26_56 (f : Key → Fact) :
    evaluate check_8ce4bcdbcd26_56 f = .opposed ↔ Opposed check_8ce4bcdbcd26_56 f :=
  opposed_iff _ _
example : probes check_8ce4bcdbcd26_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十条（节选）　经济运行出现重大变化时，人民政府应当及时向常务委员会报告。
阶段义务
-/
def check_7398f4c8ec8c_20 : Clause := .duty "经济运行出现重大变化时" "人民政府" "及时向常务委员会报告"
theorem rule_7398f4c8ec8c_20 (f : Key → Fact) :
    evaluate check_7398f4c8ec8c_20 f = .opposed ↔ Opposed check_7398f4c8ec8c_20 f :=
  opposed_iff _ _
example : probes check_7398f4c8ec8c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十六条（节选）　全国人民代表大会常务委员会和省人民代表大会常务委员会委托下一级人民代表大会常务委员会进行执法检查时，受委托的常务委员会应当分别邀请当地的全国人民代表大会代表或者省人民代表大会代表参加。
阶段义务
-/
def check_7398f4c8ec8c_26 : Clause := .duty "全国人民代表大会常务委员会和省人民代表大会常务委员会委托下一级人民代表大会常务委员会进行执法检查时" "受委托的常务委员会" "分别邀请当地的全国人民代表大会代表或者省人民代表大会代表参加"
theorem rule_7398f4c8ec8c_26 (f : Key → Fact) :
    evaluate check_7398f4c8ec8c_26 f = .opposed ↔ Opposed check_7398f4c8ec8c_26 f :=
  opposed_iff _ _
example : probes check_7398f4c8ec8c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门对公路干线、铁路、机场、港口、码头和能源基地等重要建设项目进行立项和布局时，应当按要求兼顾国防动员需要。
阶段义务
-/
def check_34a2ba448c9c_33 : Clause := .duty "县级以上人民政府及其有关部门对公路干线、铁路、机场、港口、码头和能源基地等重要建设项目进行立项和布局时" "" "按要求兼顾国防动员需要"
theorem rule_34a2ba448c9c_33 (f : Key → Fact) :
    evaluate check_34a2ba448c9c_33 f = .opposed ↔ Opposed check_34a2ba448c9c_33 f :=
  opposed_iff _ _
example : probes check_34a2ba448c9c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第三十四条（节选）　列入目录的建设项目审批、核准和重要产品设计定型时，县级以上人民政府有关部门应当按照规定征求军事机关和本级国防动员委员会相关专业办公室的意见。
阶段义务
-/
def check_34a2ba448c9c_34 : Clause := .duty "列入目录的建设项目审批、核准和重要产品设计定型时" "县级以上人民政府有关部门" "按照规定征求军事机关和本级国防动员委员会相关专业办公室的意见"
theorem rule_34a2ba448c9c_34 (f : Key → Fact) :
    evaluate check_34a2ba448c9c_34 f = .opposed ↔ Opposed check_34a2ba448c9c_34 f :=
  opposed_iff _ _
example : probes check_34a2ba448c9c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四十一条（节选）　按规定将被征用的民用资源交付使用单位时，应当办理交接手续。
阶段义务
-/
def check_34a2ba448c9c_41 : Clause := .duty "按规定将被征用的民用资源交付使用单位时" "" "办理交接手续"
theorem rule_34a2ba448c9c_41 (f : Key → Fact) :
    evaluate check_34a2ba448c9c_41 f = .opposed ↔ Opposed check_34a2ba448c9c_41 f :=
  opposed_iff _ _
example : probes check_34a2ba448c9c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第二十六条（节选）　抵押权人处分抵押物前，应当书面通知抵押人。
阶段义务
-/
def check_fda55aeaff0f_26 : Clause := .duty "抵押权人处分抵押物前" "" "书面通知抵押人"
theorem rule_fda55aeaff0f_26 (f : Key → Fact) :
    evaluate check_fda55aeaff0f_26 f = .opposed ↔ Opposed check_fda55aeaff0f_26 f :=
  opposed_iff _ _
example : probes check_fda55aeaff0f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第三十七条（节选）　用人单位制定或者修改涉及女职工工资福利、考评考核、劳动安全卫生、社会保障等事项的规章制度或者规定时，应当依法征求本单位妇女组织、女职工代表的意见。
阶段义务
-/
def check_404c86af48be_37 : Clause := .duty "用人单位制定或者修改涉及女职工工资福利、考评考核、劳动安全卫生、社会保障等事项的规章制度或者规定时" "" "依法征求本单位妇女组织、女职工代表的意见"
theorem rule_404c86af48be_37 (f : Key → Fact) :
    evaluate check_404c86af48be_37 f = .opposed ↔ Opposed check_404c86af48be_37 f :=
  opposed_iff _ _
example : probes check_404c86af48be_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十七条（节选）　租赁合同终止时，承租人应当将房屋退还给出租人。
阶段义务
-/
def check_51376753f2ce_17 : Clause := .duty "租赁合同终止时" "承租人" "将房屋退还给出租人"
theorem rule_51376753f2ce_17 (f : Key → Fact) :
    evaluate check_51376753f2ce_17 f = .opposed ↔ Opposed check_51376753f2ce_17 f :=
  opposed_iff _ _
example : probes check_51376753f2ce_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十条（节选）　未经国务院文物行政部门或者省文物行政部门批准，任何单位或者个人不得调取国有文物收藏单位馆藏文物。
批准或同意等前提
-/
def check_803b2cd5f430_20 : Clause := .ban "未经国务院文物行政部门或者省文物行政部门批准" "任何单位或者个人" "调取国有文物收藏单位馆藏文物"
theorem rule_803b2cd5f430_20 (f : Key → Fact) :
    evaluate check_803b2cd5f430_20 f = .opposed ↔ Opposed check_803b2cd5f430_20 f :=
  opposed_iff _ _
example : probes check_803b2cd5f430_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第四十二条（节选）　社会调查员在开展调查过程中，不得披露被调查未成年人的有关信息和资料。
阶段禁止
-/
def check_e363feb4d1f9_42 : Clause := .ban "社会调查员在开展调查过程中" "" "披露被调查未成年人的有关信息和资料"
theorem rule_e363feb4d1f9_42 (f : Key → Fact) :
    evaluate check_e363feb4d1f9_42 f = .opposed ↔ Opposed check_e363feb4d1f9_42 f :=
  opposed_iff _ _
example : probes check_e363feb4d1f9_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第二十七条（节选）　村务监督委员会和村民委员会在村级财务开支和其他重大村级事务上意见不一致时，村民委员会应当在一个月内组织召开村民会议或者村民代表会议作出决定。
阶段义务
-/
def check_d83a689ed2cf_27 : Clause := .duty "村务监督委员会和村民委员会在村级财务开支和其他重大村级事务上意见不一致时" "村民委员会" "在一个月内组织召开村民会议或者村民代表会议作出决定"
theorem rule_d83a689ed2cf_27 (f : Key → Fact) :
    evaluate check_d83a689ed2cf_27 f = .opposed ↔ Opposed check_d83a689ed2cf_27 f :=
  opposed_iff _ _
example : probes check_d83a689ed2cf_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十六条（节选）　公安机关在办理户籍登记时，应当查验新生儿《出生医学证明》。
阶段义务
-/
def check_55aa4e3a1c75_16 : Clause := .duty "公安机关在办理户籍登记时" "" "查验新生儿《出生医学证明》"
theorem rule_55aa4e3a1c75_16 (f : Key → Fact) :
    evaluate check_55aa4e3a1c75_16 f = .opposed ↔ Opposed check_55aa4e3a1c75_16 f :=
  opposed_iff _ _
example : probes check_55aa4e3a1c75_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第八条（节选）　编制国土空间规划、生态环境保护规划等综合性规划时，编制部门应当对水土流失的预防和治理进行充分论证。
阶段义务
-/
def check_278d154d3bcf_8 : Clause := .duty "编制国土空间规划、生态环境保护规划等综合性规划时" "编制部门" "对水土流失的预防和治理进行充分论证"
theorem rule_278d154d3bcf_8 (f : Key → Fact) :
    evaluate check_278d154d3bcf_8 f = .opposed ↔ Opposed check_278d154d3bcf_8 f :=
  opposed_iff _ _
example : probes check_278d154d3bcf_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第十条（节选）　规划需要修改时，必须按照规划编制程序报原批准机关批准。
阶段义务
-/
def check_516d8b90dda1_10 : Clause := .duty "规划需要修改时" "" "按照规划编制程序报原批准机关批准"
theorem rule_516d8b90dda1_10 (f : Key → Fact) :
    evaluate check_516d8b90dda1_10 f = .opposed ↔ Opposed check_516d8b90dda1_10 f :=
  opposed_iff _ _
example : probes check_516d8b90dda1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第二十六条（节选）　烟草专卖行政主管部门对涉案烟草专卖品或者其他物品依法登记保存后，应当通知涉案当事人在规定期限内依法接受调查处理。
阶段义务
-/
def check_2ebef7767791_26 : Clause := .duty "烟草专卖行政主管部门对涉案烟草专卖品或者其他物品依法登记保存后" "" "通知涉案当事人在规定期限内依法接受调查处理"
theorem rule_2ebef7767791_26 (f : Key → Fact) :
    evaluate check_2ebef7767791_26 f = .opposed ↔ Opposed check_2ebef7767791_26 f :=
  opposed_iff _ _
example : probes check_2ebef7767791_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第五条（节选）　矿山建设单位（或设计单位）在向矿山企业主管部门报送待审设计文件时，必须同时报送同级安全生产监督管理部门、工会。
阶段义务
-/
def check_1b9e4bea41df_5 : Clause := .duty "矿山建设单位（或设计单位）在向矿山企业主管部门报送待审设计文件时" "" "同时报送同级安全生产监督管理部门、工会"
theorem rule_1b9e4bea41df_5 (f : Key → Fact) :
    evaluate check_1b9e4bea41df_5 f = .opposed ↔ Opposed check_1b9e4bea41df_5 f :=
  opposed_iff _ _
example : probes check_1b9e4bea41df_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十五条（节选）　遇自然灾害、恶劣气象条件以及施工或者发生交通事故等严重影响交通安全的情形时，高速公路交通安全管理机构和交通部门的高速公路路政管理机构应当及时相互通报情况。
阶段义务
-/
def check_c95c89e21102_35 : Clause := .duty "遇自然灾害、恶劣气象条件以及施工或者发生交通事故等严重影响交通安全的情形时" "高速公路交通安全管理机构和交通部门的高速公路路政管理机构" "及时相互通报情况"
theorem rule_c95c89e21102_35 (f : Key → Fact) :
    evaluate check_c95c89e21102_35 f = .opposed ↔ Opposed check_c95c89e21102_35 f :=
  opposed_iff _ _
example : probes check_c95c89e21102_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十七条（节选）　执行救援、清障任务时，应当开启示警灯和危险报警闪光灯。
阶段义务
-/
def check_c95c89e21102_37 : Clause := .duty "执行救援、清障任务时" "" "开启示警灯和危险报警闪光灯"
theorem rule_c95c89e21102_37 (f : Key → Fact) :
    evaluate check_c95c89e21102_37 f = .opposed ↔ Opposed check_c95c89e21102_37 f :=
  opposed_iff _ _
example : probes check_c95c89e21102_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十八条（节选）　在高速公路上进行养护、维修作业时，应当按照规定实行作业交通安全控制。
阶段义务
-/
def check_c95c89e21102_38 : Clause := .duty "在高速公路上进行养护、维修作业时" "" "按照规定实行作业交通安全控制"
theorem rule_c95c89e21102_38 (f : Key → Fact) :
    evaluate check_c95c89e21102_38 f = .opposed ↔ Opposed check_c95c89e21102_38 f :=
  opposed_iff _ _
example : probes check_c95c89e21102_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十五条（节选）　采伐护堤护岸林木后，应当于次年完成补种任务。
阶段义务
-/
def check_b04108c9d107_15 : Clause := .duty "采伐护堤护岸林木后" "" "于次年完成补种任务"
theorem rule_b04108c9d107_15 (f : Key → Fact) :
    evaluate check_b04108c9d107_15 f = .opposed ↔ Opposed check_b04108c9d107_15 f :=
  opposed_iff _ _
example : probes check_b04108c9d107_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第四十条（节选）　劳动者进行失业登记时，应当如实提供身份证件、就业经历等相关信息。
阶段义务
-/
def check_436973e351c5_40 : Clause := .duty "劳动者进行失业登记时" "" "如实提供身份证件、就业经历等相关信息"
theorem rule_436973e351c5_40 (f : Key → Fact) :
    evaluate check_436973e351c5_40 f = .opposed ↔ Opposed check_436973e351c5_40 f :=
  opposed_iff _ _
example : probes check_436973e351c5_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第四十五条（节选）　未经登记和许可，不得从事职业中介活动。
批准或同意等前提
-/
def check_436973e351c5_45 : Clause := .ban "未经登记和许可" "" "从事职业中介活动"
theorem rule_436973e351c5_45 (f : Key → Fact) :
    evaluate check_436973e351c5_45 f = .opposed ↔ Opposed check_436973e351c5_45 f :=
  opposed_iff _ _
example : probes check_436973e351c5_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第四十八条（节选）　县级以上平安建设主管机关在实施领导责任制、目标管理责任制考核评价时，应当开展群众安全感等平安建设指标社会调查。
阶段义务
-/
def check_1f657c3caf6d_48 : Clause := .duty "县级以上平安建设主管机关在实施领导责任制、目标管理责任制考核评价时" "" "开展群众安全感等平安建设指标社会调查"
theorem rule_1f657c3caf6d_48 (f : Key → Fact) :
    evaluate check_1f657c3caf6d_48 f = .opposed ↔ Opposed check_1f657c3caf6d_48 f :=
  opposed_iff _ _
example : probes check_1f657c3caf6d_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十八条（节选）　未经许可，任何单位和个人不得安装、使用卫星电视广播地面接收设施。
批准或同意等前提
-/
def check_361ff688f952_18 : Clause := .ban "未经许可" "任何单位和个人" "安装、使用卫星电视广播地面接收设施"
theorem rule_361ff688f952_18 (f : Key → Fact) :
    evaluate check_361ff688f952_18 f = .opposed ↔ Opposed check_361ff688f952_18 f :=
  opposed_iff _ _
example : probes check_361ff688f952_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第二十三条（节选）　志愿服务组织开展专业性志愿服务活动时，应当有相关专业技术人员参加并指导。
阶段义务
-/
def check_2ea001829bc1_23 : Clause := .duty "志愿服务组织开展专业性志愿服务活动时" "" "有相关专业技术人员参加并指导"
theorem rule_2ea001829bc1_23 (f : Key → Fact) :
    evaluate check_2ea001829bc1_23 f = .opposed ↔ Opposed check_2ea001829bc1_23 f :=
  opposed_iff _ _
example : probes check_2ea001829bc1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第二十六条（节选）　志愿服务组织和志愿者参加应对突发事件志愿服务时，应当接受当地人民政府设立的应急指挥机构或者其委托的志愿服务组织的统一协调和管理。
阶段义务
-/
def check_2ea001829bc1_26 : Clause := .duty "志愿服务组织和志愿者参加应对突发事件志愿服务时" "" "接受当地人民政府设立的应急指挥机构或者其委托的志愿服务组织的统一协调和管理"
theorem rule_2ea001829bc1_26 (f : Key → Fact) :
    evaluate check_2ea001829bc1_26 f = .opposed ↔ Opposed check_2ea001829bc1_26 f :=
  opposed_iff _ _
example : probes check_2ea001829bc1_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十八条（节选）　遗赠生效后，慈善组织应当按照遗赠人的意愿将遗赠财产用于慈善目的。
阶段义务
-/
def check_43035e93b678_18 : Clause := .duty "遗赠生效后" "慈善组织" "按照遗赠人的意愿将遗赠财产用于慈善目的"
theorem rule_43035e93b678_18 (f : Key → Fact) :
    evaluate check_43035e93b678_18 f = .opposed ↔ Opposed check_43035e93b678_18 f :=
  opposed_iff _ _
example : probes check_43035e93b678_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二十二条（节选）　受助款物达到求助上限、求助目的已经实现或者受助情况发生变化不再需要救助时，求助人或者相关人员应当及时发布不再接受捐赠的信息。
阶段义务
-/
def check_43035e93b678_22 : Clause := .duty "受助款物达到求助上限、求助目的已经实现或者受助情况发生变化不再需要救助时" "求助人或者相关人员" "及时发布不再接受捐赠的信息"
theorem rule_43035e93b678_22 (f : Key → Fact) :
    evaluate check_43035e93b678_22 f = .opposed ↔ Opposed check_43035e93b678_22 f :=
  opposed_iff _ _
example : probes check_43035e93b678_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第二十一条（节选）　发生林业有害生物疫情时，应当按照国家有关规定划定疫区。
阶段义务
-/
def check_1b3e925060c1_21 : Clause := .duty "发生林业有害生物疫情时" "" "按照国家有关规定划定疫区"
theorem rule_1b3e925060c1_21 (f : Key → Fact) :
    evaluate check_1b3e925060c1_21 f = .opposed ↔ Opposed check_1b3e925060c1_21 f :=
  opposed_iff _ _
example : probes check_1b3e925060c1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第十七条（节选）　未经林业主管部门审核同意，自然资源主管部门不得受理用地申请。
批准或同意等前提
-/
def check_c5379a1fe1a7_17 : Clause := .ban "未经林业主管部门审核同意" "自然资源主管部门" "受理用地申请"
theorem rule_c5379a1fe1a7_17 (f : Key → Fact) :
    evaluate check_c5379a1fe1a7_17 f = .opposed ↔ Opposed check_c5379a1fe1a7_17 f :=
  opposed_iff _ _
example : probes check_c5379a1fe1a7_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第十二条（节选）　当地人民政府和有关部门、单位接到火情报告后，应当立即采取措施组织扑救。
阶段义务
-/
def check_92b41408f060_12 : Clause := .duty "当地人民政府和有关部门、单位接到火情报告后" "" "立即采取措施组织扑救"
theorem rule_92b41408f060_12 (f : Key → Fact) :
    evaluate check_92b41408f060_12 f = .opposed ↔ Opposed check_92b41408f060_12 f :=
  opposed_iff _ _
example : probes check_92b41408f060_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第十三条（节选）　发生重大或者特大森林火灾时，应当在临近火场的地方成立扑火前线指挥部。
阶段义务
-/
def check_92b41408f060_13 : Clause := .duty "发生重大或者特大森林火灾时" "" "在临近火场的地方成立扑火前线指挥部"
theorem rule_92b41408f060_13 (f : Key → Fact) :
    evaluate check_92b41408f060_13 f = .opposed ↔ Opposed check_92b41408f060_13 f :=
  opposed_iff _ _
example : probes check_92b41408f060_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第十二条（节选）　政府投资新建的公共建筑和既有大型公共建筑实施节能改造时，应当选择应用一种以上可再生能源。
阶段义务
-/
def check_eb0208c26ead_12 : Clause := .duty "政府投资新建的公共建筑和既有大型公共建筑实施节能改造时" "" "选择应用一种以上可再生能源"
theorem rule_eb0208c26ead_12 (f : Key → Fact) :
    evaluate check_eb0208c26ead_12 f = .opposed ↔ Opposed check_eb0208c26ead_12 f :=
  opposed_iff _ _
example : probes check_eb0208c26ead_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第九条（节选）　民用机场新建、扩建公告发布后，任何单位和个人不得在净空保护区域内修建、种植、设置影响民用机场净空安全的障碍物。
阶段禁止
-/
def check_d4fdb04e05a8_9 : Clause := .ban "民用机场新建、扩建公告发布后" "任何单位和个人" "在净空保护区域内修建、种植、设置影响民用机场净空安全的障碍物"
theorem rule_d4fdb04e05a8_9 (f : Key → Fact) :
    evaluate check_d4fdb04e05a8_9 f = .opposed ↔ Opposed check_d4fdb04e05a8_9 f :=
  opposed_iff _ _
example : probes check_d4fdb04e05a8_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第二十条（节选）　水利工程泄洪、放水前或者出现险情征兆时，应当按照规定在受影响地区进行安全预警。
阶段义务
-/
def check_8fea2cc63fca_20 : Clause := .duty "水利工程泄洪、放水前或者出现险情征兆时" "" "按照规定在受影响地区进行安全预警"
theorem rule_8fea2cc63fca_20 (f : Key → Fact) :
    evaluate check_8fea2cc63fca_20 f = .opposed ↔ Opposed check_8fea2cc63fca_20 f :=
  opposed_iff _ _
example : probes check_8fea2cc63fca_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六十条（节选）　省人民政府生态环境主管部门接到报告后，应当及时与相关省（市）生态环境主管部门协调沟通。
阶段义务
-/
def check_11584eabb1f8_60 : Clause := .duty "省人民政府生态环境主管部门接到报告后" "" "及时与相关省（市）生态环境主管部门协调沟通"
theorem rule_11584eabb1f8_60 (f : Key → Fact) :
    evaluate check_11584eabb1f8_60 f = .opposed ↔ Opposed check_11584eabb1f8_60 f :=
  opposed_iff _ _
example : probes check_11584eabb1f8_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第十条（节选）　负责干部选任工作的机关对拟提拔使用的人员进行考察时，应当将其法律知识水平和执法实绩纳入考察内容。
阶段义务
-/
def check_aee6523730c0_10 : Clause := .duty "负责干部选任工作的机关对拟提拔使用的人员进行考察时" "" "将其法律知识水平和执法实绩纳入考察内容"
theorem rule_aee6523730c0_10 (f : Key → Fact) :
    evaluate check_aee6523730c0_10 f = .opposed ↔ Opposed check_aee6523730c0_10 f :=
  opposed_iff _ _
example : probes check_aee6523730c0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十八条（节选）　公安机关、人民检察院、人民法院或者监狱收到被羁押的犯罪嫌疑人、被告人、服刑人员提出的法律援助申请后，应当在24小时内转交有关法律援助机构。
阶段义务
-/
def check_09bf010a5a0e_18 : Clause := .duty "公安机关、人民检察院、人民法院或者监狱收到被羁押的犯罪嫌疑人、被告人、服刑人员提出的法律援助申请后" "" "在24小时内转交有关法律援助机构"
theorem rule_09bf010a5a0e_18 (f : Key → Fact) :
    evaluate check_09bf010a5a0e_18 f = .opposed ↔ Opposed check_09bf010a5a0e_18 f :=
  opposed_iff _ _
example : probes check_09bf010a5a0e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第十五条（节选）　县级以上人民政府价格主管部门因价格认定需要留存涉案财物时，应当征得提出机关同意并办理交接手续。
阶段义务
-/
def check_b5ad06b48b6d_15 : Clause := .duty "县级以上人民政府价格主管部门因价格认定需要留存涉案财物时" "" "征得提出机关同意并办理交接手续"
theorem rule_b5ad06b48b6d_15 (f : Key → Fact) :
    evaluate check_b5ad06b48b6d_15 f = .opposed ↔ Opposed check_b5ad06b48b6d_15 f :=
  opposed_iff _ _
example : probes check_b5ad06b48b6d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第八条（节选）　城乡规划行政主管部门审查项目规划设计方案时，应当征求房产行政主管部门对物业区域划分的意见。
阶段义务
-/
def check_298c3d502484_8 : Clause := .duty "城乡规划行政主管部门审查项目规划设计方案时" "" "征求房产行政主管部门对物业区域划分的意见"
theorem rule_298c3d502484_8 (f : Key → Fact) :
    evaluate check_298c3d502484_8 f = .opposed ↔ Opposed check_298c3d502484_8 f :=
  opposed_iff _ _
example : probes check_298c3d502484_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十三条（节选）　城乡规划行政主管部门在建设工程规划许可过程中，应当对物业服务用房的设计指标进行审查。
阶段义务
-/
def check_298c3d502484_13 : Clause := .duty "城乡规划行政主管部门在建设工程规划许可过程中" "" "对物业服务用房的设计指标进行审查"
theorem rule_298c3d502484_13 (f : Key → Fact) :
    evaluate check_298c3d502484_13 f = .opposed ↔ Opposed check_298c3d502484_13 f :=
  opposed_iff _ _
example : probes check_298c3d502484_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第六十四条（节选）　房产行政主管部门收到维修申请后，应当即时核准并拨付住宅专项维修资金。
阶段义务
-/
def check_298c3d502484_64 : Clause := .duty "房产行政主管部门收到维修申请后" "" "即时核准并拨付住宅专项维修资金"
theorem rule_298c3d502484_64 (f : Key → Fact) :
    evaluate check_298c3d502484_64 f = .opposed ↔ Opposed check_298c3d502484_64 f :=
  opposed_iff _ _
example : probes check_298c3d502484_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第六十五条（节选）　专业经营单位对专业经营设施设备进行维修、养护、更新时，业主应当配合。
阶段义务
-/
def check_298c3d502484_65 : Clause := .duty "专业经营单位对专业经营设施设备进行维修、养护、更新时" "业主" "配合"
theorem rule_298c3d502484_65 (f : Key → Fact) :
    evaluate check_298c3d502484_65 f = .opposed ↔ Opposed check_298c3d502484_65 f :=
  opposed_iff _ _
example : probes check_298c3d502484_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十三条（节选）　电力设施布局规划公布后，任何单位和个人不得擅自在电力设施布局规划区域内开展妨碍电力设施布局规划实施的建设。
阶段禁止
-/
def check_1bdfdbe77caf_13 : Clause := .ban "电力设施布局规划公布后" "任何单位和个人" "擅自在电力设施布局规划区域内开展妨碍电力设施布局规划实施的建设"
theorem rule_1bdfdbe77caf_13 (f : Key → Fact) :
    evaluate check_1bdfdbe77caf_13 f = .opposed ↔ Opposed check_1bdfdbe77caf_13 f :=
  opposed_iff _ _
example : probes check_1bdfdbe77caf_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十八条（节选）　城乡规划主管部门依据电力设施布局规划等对电力设施建设项目予以建设工程规划许可后，应当及时公告。
阶段义务
-/
def check_1bdfdbe77caf_18 : Clause := .duty "城乡规划主管部门依据电力设施布局规划等对电力设施建设项目予以建设工程规划许可后" "" "及时公告"
theorem rule_1bdfdbe77caf_18 (f : Key → Fact) :
    evaluate check_1bdfdbe77caf_18 f = .opposed ↔ Opposed check_1bdfdbe77caf_18 f :=
  opposed_iff _ _
example : probes check_1bdfdbe77caf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第十六条（节选）　电梯交付使用前，电梯安装、改造、修理单位应当采取有效措施防止任何单位或者个人使用电梯。
阶段义务
-/
def check_12ea15f0c5c4_16 : Clause := .duty "电梯交付使用前" "电梯安装、改造、修理单位" "采取有效措施防止任何单位或者个人使用电梯"
theorem rule_12ea15f0c5c4_16 (f : Key → Fact) :
    evaluate check_12ea15f0c5c4_16 f = .opposed ↔ Opposed check_12ea15f0c5c4_16 f :=
  opposed_iff _ _
example : probes check_12ea15f0c5c4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第十五条（节选）　石家河遗址保护规划报省人民政府批准公布前，应当经省人民政府文物行政部门会同自然资源主管部门组织评审。
阶段义务
-/
def check_a11a0060db5d_15 : Clause := .duty "石家河遗址保护规划报省人民政府批准公布前" "" "经省人民政府文物行政部门会同自然资源主管部门组织评审"
theorem rule_a11a0060db5d_15 (f : Key → Fact) :
    evaluate check_a11a0060db5d_15 f = .opposed ↔ Opposed check_a11a0060db5d_15 f :=
  opposed_iff _ _
example : probes check_a11a0060db5d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第二十五条（节选）　未经批准，任何单位和个人不得在石家河遗址内从事遗址调查、勘探和发掘等活动。
批准或同意等前提
-/
def check_a11a0060db5d_25 : Clause := .ban "未经批准" "任何单位和个人" "在石家河遗址内从事遗址调查、勘探和发掘等活动"
theorem rule_a11a0060db5d_25 (f : Key → Fact) :
    evaluate check_a11a0060db5d_25 f = .opposed ↔ Opposed check_a11a0060db5d_25 f :=
  opposed_iff _ _
example : probes check_a11a0060db5d_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第二十三条（节选）　公共信用信息提供单位向归集单位报送信用主体失信信用信息前，应当书面告知信用主体。
阶段义务
-/
def check_6b9207781be9_23 : Clause := .duty "公共信用信息提供单位向归集单位报送信用主体失信信用信息前" "" "书面告知信用主体"
theorem rule_6b9207781be9_23 (f : Key → Fact) :
    evaluate check_6b9207781be9_23 f = .opposed ↔ Opposed check_6b9207781be9_23 f :=
  opposed_iff _ _
example : probes check_6b9207781be9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第二十二条（节选）　主要农作物品种和主要林木品种在推广前，应当按照国家规定通过品种审定。
阶段义务
-/
def check_359a14a5b043_22 : Clause := .duty "主要农作物品种和主要林木品种在推广前" "" "按照国家规定通过品种审定"
theorem rule_359a14a5b043_22 (f : Key → Fact) :
    evaluate check_359a14a5b043_22 f = .opposed ↔ Opposed check_359a14a5b043_22 f :=
  opposed_iff _ _
example : probes check_359a14a5b043_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第二十七条（节选）　列入国家非主要农作物登记目录的品种在推广前，应当按照国家规定办理登记。
阶段义务
-/
def check_359a14a5b043_27 : Clause := .duty "列入国家非主要农作物登记目录的品种在推广前" "" "按照国家规定办理登记"
theorem rule_359a14a5b043_27 (f : Key → Fact) :
    evaluate check_359a14a5b043_27 f = .opposed ↔ Opposed check_359a14a5b043_27 f :=
  opposed_iff _ _
example : probes check_359a14a5b043_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第十二条（节选）　县级以上人民政府发展改革主管部门在开展政府投资的城镇新建民用建筑项目立项审批时，应当将绿色建筑等级要求纳入项目节能评估和审查范围。
阶段义务
-/
def check_eae75f59858a_12 : Clause := .duty "县级以上人民政府发展改革主管部门在开展政府投资的城镇新建民用建筑项目立项审批时" "" "将绿色建筑等级要求纳入项目节能评估和审查范围"
theorem rule_eae75f59858a_12 (f : Key → Fact) :
    evaluate check_eae75f59858a_12 f = .opposed ↔ Opposed check_eae75f59858a_12 f :=
  opposed_iff _ _
example : probes check_eae75f59858a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第三十一条（节选）　占补平衡补充耕地、补划基本农田项目竣工验收时，项目主管部门应当及时书面告知农业农村主管部门开展耕地地力评定工作。
阶段义务
-/
def check_bfd734c6c040_31 : Clause := .duty "占补平衡补充耕地、补划基本农田项目竣工验收时" "项目主管部门" "及时书面告知农业农村主管部门开展耕地地力评定工作"
theorem rule_bfd734c6c040_31 (f : Key → Fact) :
    evaluate check_bfd734c6c040_31 f = .opposed ↔ Opposed check_bfd734c6c040_31 f :=
  opposed_iff _ _
example : probes check_bfd734c6c040_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第十条（节选）　运送、安葬英雄烈士骨灰或者遗体（骸）时，县级以上人民政府应当举行庄严、肃穆、文明、节俭的送迎、安葬仪式。
阶段义务
-/
def check_ebb28f10c8a3_10 : Clause := .duty "运送、安葬英雄烈士骨灰或者遗体（骸）时" "县级以上人民政府" "举行庄严、肃穆、文明、节俭的送迎、安葬仪式"
theorem rule_ebb28f10c8a3_10 (f : Key → Fact) :
    evaluate check_ebb28f10c8a3_10 f = .opposed ↔ Opposed check_ebb28f10c8a3_10 f :=
  opposed_iff _ _
example : probes check_ebb28f10c8a3_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第二十三条（节选）　各级人民政府发展改革主管部门在编制或者审批血防地区的卫生、农业、水利、林业、国土资源、交通等项目规划时，应当会同卫生等主管部门将血防设施纳入项目建设中统筹安排。
阶段义务
-/
def check_3a961b5359b9_23 : Clause := .duty "各级人民政府发展改革主管部门在编制或者审批血防地区的卫生、农业、水利、林业、国土资源、交通等项目规划时" "" "会同卫生等主管部门将血防设施纳入项目建设中统筹安排"
theorem rule_3a961b5359b9_23 (f : Key → Fact) :
    evaluate check_3a961b5359b9_23 f = .opposed ↔ Opposed check_3a961b5359b9_23 f :=
  opposed_iff _ _
example : probes check_3a961b5359b9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第十六条（节选）　未经批准，不得对外投资、担保等。
批准或同意等前提
-/
def check_c95021a4b8fc_16 : Clause := .ban "未经批准" "" "对外投资、担保等"
theorem rule_c95021a4b8fc_16 (f : Key → Fact) :
    evaluate check_c95021a4b8fc_16 f = .opposed ↔ Opposed check_c95021a4b8fc_16 f :=
  opposed_iff _ _
example : probes check_c95021a4b8fc_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第五十条（节选）　行政执法机关赔偿损失后，应当责令有故意或者重大过失的行政执法人员承担部分或者全部赔偿费用。
阶段义务
-/
def check_5c25e84629db_50 : Clause := .duty "行政执法机关赔偿损失后" "" "责令有故意或者重大过失的行政执法人员承担部分或者全部赔偿费用"
theorem rule_5c25e84629db_50 (f : Key → Fact) :
    evaluate check_5c25e84629db_50 f = .opposed ↔ Opposed check_5c25e84629db_50 f :=
  opposed_iff _ _
example : probes check_5c25e84629db_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第十二条（节选）　运管机构在审查批准客运班线的运行线路和停靠站点时，应当考虑径直快捷、经济合理、安全通畅、依线布局、方便乘客等因素。
阶段义务
-/
def check_6c94a8a8a5c2_12 : Clause := .duty "运管机构在审查批准客运班线的运行线路和停靠站点时" "" "考虑径直快捷、经济合理、安全通畅、依线布局、方便乘客等因素"
theorem rule_6c94a8a8a5c2_12 (f : Key → Fact) :
    evaluate check_6c94a8a8a5c2_12 f = .opposed ↔ Opposed check_6c94a8a8a5c2_12 f :=
  opposed_iff _ _
example : probes check_6c94a8a8a5c2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第二十二条（节选）　运管机构在作出客运站场经营许可决定时，应当同时确定该站场接纳车辆的范围和可容纳车辆（班次）数量。
阶段义务
-/
def check_6c94a8a8a5c2_22 : Clause := .duty "运管机构在作出客运站场经营许可决定时" "" "同时确定该站场接纳车辆的范围和可容纳车辆（班次）数量"
theorem rule_6c94a8a8a5c2_22 (f : Key → Fact) :
    evaluate check_6c94a8a8a5c2_22 f = .opposed ↔ Opposed check_6c94a8a8a5c2_22 f :=
  opposed_iff _ _
example : probes check_6c94a8a8a5c2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第二十一条（节选）　载运对生态环境有害的固体散装货物的船舶在卸货完毕后，应当将货物残余物及其洗涤水交付具备相应接收能力的船舶水污染物接收单位。
阶段义务
-/
def check_5dcb054b2bcb_21 : Clause := .duty "载运对生态环境有害的固体散装货物的船舶在卸货完毕后" "" "将货物残余物及其洗涤水交付具备相应接收能力的船舶水污染物接收单位"
theorem rule_5dcb054b2bcb_21 (f : Key → Fact) :
    evaluate check_5dcb054b2bcb_21 f = .opposed ↔ Opposed check_5dcb054b2bcb_21 f :=
  opposed_iff _ _
example : probes check_5dcb054b2bcb_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三十七条（节选）　船舶在依法划定的自然保护区、重要渔业水域以及其他需要特别保护的水域航行、作业时，应当采取必要措施减少水下噪声对水生生物的干扰。
阶段义务
-/
def check_5dcb054b2bcb_37 : Clause := .duty "船舶在依法划定的自然保护区、重要渔业水域以及其他需要特别保护的水域航行、作业时" "" "采取必要措施减少水下噪声对水生生物的干扰"
theorem rule_5dcb054b2bcb_37 (f : Key → Fact) :
    evaluate check_5dcb054b2bcb_37 f = .opposed ↔ Opposed check_5dcb054b2bcb_37 f :=
  opposed_iff _ _
example : probes check_5dcb054b2bcb_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三十六条（节选）　地震灾害发生后，各级人民政府应当按照有关规定立即启动地震应急预案。
阶段义务
-/
def check_2a344d7569b3_36 : Clause := .duty "地震灾害发生后" "各级人民政府" "按照有关规定立即启动地震应急预案"
theorem rule_2a344d7569b3_36 (f : Key → Fact) :
    evaluate check_2a344d7569b3_36 f = .opposed ↔ Opposed check_2a344d7569b3_36 f :=
  opposed_iff _ _
example : probes check_2a344d7569b3_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第十八条（节选）　风景名胜区规划未经批准前，任何单位和个人不得在风景名胜区内进行各类建设活动。
阶段禁止
-/
def check_bb41621a16cb_18 : Clause := .ban "风景名胜区规划未经批准前" "任何单位和个人" "在风景名胜区内进行各类建设活动"
theorem rule_bb41621a16cb_18 (f : Key → Fact) :
    evaluate check_bb41621a16cb_18 f = .opposed ↔ Opposed check_bb41621a16cb_18 f :=
  opposed_iff _ _
example : probes check_bb41621a16cb_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第十一条（节选）　未经省人民政府批准，高速公路企业项目法人不得以任何形式转让高速公路特许经营权。
批准或同意等前提
-/
def check_b3ba3e7c2f82_11 : Clause := .ban "未经省人民政府批准" "高速公路企业项目法人" "以任何形式转让高速公路特许经营权"
theorem rule_b3ba3e7c2f82_11 (f : Key → Fact) :
    evaluate check_b3ba3e7c2f82_11 f = .opposed ↔ Opposed check_b3ba3e7c2f82_11 f :=
  opposed_iff _ _
example : probes check_b3ba3e7c2f82_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
