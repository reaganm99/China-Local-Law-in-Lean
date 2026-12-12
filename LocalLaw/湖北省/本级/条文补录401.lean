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
第十八条（节选）　学生因户籍变更等原因确需转学的，转出地和转入地的学校应当按照有关规定办理手续。
条件义务
-/
def check_ff0a24b463c4_18 : Clause := .duty "学生因户籍变更等原因确需转学的" "转出地和转入地的学校" "按照有关规定办理手续"
theorem rule_ff0a24b463c4_18 (f : Key → Fact) :
    evaluate check_ff0a24b463c4_18 f = .opposed ↔ Opposed check_ff0a24b463c4_18 f :=
  opposed_iff _ _
example : probes check_ff0a24b463c4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二十一条（节选）　普通学校应当接收具有接受普通教育能力的残疾适龄儿童、少年随班就读，并为其学习、生活、康复提供帮助。
并列义务
-/
def check_ff0a24b463c4_21 : Clause := .both "普通学校" "接收具有接受普通教育能力的残疾适龄儿童、少年随班就读" "为其学习、生活、康复提供帮助"
theorem rule_ff0a24b463c4_21 (f : Key → Fact) :
    evaluate check_ff0a24b463c4_21 f = .opposed ↔ Opposed check_ff0a24b463c4_21 f :=
  opposed_iff _ _
example : probes check_ff0a24b463c4_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二十四条（节选）　学校和村（居）民委员会发现未入学的适龄儿童、少年或者辍学学生的，应当及时向乡镇人民政府或者街道办事处报告。
条件义务
-/
def check_ff0a24b463c4_24 : Clause := .duty "学校和村（居）民委员会发现未入学的适龄儿童、少年或者辍学学生的" "" "及时向乡镇人民政府或者街道办事处报告"
theorem rule_ff0a24b463c4_24 (f : Key → Fact) :
    evaluate check_ff0a24b463c4_24 f = .opposed ↔ Opposed check_ff0a24b463c4_24 f :=
  opposed_iff _ _
example : probes check_ff0a24b463c4_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二十八条（节选）　新建、改建、扩建居民区需要设置学校的，应当纳入教育设施专项规划。
条件义务
-/
def check_ff0a24b463c4_28 : Clause := .duty "新建、改建、扩建居民区需要设置学校的" "" "纳入教育设施专项规划"
theorem rule_ff0a24b463c4_28 (f : Key → Fact) :
    evaluate check_ff0a24b463c4_28 f = .opposed ↔ Opposed check_ff0a24b463c4_28 f :=
  opposed_iff _ _
example : probes check_ff0a24b463c4_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第十四条（节选）　代表因健康等特殊原因不能出席本级人民代表大会会议的，应当在大会举行之前向乡镇人民代表大会主席团书面请假。
条件义务
-/
def check_520d7301fdcd_14 : Clause := .duty "代表因健康等特殊原因不能出席本级人民代表大会会议的" "" "在大会举行之前向乡镇人民代表大会主席团书面请假"
theorem rule_520d7301fdcd_14 (f : Key → Fact) :
    evaluate check_520d7301fdcd_14 f = .opposed ↔ Opposed check_520d7301fdcd_14 f :=
  opposed_iff _ _
example : probes check_520d7301fdcd_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十二条（节选）　人体器官捐献登记机构应当向社会公布其名称、地址、联系方式和工作时间，并为捐献人办理登记提供便利条件。
并列义务
-/
def check_f66958f37e39_12 : Clause := .both "人体器官捐献登记机构" "向社会公布其名称、地址、联系方式和工作时间" "为捐献人办理登记提供便利条件"
theorem rule_f66958f37e39_12 (f : Key → Fact) :
    evaluate check_f66958f37e39_12 f = .opposed ↔ Opposed check_f66958f37e39_12 f :=
  opposed_iff _ _
example : probes check_f66958f37e39_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十三条（节选）　公民生前表示不同意捐献其人体器官的，任何组织和个人不得捐献该公民的人体器官。
条件禁止
-/
def check_f66958f37e39_13 : Clause := .ban "公民生前表示不同意捐献其人体器官的" "任何组织和个人" "捐献该公民的人体器官"
theorem rule_f66958f37e39_13 (f : Key → Fact) :
    evaluate check_f66958f37e39_13 f = .opposed ↔ Opposed check_f66958f37e39_13 f :=
  opposed_iff _ _
example : probes check_f66958f37e39_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第十八条（节选）　民政部门应当免除捐献人的基本殡葬费用，并为殡葬事宜提供便利条件。
并列义务
-/
def check_f66958f37e39_18 : Clause := .both "民政部门" "免除捐献人的基本殡葬费用" "为殡葬事宜提供便利条件"
theorem rule_f66958f37e39_18 (f : Key → Fact) :
    evaluate check_f66958f37e39_18 f = .opposed ↔ Opposed check_f66958f37e39_18 f :=
  opposed_iff _ _
example : probes check_f66958f37e39_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二十二条（节选）　因故不能出席专门委员会会议的，应当履行请假手续。
条件义务
-/
def check_d82efa15a255_22 : Clause := .duty "因故不能出席专门委员会会议的" "" "履行请假手续"
theorem rule_d82efa15a255_22 (f : Key → Fact) :
    evaluate check_d82efa15a255_22 f = .opposed ↔ Opposed check_d82efa15a255_22 f :=
  opposed_iff _ _
example : probes check_d82efa15a255_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第三条（节选）　有关机关、组织应当认真研究办理代表提出的建议、批评和意见，并负责答复代表。
并列义务
-/
def check_b3036c6a0651_3 : Clause := .both "有关机关、组织" "认真研究办理代表提出的建议、批评和意见" "负责答复代表"
theorem rule_b3036c6a0651_3 (f : Key → Fact) :
    evaluate check_b3036c6a0651_3 f = .opposed ↔ Opposed check_b3036c6a0651_3 f :=
  opposed_iff _ _
example : probes check_b3036c6a0651_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十条（节选）　代表建议、批评和意见涉及国家秘密的，承办单位应当依法做好保密工作。
条件义务
-/
def check_b3036c6a0651_20 : Clause := .duty "代表建议、批评和意见涉及国家秘密的" "承办单位" "依法做好保密工作"
theorem rule_b3036c6a0651_20 (f : Key → Fact) :
    evaluate check_b3036c6a0651_20 f = .opposed ↔ Opposed check_b3036c6a0651_20 f :=
  opposed_iff _ _
example : probes check_b3036c6a0651_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十四条（节选）　由两个以上单位分别办理同一件代表建议、批评和意见的，承办单位应当根据各自的职责分别办理并答复代表。
条件义务
-/
def check_b3036c6a0651_24 : Clause := .duty "由两个以上单位分别办理同一件代表建议、批评和意见的" "承办单位" "根据各自的职责分别办理并答复代表"
theorem rule_b3036c6a0651_24 (f : Key → Fact) :
    evaluate check_b3036c6a0651_24 f = .opposed ↔ Opposed check_b3036c6a0651_24 f :=
  opposed_iff _ _
example : probes check_b3036c6a0651_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十八条（节选）　代表应当认真填写征询意见表，并在一个月内寄回省人民代表大会常务委员会工作机构。
并列义务
-/
def check_b3036c6a0651_28 : Clause := .both "代表" "认真填写征询意见表" "在一个月内寄回省人民代表大会常务委员会工作机构"
theorem rule_b3036c6a0651_28 (f : Key → Fact) :
    evaluate check_b3036c6a0651_28 f = .opposed ↔ Opposed check_b3036c6a0651_28 f :=
  opposed_iff _ _
example : probes check_b3036c6a0651_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第四十条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_52bf21deac90_40 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_52bf21deac90_40 (f : Key → Fact) :
    evaluate check_52bf21deac90_40 f = .opposed ↔ Opposed check_52bf21deac90_40 f :=
  opposed_iff _ _
example : probes check_52bf21deac90_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七十六条（节选）　有关国家机关未在期限内作出配套规定的，应当向常务委员会报告。
条件义务
-/
def check_52bf21deac90_76 : Clause := .duty "有关国家机关未在期限内作出配套规定的" "" "向常务委员会报告"
theorem rule_52bf21deac90_76 (f : Key → Fact) :
    evaluate check_52bf21deac90_76 f = .opposed ↔ Opposed check_52bf21deac90_76 f :=
  opposed_iff _ _
example : probes check_52bf21deac90_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七十八条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当按照有关规定向常务委员会报告法规实施情况。
条件义务
-/
def check_52bf21deac90_78 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "按照有关规定向常务委员会报告法规实施情况"
theorem rule_52bf21deac90_78 (f : Key → Fact) :
    evaluate check_52bf21deac90_78 f = .opposed ↔ Opposed check_52bf21deac90_78 f :=
  opposed_iff _ _
example : probes check_52bf21deac90_78 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十条（节选）　决定不提请常委会会议审议的，应当向常委会会议报告并向提案者说明。
条件义务
-/
def check_38997af1f283_20 : Clause := .duty "决定不提请常委会会议审议的" "" "向常委会会议报告并向提案者说明"
theorem rule_38997af1f283_20 (f : Key → Fact) :
    evaluate check_38997af1f283_20 f = .opposed ↔ Opposed check_38997af1f283_20 f :=
  opposed_iff _ _
example : probes check_38997af1f283_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十七条（节选）　在专门委员会会议上答复的，专门委员会应当向常委会或者主任会议提出报告。
条件义务
-/
def check_38997af1f283_37 : Clause := .duty "在专门委员会会议上答复的" "专门委员会" "向常委会或者主任会议提出报告"
theorem rule_38997af1f283_37 (f : Key → Fact) :
    evaluate check_38997af1f283_37 f = .opposed ↔ Opposed check_38997af1f283_37 f :=
  opposed_iff _ _
example : probes check_38997af1f283_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十九条（节选）　在代表团会议或者专门委员会会议上答复的，有关代表团或者专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_84590a6880d3_59 : Clause := .duty "在代表团会议或者专门委员会会议上答复的" "有关代表团或者专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_84590a6880d3_59 (f : Key → Fact) :
    evaluate check_84590a6880d3_59 f = .opposed ↔ Opposed check_84590a6880d3_59 f :=
  opposed_iff _ _
example : probes check_84590a6880d3_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第六十三条（节选）　提供情况的组织和公民要求调查委员会对情况来源保密的，调查委员会应当保密。
条件义务
-/
def check_84590a6880d3_63 : Clause := .duty "提供情况的组织和公民要求调查委员会对情况来源保密的" "调查委员会" "保密"
theorem rule_84590a6880d3_63 (f : Key → Fact) :
    evaluate check_84590a6880d3_63 f = .opposed ↔ Opposed check_84590a6880d3_63 f :=
  opposed_iff _ _
example : probes check_84590a6880d3_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第四十三条（节选）　履行出资人职责的机构应当编制本级人民政府国家出资企业的国有资产统计报告，并与国家出资企业的分户统计数据一同报送上级人民政府履行出资人职责的机构。
并列义务
-/
def check_1607f82761db_43 : Clause := .both "履行出资人职责的机构" "编制本级人民政府国家出资企业的国有资产统计报告" "与国家出资企业的分户统计数据一同报送上级人民政府履行出资人职责的机构"
theorem rule_1607f82761db_43 (f : Key → Fact) :
    evaluate check_1607f82761db_43 f = .opposed ↔ Opposed check_1607f82761db_43 f :=
  opposed_iff _ _
example : probes check_1607f82761db_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第四十九条（节选）　国家出资企业转让全部国有产权或者转让国有产权致使国家不再拥有控股地位的，应当报经本级人民政府批准。
条件义务
-/
def check_1607f82761db_49 : Clause := .duty "国家出资企业转让全部国有产权或者转让国有产权致使国家不再拥有控股地位的" "" "报经本级人民政府批准"
theorem rule_1607f82761db_49 (f : Key → Fact) :
    evaluate check_1607f82761db_49 f = .opposed ↔ Opposed check_1607f82761db_49 f :=
  opposed_iff _ _
example : probes check_1607f82761db_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第十四条（节选）　上级工会发现工会主席候选人不符合规定的，应当及时提出纠正意见。
条件义务
-/
def check_a5e0560f81e7_14 : Clause := .duty "上级工会发现工会主席候选人不符合规定的" "" "及时提出纠正意见"
theorem rule_a5e0560f81e7_14 (f : Key → Fact) :
    evaluate check_a5e0560f81e7_14 f = .opposed ↔ Opposed check_a5e0560f81e7_14 f :=
  opposed_iff _ _
example : probes check_a5e0560f81e7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第二十八条（节选）　企业提前申报通关的，相关部门应当提供便利。
条件义务
-/
def check_fccf89162cd6_28 : Clause := .duty "企业提前申报通关的" "相关部门" "提供便利"
theorem rule_fccf89162cd6_28 (f : Key → Fact) :
    evaluate check_fccf89162cd6_28 f = .opposed ↔ Opposed check_fccf89162cd6_28 f :=
  opposed_iff _ _
example : probes check_fccf89162cd6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第三十六条（节选）　未纳入证明事项清单的，不得要求市场主体提供。
条件禁止
-/
def check_fccf89162cd6_36 : Clause := .ban "未纳入证明事项清单的" "" "要求市场主体提供"
theorem rule_fccf89162cd6_36 (f : Key → Fact) :
    evaluate check_fccf89162cd6_36 f = .opposed ↔ Opposed check_fccf89162cd6_36 f :=
  opposed_iff _ _
example : probes check_fccf89162cd6_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第四十二条（节选）　因自然灾害、事故灾难、公共卫生事件、公共安全事件等突发事件造成市场主体普遍性生产经营困难的，县级以上人民政府及有关部门应当依法采取救助、补偿、减免等纾困帮扶政策措施。
条件义务
-/
def check_fccf89162cd6_42 : Clause := .duty "因自然灾害、事故灾难、公共卫生事件、公共安全事件等突发事件造成市场主体普遍性生产经营困难的" "县级以上人民政府及有关部门" "依法采取救助、补偿、减免等纾困帮扶政策措施"
theorem rule_fccf89162cd6_42 (f : Key → Fact) :
    evaluate check_fccf89162cd6_42 f = .opposed ↔ Opposed check_fccf89162cd6_42 f :=
  opposed_iff _ _
example : probes check_fccf89162cd6_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第十九条（节选）　经检测不符合茶叶质量安全标准的，不得销售。
条件禁止
-/
def check_77bfe32ea24e_19 : Clause := .ban "经检测不符合茶叶质量安全标准的" "" "销售"
theorem rule_77bfe32ea24e_19 (f : Key → Fact) :
    evaluate check_77bfe32ea24e_19 f = .opposed ↔ Opposed check_77bfe32ea24e_19 f :=
  opposed_iff _ _
example : probes check_77bfe32ea24e_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十一条（节选）　改革涉及面广、情况复杂或者需要探索改革方法的，应当在局部地区或者个别单位进行试点。
条件义务
-/
def check_48e33b1633c8_21 : Clause := .duty "改革涉及面广、情况复杂或者需要探索改革方法的" "" "在局部地区或者个别单位进行试点"
theorem rule_48e33b1633c8_21 (f : Key → Fact) :
    evaluate check_48e33b1633c8_21 f = .opposed ↔ Opposed check_48e33b1633c8_21 f :=
  opposed_iff _ _
example : probes check_48e33b1633c8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十五条（节选）　改革事项确需在相关地方性法规修改、废止之前先行先试的，应当在提请省人民代表大会常务委员会批准后实施。
条件义务
-/
def check_48e33b1633c8_25 : Clause := .duty "改革事项确需在相关地方性法规修改、废止之前先行先试的" "" "在提请省人民代表大会常务委员会批准后实施"
theorem rule_48e33b1633c8_25 (f : Key → Fact) :
    evaluate check_48e33b1633c8_25 f = .opposed ↔ Opposed check_48e33b1633c8_25 f :=
  opposed_iff _ _
example : probes check_48e33b1633c8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第十一条（节选）　项目具备法定招标条件的，招标人应当持项目审批、核准文件等材料到公共资源交易中心办理招标登记手续。
条件义务
-/
def check_f89ec83c9176_11 : Clause := .duty "项目具备法定招标条件的" "招标人" "持项目审批、核准文件等材料到公共资源交易中心办理招标登记手续"
theorem rule_f89ec83c9176_11 (f : Key → Fact) :
    evaluate check_f89ec83c9176_11 f = .opposed ↔ Opposed check_f89ec83c9176_11 f :=
  opposed_iff _ _
example : probes check_f89ec83c9176_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第十二条（节选）　招标人采用资格预审办法对潜在投标人进行资格审查的，应当编制资格预审文件、发布资格预审公告。
条件义务
-/
def check_f89ec83c9176_12 : Clause := .duty "招标人采用资格预审办法对潜在投标人进行资格审查的" "" "编制资格预审文件、发布资格预审公告"
theorem rule_f89ec83c9176_12 (f : Key → Fact) :
    evaluate check_f89ec83c9176_12 f = .opposed ↔ Opposed check_f89ec83c9176_12 f :=
  opposed_iff _ _
example : probes check_f89ec83c9176_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第十四条（节选）　因特殊情况需要提前抽取的，应当经综合监督管理机构同意。
条件义务
-/
def check_f89ec83c9176_14 : Clause := .duty "因特殊情况需要提前抽取的" "" "经综合监督管理机构同意"
theorem rule_f89ec83c9176_14 (f : Key → Fact) :
    evaluate check_f89ec83c9176_14 f = .opposed ↔ Opposed check_f89ec83c9176_14 f :=
  opposed_iff _ _
example : probes check_f89ec83c9176_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第三十二条（节选）　新建收费公路的，建设单位应当在入口处安装超限检测设备。
条件义务
-/
def check_90ef4a6a5fc5_32 : Clause := .duty "新建收费公路的" "建设单位" "在入口处安装超限检测设备"
theorem rule_90ef4a6a5fc5_32 (f : Key → Fact) :
    evaluate check_90ef4a6a5fc5_32 f = .opposed ↔ Opposed check_90ef4a6a5fc5_32 f :=
  opposed_iff _ _
example : probes check_90ef4a6a5fc5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第二十条（节选）　审计组成员与被审计对象或者审计事项有利害关系的，应当主动申请回避。
条件义务
-/
def check_2db6416b9e89_20 : Clause := .duty "审计组成员与被审计对象或者审计事项有利害关系的" "" "主动申请回避"
theorem rule_2db6416b9e89_20 (f : Key → Fact) :
    evaluate check_2db6416b9e89_20 f = .opposed ↔ Opposed check_2db6416b9e89_20 f :=
  opposed_iff _ _
example : probes check_2db6416b9e89_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第三十条（节选）　公安机关交通管理部门对拖拉机驾驶员作出暂扣、吊销驾驶证处罚或者记分处理的，应当定期将处罚和记分情况通报有关农机监理机构。
条件义务
-/
def check_8b7b746f2e6a_30 : Clause := .duty "公安机关交通管理部门对拖拉机驾驶员作出暂扣、吊销驾驶证处罚或者记分处理的" "" "定期将处罚和记分情况通报有关农机监理机构"
theorem rule_8b7b746f2e6a_30 (f : Key → Fact) :
    evaluate check_8b7b746f2e6a_30 f = .opposed ↔ Opposed check_8b7b746f2e6a_30 f :=
  opposed_iff _ _
example : probes check_8b7b746f2e6a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第十四条（节选）　向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的，应当保证其下游最近的灌溉取水点的水质符合农田灌溉用水水质标准。
条件义务
-/
def check_aefc36a52986_14 : Clause := .duty "向农田灌溉渠道排放城镇污水以及未综合利用的畜禽养殖粪污、水产养殖尾水、农产品加工废水的" "" "保证其下游最近的灌溉取水点的水质符合农田灌溉用水水质标准"
theorem rule_aefc36a52986_14 (f : Key → Fact) :
    evaluate check_aefc36a52986_14 f = .opposed ↔ Opposed check_aefc36a52986_14 f :=
  opposed_iff _ _
example : probes check_aefc36a52986_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第二条（节选）　食品安全法律、法规对食用农产品的市场销售、有关质量安全标准的制定、有关安全信息的公布和农业投入品已经作出规定的，应当遵守其规定。
条件义务
-/
def check_c543ab12af9d_2 : Clause := .duty "食品安全法律、法规对食用农产品的市场销售、有关质量安全标准的制定、有关安全信息的公布和农业投入品已经作出规定的" "" "遵守其规定"
theorem rule_c543ab12af9d_2 (f : Key → Fact) :
    evaluate check_c543ab12af9d_2 f = .opposed ↔ Opposed check_c543ab12af9d_2 f :=
  opposed_iff _ _
example : probes check_c543ab12af9d_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三十条（节选）　法律、行政法规对畜禽产品的质量安全合格证明有特别规定的，应当遵守其规定。
条件义务
-/
def check_c543ab12af9d_30 : Clause := .duty "法律、行政法规对畜禽产品的质量安全合格证明有特别规定的" "" "遵守其规定"
theorem rule_c543ab12af9d_30 (f : Key → Fact) :
    evaluate check_c543ab12af9d_30 f = .opposed ↔ Opposed check_c543ab12af9d_30 f :=
  opposed_iff _ _
example : probes check_c543ab12af9d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第二十八条（节选）　县级人民政府应当相应安排配套补助资金，并与省安排的定额补助资金同步到位。
并列义务
-/
def check_d1ff492bedb4_28 : Clause := .both "县级人民政府" "相应安排配套补助资金" "与省安排的定额补助资金同步到位"
theorem rule_d1ff492bedb4_28 (f : Key → Fact) :
    evaluate check_d1ff492bedb4_28 f = .opposed ↔ Opposed check_d1ff492bedb4_28 f :=
  opposed_iff _ _
example : probes check_d1ff492bedb4_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第九条（节选）　引进国外新技术和新产品的，应当符合国家有关规定。
条件义务
-/
def check_93db01053232_9 : Clause := .duty "引进国外新技术和新产品的" "" "符合国家有关规定"
theorem rule_93db01053232_9 (f : Key → Fact) :
    evaluate check_93db01053232_9 f = .opposed ↔ Opposed check_93db01053232_9 f :=
  opposed_iff _ _
example : probes check_93db01053232_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第二十五条（节选）　农村集体经济组织成员结婚或者迁居后在迁入地取得承包地的，迁入地的集体经济组织应当告知迁出地的集体经济组织。
条件义务
-/
def check_5f82e110aae9_25 : Clause := .duty "农村集体经济组织成员结婚或者迁居后在迁入地取得承包地的" "迁入地的集体经济组织" "告知迁出地的集体经济组织"
theorem rule_5f82e110aae9_25 (f : Key → Fact) :
    evaluate check_5f82e110aae9_25 f = .opposed ↔ Opposed check_5f82e110aae9_25 f :=
  opposed_iff _ _
example : probes check_5f82e110aae9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第四十二条（节选）　承包方要求继续耕作其承包地的，应当提前通知发包方。
条件义务
-/
def check_5f82e110aae9_42 : Clause := .duty "承包方要求继续耕作其承包地的" "" "提前通知发包方"
theorem rule_5f82e110aae9_42 (f : Key → Fact) :
    evaluate check_5f82e110aae9_42 f = .opposed ↔ Opposed check_5f82e110aae9_42 f :=
  opposed_iff _ _
example : probes check_5f82e110aae9_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第五十一条（节选）　土地承包经营权证严重污损、毁坏、遗失的，承包方应当向乡级土地承包经营管理机构申请换发或者补发。
条件义务
-/
def check_5f82e110aae9_51 : Clause := .duty "土地承包经营权证严重污损、毁坏、遗失的" "承包方" "向乡级土地承包经营管理机构申请换发或者补发"
theorem rule_5f82e110aae9_51 (f : Key → Fact) :
    evaluate check_5f82e110aae9_51 f = .opposed ↔ Opposed check_5f82e110aae9_51 f :=
  opposed_iff _ _
example : probes check_5f82e110aae9_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十五条（节选）　国家计划投资的开发项目符合贫困地区条件的，应当向贫困地区倾斜。
条件义务
-/
def check_26c40f5c1c83_35 : Clause := .duty "国家计划投资的开发项目符合贫困地区条件的" "" "向贫困地区倾斜"
theorem rule_26c40f5c1c83_35 (f : Key → Fact) :
    evaluate check_26c40f5c1c83_35 f = .opposed ↔ Opposed check_26c40f5c1c83_35 f :=
  opposed_iff _ _
example : probes check_26c40f5c1c83_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第三十六条（节选）　扶贫项目符合政府采购和招投标要求的，应当按照规定实行政府采购和招投标。
条件义务
-/
def check_26c40f5c1c83_36 : Clause := .duty "扶贫项目符合政府采购和招投标要求的" "" "按照规定实行政府采购和招投标"
theorem rule_26c40f5c1c83_36 (f : Key → Fact) :
    evaluate check_26c40f5c1c83_36 f = .opposed ↔ Opposed check_26c40f5c1c83_36 f :=
  opposed_iff _ _
example : probes check_26c40f5c1c83_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第七条（节选）　农民对公示内容提出询问的，执收单位应当予以解答。
条件义务
-/
def check_b9f8042eab38_7 : Clause := .duty "农民对公示内容提出询问的" "执收单位" "予以解答"
theorem rule_b9f8042eab38_7 (f : Key → Fact) :
    evaluate check_b9f8042eab38_7 f = .opposed ↔ Opposed check_b9f8042eab38_7 f :=
  opposed_iff _ _
example : probes check_b9f8042eab38_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十条（节选）　召开村民代表会议讨论筹资筹劳事项的，村民委员会应当邀请村财务监督小组成员参加。
条件义务
-/
def check_b9f8042eab38_10 : Clause := .duty "召开村民代表会议讨论筹资筹劳事项的" "村民委员会" "邀请村财务监督小组成员参加"
theorem rule_b9f8042eab38_10 (f : Key → Fact) :
    evaluate check_b9f8042eab38_10 f = .opposed ↔ Opposed check_b9f8042eab38_10 f :=
  opposed_iff _ _
example : probes check_b9f8042eab38_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第二十三条（节选）　任何单位和个人发现动物染疫或者疑似染疫的，应当立即向所在地农业农村主管部门或者动物疫病预防控制机构报告。
条件义务
-/
def check_9375f55d4569_23 : Clause := .duty "任何单位和个人发现动物染疫或者疑似染疫的" "" "立即向所在地农业农村主管部门或者动物疫病预防控制机构报告"
theorem rule_9375f55d4569_23 (f : Key → Fact) :
    evaluate check_9375f55d4569_23 f = .opposed ↔ Opposed check_9375f55d4569_23 f :=
  opposed_iff _ _
example : probes check_9375f55d4569_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第二十五条（节选）　县级以上人民政府野生动物保护部门发现野生动物染疫或者疑似染疫的，应当及时处置并向同级农业农村主管部门和卫生健康部门通报。
条件义务
-/
def check_9375f55d4569_25 : Clause := .duty "县级以上人民政府野生动物保护部门发现野生动物染疫或者疑似染疫的" "" "及时处置并向同级农业农村主管部门和卫生健康部门通报"
theorem rule_9375f55d4569_25 (f : Key → Fact) :
    evaluate check_9375f55d4569_25 f = .opposed ↔ Opposed check_9375f55d4569_25 f :=
  opposed_iff _ _
example : probes check_9375f55d4569_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第十八条（节选）　法律、法规对违法行为已有处罚规定的，劳动和社会保障行政部门应当依照有关规定予以处罚。
条件义务
-/
def check_09dc49391441_18 : Clause := .duty "法律、法规对违法行为已有处罚规定的" "劳动和社会保障行政部门" "依照有关规定予以处罚"
theorem rule_09dc49391441_18 (f : Key → Fact) :
    evaluate check_09dc49391441_18 f = .opposed ↔ Opposed check_09dc49391441_18 f :=
  opposed_iff _ _
example : probes check_09dc49391441_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十五条（节选）　华侨依照规定参加公务员录用考试和其他招聘考试的，有关部门和单位不得增设报考条件和录（聘）用条件。
条件禁止
-/
def check_e4b29cf23f13_15 : Clause := .ban "华侨依照规定参加公务员录用考试和其他招聘考试的" "有关部门和单位" "增设报考条件和录（聘）用条件"
theorem rule_e4b29cf23f13_15 (f : Key → Fact) :
    evaluate check_e4b29cf23f13_15 f = .opposed ↔ Opposed check_e4b29cf23f13_15 f :=
  opposed_iff _ _
example : probes check_e4b29cf23f13_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十八条（节选）　定居国外的，应当至少每年向负责支付养老金的社会保险经办机构提供一次由中国驻其所在国的使馆、领馆或者由所在国公证机构出具的本人生存证明。
条件义务
-/
def check_e4b29cf23f13_18 : Clause := .duty "定居国外的" "" "至少每年向负责支付养老金的社会保险经办机构提供一次由中国驻其所在国的使馆、领馆或者由所在国公证机构出具的本人生存证明"
theorem rule_e4b29cf23f13_18 (f : Key → Fact) :
    evaluate check_e4b29cf23f13_18 f = .opposed ↔ Opposed check_e4b29cf23f13_18 f :=
  opposed_iff _ _
example : probes check_e4b29cf23f13_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第九条（节选）　选举委员会的组成人员被推荐为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_1baae04b3e56_9 : Clause := .duty "选举委员会的组成人员被推荐为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_1baae04b3e56_9 (f : Key → Fact) :
    evaluate check_1baae04b3e56_9 f = .opposed ↔ Opposed check_1baae04b3e56_9 f :=
  opposed_iff _ _
example : probes check_1baae04b3e56_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十八条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_1baae04b3e56_28 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_1baae04b3e56_28 (f : Key → Fact) :
    evaluate check_1baae04b3e56_28 f = .opposed ↔ Opposed check_1baae04b3e56_28 f :=
  opposed_iff _ _
example : probes check_1baae04b3e56_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_6a402c77fa88_3 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_6a402c77fa88_3 (f : Key → Fact) :
    evaluate check_6a402c77fa88_3 f = .opposed ↔ Opposed check_6a402c77fa88_3 f :=
  opposed_iff _ _
example : probes check_6a402c77fa88_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第三十六条（节选）　村（居）民委员会发现被申请人存在违反人身安全保护令行为的，应当及时向人民法院报告或者向公安机关报案。
条件义务
-/
def check_6a402c77fa88_36 : Clause := .duty "村（居）民委员会发现被申请人存在违反人身安全保护令行为的" "" "及时向人民法院报告或者向公安机关报案"
theorem rule_6a402c77fa88_36 (f : Key → Fact) :
    evaluate check_6a402c77fa88_36 f = .opposed ↔ Opposed check_6a402c77fa88_36 f :=
  opposed_iff _ _
example : probes check_6a402c77fa88_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第十条（节选）　有效期届满需要延续的，司法鉴定机构应当在届满三十日前提出延续申请。
条件义务
-/
def check_8d9affa2c75a_10 : Clause := .duty "有效期届满需要延续的" "司法鉴定机构" "在届满三十日前提出延续申请"
theorem rule_8d9affa2c75a_10 (f : Key → Fact) :
    evaluate check_8d9affa2c75a_10 f = .opposed ↔ Opposed check_8d9affa2c75a_10 f :=
  opposed_iff _ _
example : probes check_8d9affa2c75a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第三十九条（节选）　司法鉴定人确因法律规定的情形不能出庭作证的，应当经人民法院许可。
条件义务
-/
def check_8d9affa2c75a_39 : Clause := .duty "司法鉴定人确因法律规定的情形不能出庭作证的" "" "经人民法院许可"
theorem rule_8d9affa2c75a_39 (f : Key → Fact) :
    evaluate check_8d9affa2c75a_39 f = .opposed ↔ Opposed check_8d9affa2c75a_39 f :=
  opposed_iff _ _
example : probes check_8d9affa2c75a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第四十条（节选）　人民法院通知司法鉴定人出庭作证的，应当依法在开庭前将通知书送达司法鉴定机构。
条件义务
-/
def check_8d9affa2c75a_40 : Clause := .duty "人民法院通知司法鉴定人出庭作证的" "" "依法在开庭前将通知书送达司法鉴定机构"
theorem rule_8d9affa2c75a_40 (f : Key → Fact) :
    evaluate check_8d9affa2c75a_40 f = .opposed ↔ Opposed check_8d9affa2c75a_40 f :=
  opposed_iff _ _
example : probes check_8d9affa2c75a_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第四十一条（节选）　司法鉴定人及其近亲属因鉴定执业活动、出庭作证而受到人身安全威胁的，相关机关应当依法及时采取必要的保护措施。
条件义务
-/
def check_8d9affa2c75a_41 : Clause := .duty "司法鉴定人及其近亲属因鉴定执业活动、出庭作证而受到人身安全威胁的" "相关机关" "依法及时采取必要的保护措施"
theorem rule_8d9affa2c75a_41 (f : Key → Fact) :
    evaluate check_8d9affa2c75a_41 f = .opposed ↔ Opposed check_8d9affa2c75a_41 f :=
  opposed_iff _ _
example : probes check_8d9affa2c75a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十九条（节选）　提请任命的，应当附有拟任命人员的简历及德、能、勤、绩、廉方面的情况、提名理由、任前公示情况或者其他需要说明的材料。
条件义务
-/
def check_6d0701d9bc1f_29 : Clause := .duty "提请任命的" "" "附有拟任命人员的简历及德、能、勤、绩、廉方面的情况、提名理由、任前公示情况或者其他需要说明的材料"
theorem rule_6d0701d9bc1f_29 (f : Key → Fact) :
    evaluate check_6d0701d9bc1f_29 f = .opposed ↔ Opposed check_6d0701d9bc1f_29 f :=
  opposed_iff _ _
example : probes check_6d0701d9bc1f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第五十三条（节选）　人大常委会任命的国家机关工作人员受到政务处分的，提请机关应当及时向本级人大常委会报备。
条件义务
-/
def check_6d0701d9bc1f_53 : Clause := .duty "人大常委会任命的国家机关工作人员受到政务处分的" "提请机关" "及时向本级人大常委会报备"
theorem rule_6d0701d9bc1f_53 (f : Key → Fact) :
    evaluate check_6d0701d9bc1f_53 f = .opposed ↔ Opposed check_6d0701d9bc1f_53 f :=
  opposed_iff _ _
example : probes check_6d0701d9bc1f_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第五十五条（节选）　提起土壤环境污染公益诉讼的社会组织和因土壤环境污染受到损害的当事人向人民法院提起诉讼的，负有土壤污染防治监督管理职责的部门和有关社会团体应当在确定污染源、污染范围以及污染造成的损失等事故调查方面为其提供支持。
条件义务
-/
def check_b306c911ce54_55 : Clause := .duty "提起土壤环境污染公益诉讼的社会组织和因土壤环境污染受到损害的当事人向人民法院提起诉讼的" "负有土壤污染防治监督管理职责的部门和有关社会团体" "在确定污染源、污染范围以及污染造成的损失等事故调查方面为其提供支持"
theorem rule_b306c911ce54_55 (f : Key → Fact) :
    evaluate check_b306c911ce54_55 f = .opposed ↔ Opposed check_b306c911ce54_55 f :=
  opposed_iff _ _
example : probes check_b306c911ce54_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第十五条（节选）　治理方案有重大改变的，必须经原审批的自然资源主管部门同意。
条件义务
-/
def check_0c3a3bae48f9_15 : Clause := .duty "治理方案有重大改变的" "" "经原审批的自然资源主管部门同意"
theorem rule_0c3a3bae48f9_15 (f : Key → Fact) :
    evaluate check_0c3a3bae48f9_15 f = .opposed ↔ Opposed check_0c3a3bae48f9_15 f :=
  opposed_iff _ _
example : probes check_0c3a3bae48f9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第十三条（节选）　不按有关规定汇交地质资料的，不得申请新的勘查项目。
条件禁止
-/
def check_f9b96ddbc9d3_13 : Clause := .ban "不按有关规定汇交地质资料的" "" "申请新的勘查项目"
theorem rule_f9b96ddbc9d3_13 (f : Key → Fact) :
    evaluate check_f9b96ddbc9d3_13 f = .opposed ↔ Opposed check_f9b96ddbc9d3_13 f :=
  opposed_iff _ _
example : probes check_f9b96ddbc9d3_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第三十四条（节选）　规划条件变更涉及控制性详细规划强制性内容的，应当先修改控制性详细规划。
条件义务
-/
def check_8182a9dcd187_34 : Clause := .duty "规划条件变更涉及控制性详细规划强制性内容的" "" "先修改控制性详细规划"
theorem rule_8182a9dcd187_34 (f : Key → Fact) :
    evaluate check_8182a9dcd187_34 f = .opposed ↔ Opposed check_8182a9dcd187_34 f :=
  opposed_iff _ _
example : probes check_8182a9dcd187_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第十六条（节选）　规划区域内道路、广场、绿地、建筑物、构筑物等设置景观灯光设施的，应当符合城市照明规划要求。
条件义务
-/
def check_9cd7a1ce2d4c_16 : Clause := .duty "规划区域内道路、广场、绿地、建筑物、构筑物等设置景观灯光设施的" "" "符合城市照明规划要求"
theorem rule_9cd7a1ce2d4c_16 (f : Key → Fact) :
    evaluate check_9cd7a1ce2d4c_16 f = .opposed ↔ Opposed check_9cd7a1ce2d4c_16 f :=
  opposed_iff _ _
example : probes check_9cd7a1ce2d4c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第十七条（节选）　画面污损、字体残缺、灯光显示不完整等影响市容的，应当及时维修或者更换。
条件义务
-/
def check_9cd7a1ce2d4c_17 : Clause := .duty "画面污损、字体残缺、灯光显示不完整等影响市容的" "" "及时维修或者更换"
theorem rule_9cd7a1ce2d4c_17 (f : Key → Fact) :
    evaluate check_9cd7a1ce2d4c_17 f = .opposed ↔ Opposed check_9cd7a1ce2d4c_17 f :=
  opposed_iff _ _
example : probes check_9cd7a1ce2d4c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第二十八条（节选）　从事城市生活垃圾经营性清扫、收集、运输、处理服务的，应当经所在城市的市容环卫主管部门审批。
条件义务
-/
def check_9cd7a1ce2d4c_28 : Clause := .duty "从事城市生活垃圾经营性清扫、收集、运输、处理服务的" "" "经所在城市的市容环卫主管部门审批"
theorem rule_9cd7a1ce2d4c_28 (f : Key → Fact) :
    evaluate check_9cd7a1ce2d4c_28 f = .opposed ↔ Opposed check_9cd7a1ce2d4c_28 f :=
  opposed_iff _ _
example : probes check_9cd7a1ce2d4c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_8d89cff50cae_11 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_8d89cff50cae_11 (f : Key → Fact) :
    evaluate check_8d89cff50cae_11 f = .opposed ↔ Opposed check_8d89cff50cae_11 f :=
  opposed_iff _ _
example : probes check_8d89cff50cae_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第四十二条（节选）　新建、改建、扩建建筑物对水压要求超过城镇供水管网水压标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_8d89cff50cae_42 : Clause := .duty "新建、改建、扩建建筑物对水压要求超过城镇供水管网水压标准的" "建设单位" "配套建设二次供水设施"
theorem rule_8d89cff50cae_42 (f : Key → Fact) :
    evaluate check_8d89cff50cae_42 f = .opposed ↔ Opposed check_8d89cff50cae_42 f :=
  opposed_iff _ _
example : probes check_8d89cff50cae_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第三十三条（节选）　省、市级人民政府应当划定、公布高污染燃料禁燃区，并根据大气环境质量改善目标逐步扩大范围。
并列义务
-/
def check_5be3f7717b57_33 : Clause := .both "省、市级人民政府" "划定、公布高污染燃料禁燃区" "根据大气环境质量改善目标逐步扩大范围"
theorem rule_5be3f7717b57_33 (f : Key → Fact) :
    evaluate check_5be3f7717b57_33 f = .opposed ↔ Opposed check_5be3f7717b57_33 f :=
  opposed_iff _ _
example : probes check_5be3f7717b57_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第二十五条（节选）　进行抚育性采伐的，天然林经营者应当依法申请林木采伐许可。
条件义务
-/
def check_a4ed74d30762_25 : Clause := .duty "进行抚育性采伐的" "天然林经营者" "依法申请林木采伐许可"
theorem rule_a4ed74d30762_25 (f : Key → Fact) :
    evaluate check_a4ed74d30762_25 f = .opposed ↔ Opposed check_a4ed74d30762_25 f :=
  opposed_iff _ _
example : probes check_a4ed74d30762_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第二十三条（节选）　学校安全保卫人员发现进入校园的人员有危害校园安全的行为或者非法携带危险物品的，应当及时制止。
条件义务
-/
def check_baff3bd55a11_23 : Clause := .duty "学校安全保卫人员发现进入校园的人员有危害校园安全的行为或者非法携带危险物品的" "" "及时制止"
theorem rule_baff3bd55a11_23 (f : Key → Fact) :
    evaluate check_baff3bd55a11_23 f = .opposed ↔ Opposed check_baff3bd55a11_23 f :=
  opposed_iff _ _
example : probes check_baff3bd55a11_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第三十条（节选）　中小学校、幼儿园集中用餐的，应当实行分餐制度。
条件义务
-/
def check_baff3bd55a11_30 : Clause := .duty "中小学校、幼儿园集中用餐的" "" "实行分餐制度"
theorem rule_baff3bd55a11_30 (f : Key → Fact) :
    evaluate check_baff3bd55a11_30 f = .opposed ↔ Opposed check_baff3bd55a11_30 f :=
  opposed_iff _ _
example : probes check_baff3bd55a11_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第三十六条（节选）　学校组织学生校外实习的，应当在实习前对实习学生进行安全教育。
条件义务
-/
def check_baff3bd55a11_36 : Clause := .duty "学校组织学生校外实习的" "" "在实习前对实习学生进行安全教育"
theorem rule_baff3bd55a11_36 (f : Key → Fact) :
    evaluate check_baff3bd55a11_36 f = .opposed ↔ Opposed check_baff3bd55a11_36 f :=
  opposed_iff _ _
example : probes check_baff3bd55a11_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第三十二条（节选）　已经建成的，应当进行安全风险评估并开展治理。
条件义务
-/
def check_aada10e7d458_32 : Clause := .duty "已经建成的" "" "进行安全风险评估并开展治理"
theorem rule_aada10e7d458_32 (f : Key → Fact) :
    evaluate check_aada10e7d458_32 f = .opposed ↔ Opposed check_aada10e7d458_32 f :=
  opposed_iff _ _
example : probes check_aada10e7d458_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第三十三条（节选）　已经建成的，应当每五年进行一次整体性安全风险评价。
条件义务
-/
def check_aada10e7d458_33 : Clause := .duty "已经建成的" "" "每五年进行一次整体性安全风险评价"
theorem rule_aada10e7d458_33 (f : Key → Fact) :
    evaluate check_aada10e7d458_33 f = .opposed ↔ Opposed check_aada10e7d458_33 f :=
  opposed_iff _ _
example : probes check_aada10e7d458_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第四十二条（节选）　存在可能严重危及人员安全的重大隐患或者隐患无法排除的，应当及时报告相关单位或者乡镇人民政府、街道办事处。
条件义务
-/
def check_aada10e7d458_42 : Clause := .duty "存在可能严重危及人员安全的重大隐患或者隐患无法排除的" "" "及时报告相关单位或者乡镇人民政府、街道办事处"
theorem rule_aada10e7d458_42 (f : Key → Fact) :
    evaluate check_aada10e7d458_42 f = .opposed ↔ Opposed check_aada10e7d458_42 f :=
  opposed_iff _ _
example : probes check_aada10e7d458_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第十九条（节选）　未办理登记的，不得对外开放、组织开展宗教活动。
条件禁止
-/
def check_eb60720ae008_19 : Clause := .ban "未办理登记的" "" "对外开放、组织开展宗教活动"
theorem rule_eb60720ae008_19 (f : Key → Fact) :
    evaluate check_eb60720ae008_19 f = .opposed ↔ Opposed check_eb60720ae008_19 f :=
  opposed_iff _ _
example : probes check_eb60720ae008_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第二十一条（节选）　宗教活动场所的名称、地址、负责人等登记内容发生变化的，应当及时向原登记管理机关申请变更登记。
条件义务
-/
def check_eb60720ae008_21 : Clause := .duty "宗教活动场所的名称、地址、负责人等登记内容发生变化的" "" "及时向原登记管理机关申请变更登记"
theorem rule_eb60720ae008_21 (f : Key → Fact) :
    evaluate check_eb60720ae008_21 f = .opposed ↔ Opposed check_eb60720ae008_21 f :=
  opposed_iff _ _
example : probes check_eb60720ae008_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第二十八条（节选）　有关部门到景区内的宗教活动场所依法执行公务的，景区管理组织应当予以配合。
条件义务
-/
def check_eb60720ae008_28 : Clause := .duty "有关部门到景区内的宗教活动场所依法执行公务的" "景区管理组织" "予以配合"
theorem rule_eb60720ae008_28 (f : Key → Fact) :
    evaluate check_eb60720ae008_28 f = .opposed ↔ Opposed check_eb60720ae008_28 f :=
  opposed_iff _ _
example : probes check_eb60720ae008_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第三十二条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
条件禁止
-/
def check_eb60720ae008_32 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事活动"
theorem rule_eb60720ae008_32 (f : Key → Fact) :
    evaluate check_eb60720ae008_32 f = .opposed ↔ Opposed check_eb60720ae008_32 f :=
  opposed_iff _ _
example : probes check_eb60720ae008_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第八条（节选）　产品质量检验机构必须依法设立，并具备相应的检测条件和能力。
并列义务
-/
def check_eb8144c73feb_8 : Clause := .both "产品质量检验机构" "依法设立" "具备相应的检测条件和能力"
theorem rule_eb8144c73feb_8 (f : Key → Fact) :
    evaluate check_eb8144c73feb_8 f = .opposed ↔ Opposed check_eb8144c73feb_8 f :=
  opposed_iff _ _
example : probes check_eb8144c73feb_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第十二条（节选）　投资建设主体未执行国家和省有关规定的，规划、建设、房产等部门不得办理其建设项目规划、施工和房产的发证手续。
条件禁止
-/
def check_fdfd2162f3a1_12 : Clause := .ban "投资建设主体未执行国家和省有关规定的" "规划、建设、房产等部门" "办理其建设项目规划、施工和房产的发证手续"
theorem rule_fdfd2162f3a1_12 (f : Key → Fact) :
    evaluate check_fdfd2162f3a1_12 f = .opposed ↔ Opposed check_fdfd2162f3a1_12 f :=
  opposed_iff _ _
example : probes check_fdfd2162f3a1_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十九条（节选）　收到举报的部门应当依照职权及时调查处理，并依法保护举报人不受打击报复。
并列义务
-/
def check_b2205d435db5_19 : Clause := .both "收到举报的部门" "依照职权及时调查处理" "依法保护举报人不受打击报复"
theorem rule_b2205d435db5_19 (f : Key → Fact) :
    evaluate check_b2205d435db5_19 f = .opposed ↔ Opposed check_b2205d435db5_19 f :=
  opposed_iff _ _
example : probes check_b2205d435db5_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第十六条（节选）　通过协议定价的，应当在本单位公示科技成果名称和拟交易价格。
条件义务
-/
def check_3c92c55ac398_16 : Clause := .duty "通过协议定价的" "" "在本单位公示科技成果名称和拟交易价格"
theorem rule_3c92c55ac398_16 (f : Key → Fact) :
    evaluate check_3c92c55ac398_16 f = .opposed ↔ Opposed check_3c92c55ac398_16 f :=
  opposed_iff _ _
example : probes check_3c92c55ac398_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第五十四条（节选）　代表对答复不满意的，有关机关、组织应当按照有关规定重新办理。
条件义务
-/
def check_8ce4bcdbcd26_54 : Clause := .duty "代表对答复不满意的" "有关机关、组织" "按照有关规定重新办理"
theorem rule_8ce4bcdbcd26_54 (f : Key → Fact) :
    evaluate check_8ce4bcdbcd26_54 f = .opposed ↔ Opposed check_8ce4bcdbcd26_54 f :=
  opposed_iff _ _
example : probes check_8ce4bcdbcd26_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第六十条（节选）　代表迁出、调离本行政区域或者居住地、工作单位、联系方式等发生变化的，应当及时告知本级和原选举单位的人民代表大会常务委员会工作机构或者乡、民族乡、镇的人民代表大会主席或者副主席。
条件义务
-/
def check_8ce4bcdbcd26_60 : Clause := .duty "代表迁出、调离本行政区域或者居住地、工作单位、联系方式等发生变化的" "" "及时告知本级和原选举单位的人民代表大会常务委员会工作机构或者乡、民族乡、镇的人民代表大会主席或者副主席"
theorem rule_8ce4bcdbcd26_60 (f : Key → Fact) :
    evaluate check_8ce4bcdbcd26_60 f = .opposed ↔ Opposed check_8ce4bcdbcd26_60 f :=
  opposed_iff _ _
example : probes check_8ce4bcdbcd26_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第四条（节选）　乡镇人民政府以及村民委员会应当为农民专业合作社的设立、发展以及生产经营活动提供相应的便利和服务，并依法协助调解和处理生产经营中的矛盾纠纷。
并列义务
-/
def check_a62a4bae143c_4 : Clause := .both "乡镇人民政府以及村民委员会" "为农民专业合作社的设立、发展以及生产经营活动提供相应的便利和服务" "依法协助调解和处理生产经营中的矛盾纠纷"
theorem rule_a62a4bae143c_4 (f : Key → Fact) :
    evaluate check_a62a4bae143c_4 f = .opposed ↔ Opposed check_a62a4bae143c_4 f :=
  opposed_iff _ _
example : probes check_a62a4bae143c_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第六条（节选）　省人民政府农业农村主管部门应当每年拟定有关农民专业合作社工作的培训计划，并组织实施。
并列义务
-/
def check_a62a4bae143c_6 : Clause := .both "省人民政府农业农村主管部门" "每年拟定有关农民专业合作社工作的培训计划" "组织实施"
theorem rule_a62a4bae143c_6 (f : Key → Fact) :
    evaluate check_a62a4bae143c_6 f = .opposed ↔ Opposed check_a62a4bae143c_6 f :=
  opposed_iff _ _
example : probes check_a62a4bae143c_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第六条（节选）　人民政府、人民法院和人民检察院向常务委员会要求报告专项工作的，应当以书面形式提出并说明理由。
条件义务
-/
def check_7398f4c8ec8c_6 : Clause := .duty "人民政府、人民法院和人民检察院向常务委员会要求报告专项工作的" "" "以书面形式提出并说明理由"
theorem rule_7398f4c8ec8c_6 (f : Key → Fact) :
    evaluate check_7398f4c8ec8c_6 f = .opposed ↔ Opposed check_7398f4c8ec8c_6 f :=
  opposed_iff _ _
example : probes check_7398f4c8ec8c_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第二十一条（节选）　规划经中期评估需要调整的，人民政府应当将调整方案提请本级常务委员会审查和批准。
条件义务
-/
def check_7398f4c8ec8c_21 : Clause := .duty "规划经中期评估需要调整的" "人民政府" "将调整方案提请本级常务委员会审查和批准"
theorem rule_7398f4c8ec8c_21 (f : Key → Fact) :
    evaluate check_7398f4c8ec8c_21 f = .opposed ↔ Opposed check_7398f4c8ec8c_21 f :=
  opposed_iff _ _
example : probes check_7398f4c8ec8c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第九条（节选）　汉语文出版物中需要使用外国语言文字的，应当用国家通用语言文字作必要的注释。
条件义务
-/
def check_bedfb3cb109e_9 : Clause := .duty "汉语文出版物中需要使用外国语言文字的" "" "用国家通用语言文字作必要的注释"
theorem rule_bedfb3cb109e_9 (f : Key → Fact) :
    evaluate check_bedfb3cb109e_9 f = .opposed ↔ Opposed check_bedfb3cb109e_9 f :=
  opposed_iff _ _
example : probes check_bedfb3cb109e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十一条（节选）　确需使用外国文字的，应当在显著位置用规范汉字注释。
条件义务
-/
def check_bedfb3cb109e_11 : Clause := .duty "确需使用外国文字的" "" "在显著位置用规范汉字注释"
theorem rule_bedfb3cb109e_11 (f : Key → Fact) :
    evaluate check_bedfb3cb109e_11 f = .opposed ↔ Opposed check_bedfb3cb109e_11 f :=
  opposed_iff _ _
example : probes check_bedfb3cb109e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第十八条（节选）　因情势变化确需调整的，应当按照原审批程序报送审批。
条件义务
-/
def check_34a2ba448c9c_18 : Clause := .duty "因情势变化确需调整的" "" "按照原审批程序报送审批"
theorem rule_34a2ba448c9c_18 (f : Key → Fact) :
    evaluate check_34a2ba448c9c_18 f = .opposed ↔ Opposed check_34a2ba448c9c_18 f :=
  opposed_iff _ _
example : probes check_34a2ba448c9c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第二十五条（节选）　国防动员潜力专项统计调查涉及国家秘密的，应当遵守国家保密规定。
条件义务
-/
def check_34a2ba448c9c_25 : Clause := .duty "国防动员潜力专项统计调查涉及国家秘密的" "" "遵守国家保密规定"
theorem rule_34a2ba448c9c_25 (f : Key → Fact) :
    evaluate check_34a2ba448c9c_25 f = .opposed ↔ Opposed check_34a2ba448c9c_25 f :=
  opposed_iff _ _
example : probes check_34a2ba448c9c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第二十八条（节选）　联系方式发生变化的，应当及时报告变更情况。
条件义务
-/
def check_34a2ba448c9c_28 : Clause := .duty "联系方式发生变化的" "" "及时报告变更情况"
theorem rule_34a2ba448c9c_28 (f : Key → Fact) :
    evaluate check_34a2ba448c9c_28 f = .opposed ↔ Opposed check_34a2ba448c9c_28 f :=
  opposed_iff _ _
example : probes check_34a2ba448c9c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第十八条（节选）　接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果。
并列义务
-/
def check_404c86af48be_18 : Clause := .both "接到投诉的有关单位和国家机关" "及时处理" "书面告知处理结果"
theorem rule_404c86af48be_18 (f : Key → Fact) :
    evaluate check_404c86af48be_18 f = .opposed ↔ Opposed check_404c86af48be_18 f :=
  opposed_iff _ _
example : probes check_404c86af48be_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第十九条（节选）　涉及女职工权益保护事项的，应当有女职工代表参加。
条件义务
-/
def check_6d2ca807370c_19 : Clause := .duty "涉及女职工权益保护事项的" "" "有女职工代表参加"
theorem rule_6d2ca807370c_19 (f : Key → Fact) :
    evaluate check_6d2ca807370c_19 f = .opposed ↔ Opposed check_6d2ca807370c_19 f :=
  opposed_iff _ _
example : probes check_6d2ca807370c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十九条（节选）　未经审查批准的，不得发布。
条件禁止
-/
def check_926344260f0c_19 : Clause := .ban "未经审查批准的" "" "发布"
theorem rule_926344260f0c_19 (f : Key → Fact) :
    evaluate check_926344260f0c_19 f = .opposed ↔ Opposed check_926344260f0c_19 f :=
  opposed_iff _ _
example : probes check_926344260f0c_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第七条（节选）　华侨要求回本省定居的，应当按照《中华人民共和国归侨侨眷权益保护法实施办法》的规定办理有关手续。
条件义务
-/
def check_51376753f2ce_7 : Clause := .duty "华侨要求回本省定居的" "" "按照《中华人民共和国归侨侨眷权益保护法实施办法》的规定办理有关手续"
theorem rule_51376753f2ce_7 (f : Key → Fact) :
    evaluate check_51376753f2ce_7 f = .opposed ↔ Opposed check_51376753f2ce_7 f :=
  opposed_iff _ _
example : probes check_51376753f2ce_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十条（节选）　归侨、侨眷在本省就业的，各级人民政府及其有关部门应当在职业培训、向用人单位推荐等方面对其予以扶持和帮助。
条件义务
-/
def check_51376753f2ce_20 : Clause := .duty "归侨、侨眷在本省就业的" "各级人民政府及其有关部门" "在职业培训、向用人单位推荐等方面对其予以扶持和帮助"
theorem rule_51376753f2ce_20 (f : Key → Fact) :
    evaluate check_51376753f2ce_20 f = .opposed ↔ Opposed check_51376753f2ce_20 f :=
  opposed_iff _ _
example : probes check_51376753f2ce_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十二条（节选）　文物行政部门应当向社会提供必要的文物资源信息，并对文物利用进行指导和监督。
并列义务
-/
def check_803b2cd5f430_22 : Clause := .both "文物行政部门" "向社会提供必要的文物资源信息" "对文物利用进行指导和监督"
theorem rule_803b2cd5f430_22 (f : Key → Fact) :
    evaluate check_803b2cd5f430_22 f = .opposed ↔ Opposed check_803b2cd5f430_22 f :=
  opposed_iff _ _
example : probes check_803b2cd5f430_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十三条（节选）　依法设立的拍卖企业经营文物拍卖的，应当取得省文物行政部门颁发的文物拍卖许可证。
条件义务
-/
def check_803b2cd5f430_23 : Clause := .duty "依法设立的拍卖企业经营文物拍卖的" "" "取得省文物行政部门颁发的文物拍卖许可证"
theorem rule_803b2cd5f430_23 (f : Key → Fact) :
    evaluate check_803b2cd5f430_23 f = .opposed ↔ Opposed check_803b2cd5f430_23 f :=
  opposed_iff _ _
example : probes check_803b2cd5f430_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第十八条（节选）　村民会议或者村民代表会议过半数成员认为会议主持人与讨论的内容有利害关系、可能对会议决定产生不利影响的，村民委员会应当另行确定主持人。
条件义务
-/
def check_d83a689ed2cf_18 : Clause := .duty "村民会议或者村民代表会议过半数成员认为会议主持人与讨论的内容有利害关系、可能对会议决定产生不利影响的" "村民委员会" "另行确定主持人"
theorem rule_d83a689ed2cf_18 (f : Key → Fact) :
    evaluate check_d83a689ed2cf_18 f = .opposed ↔ Opposed check_d83a689ed2cf_18 f :=
  opposed_iff _ _
example : probes check_d83a689ed2cf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第三十三条（节选）　达不到规定比例的，用人单位应当按年度缴纳残疾人就业保障金。
条件义务
-/
def check_b335d74bc9ca_33 : Clause := .duty "达不到规定比例的" "用人单位" "按年度缴纳残疾人就业保障金"
theorem rule_b335d74bc9ca_33 (f : Key → Fact) :
    evaluate check_b335d74bc9ca_33 f = .opposed ↔ Opposed check_b335d74bc9ca_33 f :=
  opposed_iff _ _
example : probes check_b335d74bc9ca_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十二条（节选）　医疗保健机构怀疑胎儿患有与性别有关的疾病确需进行性别鉴定的，必须报县以上卫生健康主管部门批准后方可进行。
条件义务
-/
def check_55aa4e3a1c75_12 : Clause := .duty "医疗保健机构怀疑胎儿患有与性别有关的疾病确需进行性别鉴定的" "" "报县以上卫生健康主管部门批准后方可进行"
theorem rule_55aa4e3a1c75_12 (f : Key → Fact) :
    evaluate check_55aa4e3a1c75_12 f = .opposed ↔ Opposed check_55aa4e3a1c75_12 f :=
  opposed_iff _ _
example : probes check_55aa4e3a1c75_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十七条（节选）　上级水行政主管部门发现下级水行政主管部门在履行监督检查职责时有违法或者失职行为的，应当责令其限期改正或者直接查处。
条件义务
-/
def check_516d8b90dda1_37 : Clause := .duty "上级水行政主管部门发现下级水行政主管部门在履行监督检查职责时有违法或者失职行为的" "" "责令其限期改正或者直接查处"
theorem rule_516d8b90dda1_37 (f : Key → Fact) :
    evaluate check_516d8b90dda1_37 f = .opposed ↔ Opposed check_516d8b90dda1_37 f :=
  opposed_iff _ _
example : probes check_516d8b90dda1_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第九条（节选）　使用全民所有的水域、滩涂从事养殖生产的，应当依法申请领取养殖证。
条件义务
-/
def check_0cb718d21210_9 : Clause := .duty "使用全民所有的水域、滩涂从事养殖生产的" "" "依法申请领取养殖证"
theorem rule_0cb718d21210_9 (f : Key → Fact) :
    evaluate check_0cb718d21210_9 f = .opposed ↔ Opposed check_0cb718d21210_9 f :=
  opposed_iff _ _
example : probes check_0cb718d21210_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第十二条（节选）　因特殊情况不能保证最低水位线的，湖泊、水库的有关管理单位应当通知渔业行政主管部门及时采取补救措施。
条件义务
-/
def check_0cb718d21210_12 : Clause := .duty "因特殊情况不能保证最低水位线的" "湖泊、水库的有关管理单位" "通知渔业行政主管部门及时采取补救措施"
theorem rule_0cb718d21210_12 (f : Key → Fact) :
    evaluate check_0cb718d21210_12 f = .opposed ↔ Opposed check_0cb718d21210_12 f :=
  opposed_iff _ _
example : probes check_0cb718d21210_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第二十二条（节选）　寄递、异地携带烟草制品、烟叶及电子烟产品、雾化物、电子烟用烟碱的，不得超过国务院有关主管部门规定的限量。
条件禁止
-/
def check_2ebef7767791_22 : Clause := .ban "寄递、异地携带烟草制品、烟叶及电子烟产品、雾化物、电子烟用烟碱的" "" "超过国务院有关主管部门规定的限量"
theorem rule_2ebef7767791_22 (f : Key → Fact) :
    evaluate check_2ebef7767791_22 f = .opposed ↔ Opposed check_2ebef7767791_22 f :=
  opposed_iff _ _
example : probes check_2ebef7767791_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第二十三条（节选）　以营利为目的储存烟草制品的，应当持有合法有效证明。
条件义务
-/
def check_2ebef7767791_23 : Clause := .duty "以营利为目的储存烟草制品的" "" "持有合法有效证明"
theorem rule_2ebef7767791_23 (f : Key → Fact) :
    evaluate check_2ebef7767791_23 f = .opposed ↔ Opposed check_2ebef7767791_23 f :=
  opposed_iff _ _
example : probes check_2ebef7767791_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第十五条（节选）　矿山企业的主要负责人必须具备与本单位所从事的生产经营活动相适应的安全生产知识和管理能力，并经安全生产监督管理部门考核合格。
并列义务
-/
def check_1b9e4bea41df_15 : Clause := .both "矿山企业的主要负责人" "具备与本单位所从事的生产经营活动相适应的安全生产知识和管理能力" "经安全生产监督管理部门考核合格"
theorem rule_1b9e4bea41df_15 (f : Key → Fact) :
    evaluate check_1b9e4bea41df_15 f = .opposed ↔ Opposed check_1b9e4bea41df_15 f :=
  opposed_iff _ _
example : probes check_1b9e4bea41df_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第十四条（节选）　老年人主张合法权益有困难的，其所在乡级人民政府、街道办事处和村（居）民委员会应当提供帮助。
条件义务
-/
def check_ae7d3f2562ee_14 : Clause := .duty "老年人主张合法权益有困难的" "其所在乡级人民政府、街道办事处和村（居）民委员会" "提供帮助"
theorem rule_ae7d3f2562ee_14 (f : Key → Fact) :
    evaluate check_ae7d3f2562ee_14 f = .opposed ↔ Opposed check_ae7d3f2562ee_14 f :=
  opposed_iff _ _
example : probes check_ae7d3f2562ee_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第六条（节选）　各级人民政府及其教育、劳动和社会保障行政部门应当加强对各类职业学校、职业培训机构的管理和服务，并充分发挥公办职业学校、培训机构在公平办学、规范办学、提高办学质量方面的引导作用。
并列义务
-/
def check_f1126cabf11c_6 : Clause := .both "各级人民政府及其教育、劳动和社会保障行政部门" "加强对各类职业学校、职业培训机构的管理和服务" "充分发挥公办职业学校、培训机构在公平办学、规范办学、提高办学质量方面的引导作用"
theorem rule_f1126cabf11c_6 (f : Key → Fact) :
    evaluate check_f1126cabf11c_6 f = .opposed ↔ Opposed check_f1126cabf11c_6 f :=
  opposed_iff _ _
example : probes check_f1126cabf11c_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第十三条（节选）　职业学校和职业培训机构应当依法接纳残疾学生，并安排好其学习和生活。
并列义务
-/
def check_f1126cabf11c_13 : Clause := .both "职业学校和职业培训机构" "依法接纳残疾学生" "安排好其学习和生活"
theorem rule_f1126cabf11c_13 (f : Key → Fact) :
    evaluate check_f1126cabf11c_13 f = .opposed ↔ Opposed check_f1126cabf11c_13 f :=
  opposed_iff _ _
example : probes check_f1126cabf11c_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第二十三条（节选）　规划部门审批时认为可能对道路交通安全、畅通造成重大不利影响的，应当征求公安机关交通管理部门的意见。
条件义务
-/
def check_c95c89e21102_23 : Clause := .duty "规划部门审批时认为可能对道路交通安全、畅通造成重大不利影响的" "" "征求公安机关交通管理部门的意见"
theorem rule_c95c89e21102_23 (f : Key → Fact) :
    evaluate check_c95c89e21102_23 f = .opposed ↔ Opposed check_c95c89e21102_23 f :=
  opposed_iff _ _
example : probes check_c95c89e21102_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第三十二条（节选）　搭载学龄前儿童的，应当使用安全座椅。
条件义务
-/
def check_c95c89e21102_32 : Clause := .duty "搭载学龄前儿童的" "" "使用安全座椅"
theorem rule_c95c89e21102_32 (f : Key → Fact) :
    evaluate check_c95c89e21102_32 f = .opposed ↔ Opposed check_c95c89e21102_32 f :=
  opposed_iff _ _
example : probes check_c95c89e21102_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四十一条（节选）　医疗机构因医务人员、技术或者设备条件限制无法实施救护的，应当派出医务人员转送到有救护条件的医院抢救。
条件义务
-/
def check_c95c89e21102_41 : Clause := .duty "医疗机构因医务人员、技术或者设备条件限制无法实施救护的" "" "派出医务人员转送到有救护条件的医院抢救"
theorem rule_c95c89e21102_41 (f : Key → Fact) :
    evaluate check_c95c89e21102_41 f = .opposed ↔ Opposed check_c95c89e21102_41 f :=
  opposed_iff _ _
example : probes check_c95c89e21102_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四十二条（节选）　因延时支付或者垫付造成后果的，承保的保险公司应当承担相应的法律责任。
条件义务
-/
def check_c95c89e21102_42 : Clause := .duty "因延时支付或者垫付造成后果的" "承保的保险公司" "承担相应的法律责任"
theorem rule_c95c89e21102_42 (f : Key → Fact) :
    evaluate check_c95c89e21102_42 f = .opposed ↔ Opposed check_c95c89e21102_42 f :=
  opposed_iff _ _
example : probes check_c95c89e21102_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十二条（节选）　凡实名举报的，应当将处理结果书面回复举报人。
条件义务
-/
def check_c95c89e21102_52 : Clause := .duty "凡实名举报的" "" "将处理结果书面回复举报人"
theorem rule_c95c89e21102_52 (f : Key → Fact) :
    evaluate check_c95c89e21102_52 f = .opposed ↔ Opposed check_c95c89e21102_52 f :=
  opposed_iff _ _
example : probes check_c95c89e21102_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十三条（节选）　对受保护的野生动物可能造成危害的，有关单位和个人应当采取防范措施。
条件义务
-/
def check_5354f9d80627_13 : Clause := .duty "对受保护的野生动物可能造成危害的" "有关单位和个人" "采取防范措施"
theorem rule_5354f9d80627_13 (f : Key → Fact) :
    evaluate check_5354f9d80627_13 f = .opposed ↔ Opposed check_5354f9d80627_13 f :=
  opposed_iff _ _
example : probes check_5354f9d80627_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十四条（节选）　出售、利用非国家重点保护野生动物的，应当提供狩猎、进出口等合法来源证明。
条件义务
-/
def check_5354f9d80627_24 : Clause := .duty "出售、利用非国家重点保护野生动物的" "" "提供狩猎、进出口等合法来源证明"
theorem rule_5354f9d80627_24 (f : Key → Fact) :
    evaluate check_5354f9d80627_24 f = .opposed ↔ Opposed check_5354f9d80627_24 f :=
  opposed_iff _ _
example : probes check_5354f9d80627_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十四条（节选）　确认妨碍行洪的，应当平垸行洪。
条件义务
-/
def check_b04108c9d107_14 : Clause := .duty "确认妨碍行洪的" "" "平垸行洪"
theorem rule_b04108c9d107_14 (f : Key → Fact) :
    evaluate check_b04108c9d107_14 f = .opposed ↔ Opposed check_b04108c9d107_14 f :=
  opposed_iff _ _
example : probes check_b04108c9d107_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第五条（节选）　负责人为二人以上的，应当确定一名主要负责人。
条件义务
-/
def check_f5ce9bba9c43_5 : Clause := .duty "负责人为二人以上的" "" "确定一名主要负责人"
theorem rule_f5ce9bba9c43_5 (f : Key → Fact) :
    evaluate check_f5ce9bba9c43_5 f = .opposed ↔ Opposed check_f5ce9bba9c43_5 f :=
  opposed_iff _ _
example : probes check_f5ce9bba9c43_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第二十六条（节选）　无法告知或者告知后拒不履行家庭教育责任的，应当向其所在单位或者村（居）民委员会通报情况。
条件义务
-/
def check_ab603a8d45d2_26 : Clause := .duty "无法告知或者告知后拒不履行家庭教育责任的" "" "向其所在单位或者村（居）民委员会通报情况"
theorem rule_ab603a8d45d2_26 (f : Key → Fact) :
    evaluate check_ab603a8d45d2_26 f = .opposed ↔ Opposed check_ab603a8d45d2_26 f :=
  opposed_iff _ _
example : probes check_ab603a8d45d2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第十一条（节选）　居民委员会应当及时公布居民选举委员会成员名单，并报街道居民委员会选举工作指导组备案。
并列义务
-/
def check_a588f2b4c5d3_11 : Clause := .both "居民委员会" "及时公布居民选举委员会成员名单" "报街道居民委员会选举工作指导组备案"
theorem rule_a588f2b4c5d3_11 (f : Key → Fact) :
    evaluate check_a588f2b4c5d3_11 f = .opposed ↔ Opposed check_a588f2b4c5d3_11 f :=
  opposed_iff _ _
example : probes check_a588f2b4c5d3_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第十三条（节选）　居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的，应当退出居民选举委员会。
条件义务
-/
def check_a588f2b4c5d3_13 : Clause := .duty "居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的" "" "退出居民选举委员会"
theorem rule_a588f2b4c5d3_13 (f : Key → Fact) :
    evaluate check_a588f2b4c5d3_13 f = .opposed ↔ Opposed check_a588f2b4c5d3_13 f :=
  opposed_iff _ _
example : probes check_a588f2b4c5d3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第二十七条（节选）　采取居民代表选举方式的，应当采取召开选举大会的形式进行。
条件义务
-/
def check_a588f2b4c5d3_27 : Clause := .duty "采取居民代表选举方式的" "" "采取召开选举大会的形式进行"
theorem rule_a588f2b4c5d3_27 (f : Key → Fact) :
    evaluate check_a588f2b4c5d3_27 f = .opposed ↔ Opposed check_a588f2b4c5d3_27 f :=
  opposed_iff _ _
example : probes check_a588f2b4c5d3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三十三条（节选）　选举工作人员对选票是否有效存在争议的，应当提交居民选举委员会决定。
条件义务
-/
def check_a588f2b4c5d3_33 : Clause := .duty "选举工作人员对选票是否有效存在争议的" "" "提交居民选举委员会决定"
theorem rule_a588f2b4c5d3_33 (f : Key → Fact) :
    evaluate check_a588f2b4c5d3_33 f = .opposed ↔ Opposed check_a588f2b4c5d3_33 f :=
  opposed_iff _ _
example : probes check_a588f2b4c5d3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第十一条（节选）　工会劳动法律监督员办理的监督事项与本人或者其近亲属有利害关系的，应当回避。
条件义务
-/
def check_72726385ed4a_11 : Clause := .duty "工会劳动法律监督员办理的监督事项与本人或者其近亲属有利害关系的" "" "回避"
theorem rule_72726385ed4a_11 (f : Key → Fact) :
    evaluate check_72726385ed4a_11 f = .opposed ↔ Opposed check_72726385ed4a_11 f :=
  opposed_iff _ _
example : probes check_72726385ed4a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第二十五条（节选）　用户申请安装、移装有线广播电视接收设施的，有线广播电视传送服务单位应当在其公布的时限内装机开通。
条件义务
-/
def check_361ff688f952_25 : Clause := .duty "用户申请安装、移装有线广播电视接收设施的" "有线广播电视传送服务单位" "在其公布的时限内装机开通"
theorem rule_361ff688f952_25 (f : Key → Fact) :
    evaluate check_361ff688f952_25 f = .opposed ↔ Opposed check_361ff688f952_25 f :=
  opposed_iff _ _
example : probes check_361ff688f952_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第三十一条（节选）　省、设区的市广播电视播出机构从事信息网络视听节目转播类服务的，应当按照国家有关规定办理备案手续。
条件义务
-/
def check_361ff688f952_31 : Clause := .duty "省、设区的市广播电视播出机构从事信息网络视听节目转播类服务的" "" "按照国家有关规定办理备案手续"
theorem rule_361ff688f952_31 (f : Key → Fact) :
    evaluate check_361ff688f952_31 f = .opposed ↔ Opposed check_361ff688f952_31 f :=
  opposed_iff _ _
example : probes check_361ff688f952_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十八条（节选）　监理单位与施工单位有隶属关系或者其他利益关系的，应当实行回避。
条件义务
-/
def check_6f4ef5f0be3e_18 : Clause := .duty "监理单位与施工单位有隶属关系或者其他利益关系的" "" "实行回避"
theorem rule_6f4ef5f0be3e_18 (f : Key → Fact) :
    evaluate check_6f4ef5f0be3e_18 f = .opposed ↔ Opposed check_6f4ef5f0be3e_18 f :=
  opposed_iff _ _
example : probes check_6f4ef5f0be3e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第四十二条（节选）　施工图设计文件未经审查或者审查不合格的，不得使用。
条件禁止
-/
def check_6f4ef5f0be3e_42 : Clause := .ban "施工图设计文件未经审查或者审查不合格的" "" "使用"
theorem rule_6f4ef5f0be3e_42 (f : Key → Fact) :
    evaluate check_6f4ef5f0be3e_42 f = .opposed ↔ Opposed check_6f4ef5f0be3e_42 f :=
  opposed_iff _ _
example : probes check_6f4ef5f0be3e_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第四十四条（节选）　工程质量检测机构必须严格执行国家和省有关标准，并对所出具的检测报告负责。
并列义务
-/
def check_6f4ef5f0be3e_44 : Clause := .both "工程质量检测机构" "严格执行国家和省有关标准" "对所出具的检测报告负责"
theorem rule_6f4ef5f0be3e_44 (f : Key → Fact) :
    evaluate check_6f4ef5f0be3e_44 f = .opposed ↔ Opposed check_6f4ef5f0be3e_44 f :=
  opposed_iff _ _
example : probes check_6f4ef5f0be3e_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第十六条（节选）　开发区需要进行更名、调整的，应当按照设立程序报请批准。
条件义务
-/
def check_6bc1d3a5fdd7_16 : Clause := .duty "开发区需要进行更名、调整的" "" "按照设立程序报请批准"
theorem rule_6bc1d3a5fdd7_16 (f : Key → Fact) :
    evaluate check_6bc1d3a5fdd7_16 f = .opposed ↔ Opposed check_6bc1d3a5fdd7_16 f :=
  opposed_iff _ _
example : probes check_6bc1d3a5fdd7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第二十条（节选）　省人民政府应当加强开发区土地节约集约利用评价，并将其纳入全省开发区综合评价考核体系。
并列义务
-/
def check_6bc1d3a5fdd7_20 : Clause := .both "省人民政府" "加强开发区土地节约集约利用评价" "将其纳入全省开发区综合评价考核体系"
theorem rule_6bc1d3a5fdd7_20 (f : Key → Fact) :
    evaluate check_6bc1d3a5fdd7_20 f = .opposed ↔ Opposed check_6bc1d3a5fdd7_20 f :=
  opposed_iff _ _
example : probes check_6bc1d3a5fdd7_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十四条（节选）　公民在服现役期间立功或者获得荣誉称号的，县级以上人民政府兵役机关应当会同有关部门进行宣传褒扬。
条件义务
-/
def check_968c326561c4_44 : Clause := .duty "公民在服现役期间立功或者获得荣誉称号的" "县级以上人民政府兵役机关" "会同有关部门进行宣传褒扬"
theorem rule_968c326561c4_44 (f : Key → Fact) :
    evaluate check_968c326561c4_44 f = .opposed ↔ Opposed check_968c326561c4_44 f :=
  opposed_iff _ _
example : probes check_968c326561c4_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
