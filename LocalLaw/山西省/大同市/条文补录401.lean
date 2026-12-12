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

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第十九条（节选）　未经补选的，不得担任相应职务。
条件禁止
-/
def check_5b8472ceeae1_19 : Clause := .ban "未经补选的" "" "担任相应职务"
theorem rule_5b8472ceeae1_19 (f : Key → Fact) :
    evaluate check_5b8472ceeae1_19 f = .opposed ↔ Opposed check_5b8472ceeae1_19 f :=
  opposed_iff _ _
example : probes check_5b8472ceeae1_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十二条（节选）　口头答复的，应当由受质询机关的负责人到会答复。
条件义务
-/
def check_5b8472ceeae1_22 : Clause := .duty "口头答复的" "" "由受质询机关的负责人到会答复"
theorem rule_5b8472ceeae1_22 (f : Key → Fact) :
    evaluate check_5b8472ceeae1_22 f = .opposed ↔ Opposed check_5b8472ceeae1_22 f :=
  opposed_iff _ _
example : probes check_5b8472ceeae1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十八条（节选）　乡、镇人民代表大会代表因病或者其他特殊原因不能出席大会的，应当请假。
条件义务
-/
def check_5b8472ceeae1_38 : Clause := .duty "乡、镇人民代表大会代表因病或者其他特殊原因不能出席大会的" "" "请假"
theorem rule_5b8472ceeae1_38 (f : Key → Fact) :
    evaluate check_5b8472ceeae1_38 f = .opposed ↔ Opposed check_5b8472ceeae1_38 f :=
  opposed_iff _ _
example : probes check_5b8472ceeae1_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十一条（节选）　规划经中期评估需要调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
条件义务
-/
def check_d204bd00ac2f_31 : Clause := .duty "规划经中期评估需要调整的" "市人民政府" "将调整方案提请市人民代表大会常务委员会审查和批准"
theorem rule_d204bd00ac2f_31 (f : Key → Fact) :
    evaluate check_d204bd00ac2f_31 f = .opposed ↔ Opposed check_d204bd00ac2f_31 f :=
  opposed_iff _ _
example : probes check_d204bd00ac2f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六十一条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复。
条件义务
-/
def check_d204bd00ac2f_61 : Clause := .duty "质询案以口头答复的" "" "由受质询机关的负责人到会答复"
theorem rule_d204bd00ac2f_61 (f : Key → Fact) :
    evaluate check_d204bd00ac2f_61 f = .opposed ↔ Opposed check_d204bd00ac2f_61 f :=
  opposed_iff _ _
example : probes check_d204bd00ac2f_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六十六条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_d204bd00ac2f_66 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_d204bd00ac2f_66 (f : Key → Fact) :
    evaluate check_d204bd00ac2f_66 f = .opposed ↔ Opposed check_d204bd00ac2f_66 f :=
  opposed_iff _ _
example : probes check_d204bd00ac2f_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第九条（节选）　因病或者其他特殊原因不能出席会议的，应当在会议举行前以书面形式通过常务委员会办公室向常务委员会主任请假。
条件义务
-/
def check_37b178b023ed_9 : Clause := .duty "因病或者其他特殊原因不能出席会议的" "" "在会议举行前以书面形式通过常务委员会办公室向常务委员会主任请假"
theorem rule_37b178b023ed_9 (f : Key → Fact) :
    evaluate check_37b178b023ed_9 f = .opposed ↔ Opposed check_37b178b023ed_9 f :=
  opposed_iff _ _
example : probes check_37b178b023ed_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第十七条（节选）　不提请审议的，应当向提案人说明。
条件义务
-/
def check_37b178b023ed_17 : Clause := .duty "不提请审议的" "" "向提案人说明"
theorem rule_37b178b023ed_17 (f : Key → Fact) :
    evaluate check_37b178b023ed_17 f = .opposed ↔ Opposed check_37b178b023ed_17 f :=
  opposed_iff _ _
example : probes check_37b178b023ed_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十条（节选）　常务委员会接受辞职的，应当报代表大会备案。
条件义务
-/
def check_c1021ec9d121_50 : Clause := .duty "常务委员会接受辞职的" "" "报代表大会备案"
theorem rule_c1021ec9d121_50 (f : Key → Fact) :
    evaluate check_c1021ec9d121_50 f = .opposed ↔ Opposed check_c1021ec9d121_50 f :=
  opposed_iff _ _
example : probes check_c1021ec9d121_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十五条（节选）　在代表团会议或者专门委员会会议上答复的，有关代表团或者专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_c1021ec9d121_55 : Clause := .duty "在代表团会议或者专门委员会会议上答复的" "有关代表团或者专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_c1021ec9d121_55 (f : Key → Fact) :
    evaluate check_c1021ec9d121_55 f = .opposed ↔ Opposed check_c1021ec9d121_55 f :=
  opposed_iff _ _
example : probes check_c1021ec9d121_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向常务委员会报告。
条件义务
-/
def check_c1021ec9d121_56 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向常务委员会报告"
theorem rule_c1021ec9d121_56 (f : Key → Fact) :
    evaluate check_c1021ec9d121_56 f = .opposed ↔ Opposed check_c1021ec9d121_56 f :=
  opposed_iff _ _
example : probes check_c1021ec9d121_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六十一条（节选）　提供情况的公民要求调查委员会对情况来源保密的，调查委员会应当保密。
条件义务
-/
def check_c1021ec9d121_61 : Clause := .duty "提供情况的公民要求调查委员会对情况来源保密的" "调查委员会" "保密"
theorem rule_c1021ec9d121_61 (f : Key → Fact) :
    evaluate check_c1021ec9d121_61 f = .opposed ↔ Opposed check_c1021ec9d121_61 f :=
  opposed_iff _ _
example : probes check_c1021ec9d121_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第三十四条（节选）　有关机关、组织能够在会议期间办理的，应当在会议期间办理。
条件义务
-/
def check_d7a4c312e6e7_34 : Clause := .duty "有关机关、组织能够在会议期间办理的" "" "在会议期间办理"
theorem rule_d7a4c312e6e7_34 (f : Key → Fact) :
    evaluate check_d7a4c312e6e7_34 f = .opposed ↔ Opposed check_d7a4c312e6e7_34 f :=
  opposed_iff _ _
example : probes check_d7a4c312e6e7_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第四十条（节选）　代表建议、批评和意见涉及国家机密的，承办单位应当做好保密工作。
条件义务
-/
def check_d7a4c312e6e7_40 : Clause := .duty "代表建议、批评和意见涉及国家机密的" "承办单位" "做好保密工作"
theorem rule_d7a4c312e6e7_40 (f : Key → Fact) :
    evaluate check_d7a4c312e6e7_40 f = .opposed ↔ Opposed check_d7a4c312e6e7_40 f :=
  opposed_iff _ _
example : probes check_d7a4c312e6e7_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第十九条（节选）　未实行免费开放的，应当按照国家有关规定对未成年人、成年学生、教师、医务工作者、老年人、残疾人、现役及退役军人等实行免费或者其他优惠。
条件义务
-/
def check_40e50f5f2d1b_19 : Clause := .duty "未实行免费开放的" "" "按照国家有关规定对未成年人、成年学生、教师、医务工作者、老年人、残疾人、现役及退役军人等实行免费或者其他优惠"
theorem rule_40e50f5f2d1b_19 (f : Key → Fact) :
    evaluate check_40e50f5f2d1b_19 f = .opposed ↔ Opposed check_40e50f5f2d1b_19 f :=
  opposed_iff _ _
example : probes check_40e50f5f2d1b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二十二条（节选）　再生资源回收经营运输者或者委托他人运输废旧市政公用设施或者特殊行业专用器材的，应当提供企业资质备案手续及相应的证明文件。
条件义务
-/
def check_b32ac3500a45_22 : Clause := .duty "再生资源回收经营运输者或者委托他人运输废旧市政公用设施或者特殊行业专用器材的" "" "提供企业资质备案手续及相应的证明文件"
theorem rule_b32ac3500a45_22 (f : Key → Fact) :
    evaluate check_b32ac3500a45_22 f = .opposed ↔ Opposed check_b32ac3500a45_22 f :=
  opposed_iff _ _
example : probes check_b32ac3500a45_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第十二条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_ffef50bce652_12 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_ffef50bce652_12 (f : Key → Fact) :
    evaluate check_ffef50bce652_12 f = .opposed ↔ Opposed check_ffef50bce652_12 f :=
  opposed_iff _ _
example : probes check_ffef50bce652_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十四条（节选）　建设单位进行地下建（构）筑物、道路、管线和其他工程建设的，应当依法申请办理规划许可手续。
条件义务
-/
def check_d8950c058a24_14 : Clause := .duty "建设单位进行地下建（构）筑物、道路、管线和其他工程建设的" "" "依法申请办理规划许可手续"
theorem rule_d8950c058a24_14 (f : Key → Fact) :
    evaluate check_d8950c058a24_14 f = .opposed ↔ Opposed check_d8950c058a24_14 f :=
  opposed_iff _ _
example : probes check_d8950c058a24_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十五条（节选）　详细规划中未明确地下空间规划要求的，应当根据规划管理技术规定核定规划内容。
条件义务
-/
def check_d8950c058a24_15 : Clause := .duty "详细规划中未明确地下空间规划要求的" "" "根据规划管理技术规定核定规划内容"
theorem rule_d8950c058a24_15 (f : Key → Fact) :
    evaluate check_d8950c058a24_15 f = .opposed ↔ Opposed check_d8950c058a24_15 f :=
  opposed_iff _ _
example : probes check_d8950c058a24_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十八条（节选）　建设单位未按照规划要求预留连通接口或者未对连通通道进行衔接的，不得通过建设工程规划竣工验收。
条件禁止
-/
def check_d8950c058a24_18 : Clause := .ban "建设单位未按照规划要求预留连通接口或者未对连通通道进行衔接的" "" "通过建设工程规划竣工验收"
theorem rule_d8950c058a24_18 (f : Key → Fact) :
    evaluate check_d8950c058a24_18 f = .opposed ↔ Opposed check_d8950c058a24_18 f :=
  opposed_iff _ _
example : probes check_d8950c058a24_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第二十一条（节选）　利用城市绿地进行地下、半地下空间复合利用的，应当符合相关规定要求。
条件义务
-/
def check_d8950c058a24_21 : Clause := .duty "利用城市绿地进行地下、半地下空间复合利用的" "" "符合相关规定要求"
theorem rule_d8950c058a24_21 (f : Key → Fact) :
    evaluate check_d8950c058a24_21 f = .opposed ↔ Opposed check_d8950c058a24_21 f :=
  opposed_iff _ _
example : probes check_d8950c058a24_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第二十四条（节选）　地下空间分层开发利用的，应当共用出入口、通风口和排水口等设施。
条件义务
-/
def check_d8950c058a24_24 : Clause := .duty "地下空间分层开发利用的" "" "共用出入口、通风口和排水口等设施"
theorem rule_d8950c058a24_24 (f : Key → Fact) :
    evaluate check_d8950c058a24_24 f = .opposed ↔ Opposed check_d8950c058a24_24 f :=
  opposed_iff _ _
example : probes check_d8950c058a24_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十一条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_96651660d287_21 : Clause := .duty "不提请常务委员会会议审议的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_96651660d287_21 (f : Key → Fact) :
    evaluate check_96651660d287_21 f = .opposed ↔ Opposed check_96651660d287_21 f :=
  opposed_iff _ _
example : probes check_96651660d287_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第五十七条（节选）　规章已满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_96651660d287_57 : Clause := .duty "规章已满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_96651660d287_57 (f : Key → Fact) :
    evaluate check_96651660d287_57 f = .opposed ↔ Opposed check_96651660d287_57 f :=
  opposed_iff _ _
example : probes check_96651660d287_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第四条（节选）　市、县人民政府应当将城乡规划的编制和管理经费纳入本级财政预算，并对编制镇规划、乡规划和村庄规划给予财政支持。
并列义务
-/
def check_f61218c63b89_4 : Clause := .both "市、县人民政府" "将城乡规划的编制和管理经费纳入本级财政预算" "对编制镇规划、乡规划和村庄规划给予财政支持"
theorem rule_f61218c63b89_4 (f : Key → Fact) :
    evaluate check_f61218c63b89_4 f = .opposed ↔ Opposed check_f61218c63b89_4 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第二十二条（节选）　编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况和理由。
并列义务
-/
def check_f61218c63b89_22 : Clause := .both "编制机关" "充分考虑专家和公众的意见" "在报送审批的材料中附具意见采纳情况和理由"
theorem rule_f61218c63b89_22 (f : Key → Fact) :
    evaluate check_f61218c63b89_22 f = .opposed ↔ Opposed check_f61218c63b89_22 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第四十九条（节选）　在主城区、县城内进行房屋大修或者翻建的，建设单位或者个人应当持以下材料向市、县城乡规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_f61218c63b89_49 : Clause := .duty "在主城区、县城内进行房屋大修或者翻建的" "建设单位或者个人" "持以下材料向市、县城乡规划主管部门申请办理建设工程规划许可证"
theorem rule_f61218c63b89_49 (f : Key → Fact) :
    evaluate check_f61218c63b89_49 f = .opposed ↔ Opposed check_f61218c63b89_49 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十条（节选）　在城市、镇规划区进行供水、排水、电力、通讯、供气、供热等管线工程建设的，建设单位或者个人应当向市、县城乡规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_f61218c63b89_50 : Clause := .duty "在城市、镇规划区进行供水、排水、电力、通讯、供气、供热等管线工程建设的" "建设单位或者个人" "向市、县城乡规划主管部门申请办理建设工程规划许可证"
theorem rule_f61218c63b89_50 (f : Key → Fact) :
    evaluate check_f61218c63b89_50 f = .opposed ↔ Opposed check_f61218c63b89_50 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十四条（节选）　在城市、镇规划区内城镇建设用地外进行乡镇企业、乡村公共设施和公益事业建设的，建设单位或者个人应当向市、县城乡规划主管部门申请办理乡村建设规划许可证。
条件义务
-/
def check_f61218c63b89_54 : Clause := .duty "在城市、镇规划区内城镇建设用地外进行乡镇企业、乡村公共设施和公益事业建设的" "建设单位或者个人" "向市、县城乡规划主管部门申请办理乡村建设规划许可证"
theorem rule_f61218c63b89_54 (f : Key → Fact) :
    evaluate check_f61218c63b89_54 f = .opposed ↔ Opposed check_f61218c63b89_54 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十五条（节选）　变更内容不符合控制性详细规划的，城乡规划主管部门不得批准。
条件禁止
-/
def check_f61218c63b89_55 : Clause := .ban "变更内容不符合控制性详细规划的" "城乡规划主管部门" "批准"
theorem rule_f61218c63b89_55 (f : Key → Fact) :
    evaluate check_f61218c63b89_55 f = .opposed ↔ Opposed check_f61218c63b89_55 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_55 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十七条（节选）　建设项目因施工或者建设基础设施、公共服务设施和公共安全设施确需进行临时建设的，建设单位应当向市、县城乡规划主管部门申请办理临时用地规划许可证和临时建设规划许可证。
条件义务
-/
def check_f61218c63b89_57 : Clause := .duty "建设项目因施工或者建设基础设施、公共服务设施和公共安全设施确需进行临时建设的" "建设单位" "向市、县城乡规划主管部门申请办理临时用地规划许可证和临时建设规划许可证"
theorem rule_f61218c63b89_57 (f : Key → Fact) :
    evaluate check_f61218c63b89_57 f = .opposed ↔ Opposed check_f61218c63b89_57 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十九条（节选）　经评估需要对规划进行修改的，组织编制机关应当向原审批机关提出修改申请。
条件义务
-/
def check_f61218c63b89_59 : Clause := .duty "经评估需要对规划进行修改的" "组织编制机关" "向原审批机关提出修改申请"
theorem rule_f61218c63b89_59 (f : Key → Fact) :
    evaluate check_f61218c63b89_59 f = .opposed ↔ Opposed check_f61218c63b89_59 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十一条（节选）　控制性详细规划修改涉及城市、镇总体规划强制性内容的，应当先修改总体规划。
条件义务
-/
def check_f61218c63b89_61 : Clause := .duty "控制性详细规划修改涉及城市、镇总体规划强制性内容的" "" "先修改总体规划"
theorem rule_f61218c63b89_61 (f : Key → Fact) :
    evaluate check_f61218c63b89_61 f = .opposed ↔ Opposed check_f61218c63b89_61 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十四条（节选）　涉及利害关系人利益的，应当征求其意见。
条件义务
-/
def check_f61218c63b89_64 : Clause := .duty "涉及利害关系人利益的" "" "征求其意见"
theorem rule_f61218c63b89_64 (f : Key → Fact) :
    evaluate check_f61218c63b89_64 f = .opposed ↔ Opposed check_f61218c63b89_64 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十六条（节选）　修改近期建设规划的，应当将修改后的近期建设规划报本级人民代表大会常务委员会或者镇人民代表大会和原审批机关备案。
条件义务
-/
def check_f61218c63b89_66 : Clause := .duty "修改近期建设规划的" "" "将修改后的近期建设规划报本级人民代表大会常务委员会或者镇人民代表大会和原审批机关备案"
theorem rule_f61218c63b89_66 (f : Key → Fact) :
    evaluate check_f61218c63b89_66 f = .opposed ↔ Opposed check_f61218c63b89_66 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十八条（节选）　需要变更的单体建筑物、构筑物规划使用性质的，应当向城乡规划主管部门提出书面申请。
条件义务
-/
def check_f61218c63b89_68 : Clause := .duty "需要变更的单体建筑物、构筑物规划使用性质的" "" "向城乡规划主管部门提出书面申请"
theorem rule_f61218c63b89_68 (f : Key → Fact) :
    evaluate check_f61218c63b89_68 f = .opposed ↔ Opposed check_f61218c63b89_68 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第七十一条（节选）　因撤销行政许可给当事人合法权益造成损失的，应当依法给予赔偿。
条件义务
-/
def check_f61218c63b89_71 : Clause := .duty "因撤销行政许可给当事人合法权益造成损失的" "" "依法给予赔偿"
theorem rule_f61218c63b89_71 (f : Key → Fact) :
    evaluate check_f61218c63b89_71 f = .opposed ↔ Opposed check_f61218c63b89_71 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第十三条（节选）　用户新装、改装各自内部供水管道和计量水表的，应当书面告知城市供水企业。
条件义务
-/
def check_5134dad0058b_13 : Clause := .duty "用户新装、改装各自内部供水管道和计量水表的" "" "书面告知城市供水企业"
theorem rule_5134dad0058b_13 (f : Key → Fact) :
    evaluate check_5134dad0058b_13 f = .opposed ↔ Opposed check_5134dad0058b_13 f :=
  opposed_iff _ _
example : probes check_5134dad0058b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第十四条（节选）　城市供水工程未经验收备案或者验收不合格的，不得投入使用。
条件禁止
-/
def check_5134dad0058b_14 : Clause := .ban "城市供水工程未经验收备案或者验收不合格的" "" "投入使用"
theorem rule_5134dad0058b_14 (f : Key → Fact) :
    evaluate check_5134dad0058b_14 f = .opposed ↔ Opposed check_5134dad0058b_14 f :=
  opposed_iff _ _
example : probes check_5134dad0058b_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第十七条（节选）　用户改变用水性质、扩大用水范围、变更户名、停止或者恢复用水的，应当与城市供水企业重新签订供用水合同。
条件义务
-/
def check_5134dad0058b_17 : Clause := .duty "用户改变用水性质、扩大用水范围、变更户名、停止或者恢复用水的" "" "与城市供水企业重新签订供用水合同"
theorem rule_5134dad0058b_17 (f : Key → Fact) :
    evaluate check_5134dad0058b_17 f = .opposed ↔ Opposed check_5134dad0058b_17 f :=
  opposed_iff _ _
example : probes check_5134dad0058b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第十三条（节选）　供热工程未经验收备案或者验收不合格的，不得投入使用。
条件禁止
-/
def check_972a537b5bc5_13 : Clause := .ban "供热工程未经验收备案或者验收不合格的" "" "投入使用"
theorem rule_972a537b5bc5_13 (f : Key → Fact) :
    evaluate check_972a537b5bc5_13 f = .opposed ↔ Opposed check_972a537b5bc5_13 f :=
  opposed_iff _ _
example : probes check_972a537b5bc5_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第三十四条（节选）　市价格主管部门应当按照合理补偿成本、促进节约用热、坚持公平负担的原则制定和调整供热价格，并按规定程序报请批准后公布执行。
并列义务
-/
def check_972a537b5bc5_34 : Clause := .both "市价格主管部门" "按照合理补偿成本、促进节约用热、坚持公平负担的原则制定和调整供热价格" "按规定程序报请批准后公布执行"
theorem rule_972a537b5bc5_34 (f : Key → Fact) :
    evaluate check_972a537b5bc5_34 f = .opposed ↔ Opposed check_972a537b5bc5_34 f :=
  opposed_iff _ _
example : probes check_972a537b5bc5_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第十五条（节选）　养犬人申请养犬登记的，城市管理部门应当受理。
条件义务
-/
def check_5432534a8641_15 : Clause := .duty "养犬人申请养犬登记的" "城市管理部门" "受理"
theorem rule_5432534a8641_15 (f : Key → Fact) :
    evaluate check_5432534a8641_15 f = .opposed ↔ Opposed check_5432534a8641_15 f :=
  opposed_iff _ _
example : probes check_5432534a8641_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第三十七条（节选）　举办犬只展览、比赛、表演等活动的，应当在活动举办前二十日内向所在地的城市管理部门备案。
条件义务
-/
def check_5432534a8641_37 : Clause := .duty "举办犬只展览、比赛、表演等活动的" "" "在活动举办前二十日内向所在地的城市管理部门备案"
theorem rule_5432534a8641_37 (f : Key → Fact) :
    evaluate check_5432534a8641_37 f = .opposed ↔ Opposed check_5432534a8641_37 f :=
  opposed_iff _ _
example : probes check_5432534a8641_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第九条（节选）　出现破旧、污损、残缺的，设置单位应当及时清洗、修复或者更换。
条件义务
-/
def check_c4f271ab3711_9 : Clause := .duty "出现破旧、污损、残缺的" "设置单位" "及时清洗、修复或者更换"
theorem rule_c4f271ab3711_9 (f : Key → Fact) :
    evaluate check_c4f271ab3711_9 f = .opposed ↔ Opposed check_c4f271ab3711_9 f :=
  opposed_iff _ _
example : probes check_c4f271ab3711_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十九条（节选）　损坏地面和设施的，应当及时修补。
条件义务
-/
def check_c4f271ab3711_19 : Clause := .duty "损坏地面和设施的" "" "及时修补"
theorem rule_c4f271ab3711_19 (f : Key → Fact) :
    evaluate check_c4f271ab3711_19 f = .opposed ↔ Opposed check_c4f271ab3711_19 f :=
  opposed_iff _ _
example : probes check_c4f271ab3711_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第二十五条（节选）　市人民政府城市市容和环境卫生主管部门应当做好生活垃圾分类投放宣传指导，并制定和公告垃圾分类投放、收集、运输的标准和方法。
并列义务
-/
def check_c4f271ab3711_25 : Clause := .both "市人民政府城市市容和环境卫生主管部门" "做好生活垃圾分类投放宣传指导" "制定和公告垃圾分类投放、收集、运输的标准和方法"
theorem rule_c4f271ab3711_25 (f : Key → Fact) :
    evaluate check_c4f271ab3711_25 f = .opposed ↔ Opposed check_c4f271ab3711_25 f :=
  opposed_iff _ _
example : probes check_c4f271ab3711_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第三十条（节选）　造成路面和设施损坏的，应当及时修补。
条件义务
-/
def check_c4f271ab3711_30 : Clause := .duty "造成路面和设施损坏的" "" "及时修补"
theorem rule_c4f271ab3711_30 (f : Key → Fact) :
    evaluate check_c4f271ab3711_30 f = .opposed ↔ Opposed check_c4f271ab3711_30 f :=
  opposed_iff _ _
example : probes check_c4f271ab3711_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第十五条（节选）　确因公共利益需要跨河、临河建设桥梁、铺设管线等工程设施的，应当符合行洪、防洪要求和其他技术要求。
条件义务
-/
def check_347b81e41c5a_15 : Clause := .duty "确因公共利益需要跨河、临河建设桥梁、铺设管线等工程设施的" "" "符合行洪、防洪要求和其他技术要求"
theorem rule_347b81e41c5a_15 (f : Key → Fact) :
    evaluate check_347b81e41c5a_15 f = .opposed ↔ Opposed check_347b81e41c5a_15 f :=
  opposed_iff _ _
example : probes check_347b81e41c5a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第二十七条（节选）　住房城乡建设、城市管理部门应当在学校周边道路设置路灯，并加强维护。
并列义务
-/
def check_ad8cd816021b_27 : Clause := .both "住房城乡建设、城市管理部门" "在学校周边道路设置路灯" "加强维护"
theorem rule_ad8cd816021b_27 (f : Key → Fact) :
    evaluate check_ad8cd816021b_27 f = .opposed ↔ Opposed check_ad8cd816021b_27 f :=
  opposed_iff _ _
example : probes check_ad8cd816021b_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十二条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_945a181b61ed_12 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_945a181b61ed_12 (f : Key → Fact) :
    evaluate check_945a181b61ed_12 f = .opposed ↔ Opposed check_945a181b61ed_12 f :=
  opposed_iff _ _
example : probes check_945a181b61ed_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十三条（节选）　市政设施建设工程在保修范围和保修期限内发生质量问题的，有关责任单位应当及时履行保修义务。
条件义务
-/
def check_945a181b61ed_13 : Clause := .duty "市政设施建设工程在保修范围和保修期限内发生质量问题的" "有关责任单位" "及时履行保修义务"
theorem rule_945a181b61ed_13 (f : Key → Fact) :
    evaluate check_945a181b61ed_13 f = .opposed ↔ Opposed check_945a181b61ed_13 f :=
  opposed_iff _ _
example : probes check_945a181b61ed_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第二十九条（节选）　因特殊原因需要挖掘的，应当经市、县（区）人民政府批准。
条件义务
-/
def check_945a181b61ed_29 : Clause := .duty "因特殊原因需要挖掘的" "" "经市、县（区）人民政府批准"
theorem rule_945a181b61ed_29 (f : Key → Fact) :
    evaluate check_945a181b61ed_29 f = .opposed ↔ Opposed check_945a181b61ed_29 f :=
  opposed_iff _ _
example : probes check_945a181b61ed_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第二十二条（节选）　因国家、省重点工程和民生项目确需占用或者征收、征用的，应当依法按照国家有关规定办理审批手续。
条件义务
-/
def check_d55b51104188_22 : Clause := .duty "因国家、省重点工程和民生项目确需占用或者征收、征用的" "" "依法按照国家有关规定办理审批手续"
theorem rule_d55b51104188_22 (f : Key → Fact) :
    evaluate check_d55b51104188_22 f = .opposed ↔ Opposed check_d55b51104188_22 f :=
  opposed_iff _ _
example : probes check_d55b51104188_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第十一条（节选）　确需变更的，应当办理变更审批手续。
条件义务
-/
def check_bb825c5980f3_11 : Clause := .duty "确需变更的" "" "办理变更审批手续"
theorem rule_bb825c5980f3_11 (f : Key → Fact) :
    evaluate check_bb825c5980f3_11 f = .opposed ↔ Opposed check_bb825c5980f3_11 f :=
  opposed_iff _ _
example : probes check_bb825c5980f3_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第十二条（节选）　确需变更的，应当办理变更登记手续。
条件义务
-/
def check_bb825c5980f3_12 : Clause := .duty "确需变更的" "" "办理变更登记手续"
theorem rule_bb825c5980f3_12 (f : Key → Fact) :
    evaluate check_bb825c5980f3_12 f = .opposed ↔ Opposed check_bb825c5980f3_12 f :=
  opposed_iff _ _
example : probes check_bb825c5980f3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第二十一条（节选）　外埠企业生产的水泥、预拌混凝土和水泥制品进入本市的，应当由生产企业向市散装水泥和预拌混凝土管理机构备案。
条件义务
-/
def check_7eb7bb3d4109_21 : Clause := .duty "外埠企业生产的水泥、预拌混凝土和水泥制品进入本市的" "" "由生产企业向市散装水泥和预拌混凝土管理机构备案"
theorem rule_7eb7bb3d4109_21 (f : Key → Fact) :
    evaluate check_7eb7bb3d4109_21 f = .opposed ↔ Opposed check_7eb7bb3d4109_21 f :=
  opposed_iff _ _
example : probes check_7eb7bb3d4109_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十八条（节选）　市、县（区）精神文明建设工作机构应当将不文明行为重点治理清单向社会公开征求意见，并在确定后予以公布。
并列义务
-/
def check_bfb042dda410_18 : Clause := .both "市、县（区）精神文明建设工作机构" "将不文明行为重点治理清单向社会公开征求意见" "在确定后予以公布"
theorem rule_bfb042dda410_18 (f : Key → Fact) :
    evaluate check_bfb042dda410_18 f = .opposed ↔ Opposed check_bfb042dda410_18 f :=
  opposed_iff _ _
example : probes check_bfb042dda410_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第十七条（节选）　经营高风险旅游项目以及利用废弃矿山、工厂等开发建设旅游项目的，应当进行安全评估。
条件义务
-/
def check_6749ea80942f_17 : Clause := .duty "经营高风险旅游项目以及利用废弃矿山、工厂等开发建设旅游项目的" "" "进行安全评估"
theorem rule_6749ea80942f_17 (f : Key → Fact) :
    evaluate check_6749ea80942f_17 f = .opposed ↔ Opposed check_6749ea80942f_17 f :=
  opposed_iff _ _
example : probes check_6749ea80942f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第十五条（节选）　市、县（区）档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在档案安全隐患的，应当责令限期整改。
条件义务
-/
def check_ce4ce292a7cb_15 : Clause := .duty "市、县（区）档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在档案安全隐患的" "" "责令限期整改"
theorem rule_ce4ce292a7cb_15 (f : Key → Fact) :
    evaluate check_ce4ce292a7cb_15 f = .opposed ↔ Opposed check_ce4ce292a7cb_15 f :=
  opposed_iff _ _
example : probes check_ce4ce292a7cb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当加强档案信息化建设，并采取措施保障档案信息安全。
并列义务
-/
def check_ce4ce292a7cb_26 : Clause := .both "档案馆和机关、团体、企业事业单位以及其他组织" "加强档案信息化建设" "采取措施保障档案信息安全"
theorem rule_ce4ce292a7cb_26 (f : Key → Fact) :
    evaluate check_ce4ce292a7cb_26 f = .opposed ↔ Opposed check_ce4ce292a7cb_26 f :=
  opposed_iff _ _
example : probes check_ce4ce292a7cb_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第四条（节选）　殡葬管理部门应当支持和鼓励检举揭发违反本办法规定的人员和行为，并应给予适当奖励。
并列义务
-/
def check_4282971dfe6b_4 : Clause := .both "殡葬管理部门" "支持和鼓励检举揭发违反本办法规定的人员和行为" "应给予适当奖励"
theorem rule_4282971dfe6b_4 (f : Key → Fact) :
    evaluate check_4282971dfe6b_4 f = .opposed ↔ Opposed check_4282971dfe6b_4 f :=
  opposed_iff _ _
example : probes check_4282971dfe6b_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第十二条（节选）　无证领取的，发放单位不得付给。
条件禁止
-/
def check_4282971dfe6b_12 : Clause := .ban "无证领取的" "发放单位" "付给"
theorem rule_4282971dfe6b_12 (f : Key → Fact) :
    evaluate check_4282971dfe6b_12 f = .opposed ↔ Opposed check_4282971dfe6b_12 f :=
  opposed_iff _ _
example : probes check_4282971dfe6b_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第十条（节选）　未征得上级气象主管机构书面同意或者未落实补救措施的，有关部门不得批准其开工建设。
条件禁止
-/
def check_1559e72d6e75_10 : Clause := .ban "未征得上级气象主管机构书面同意或者未落实补救措施的" "有关部门" "批准其开工建设"
theorem rule_1559e72d6e75_10 (f : Key → Fact) :
    evaluate check_1559e72d6e75_10 f = .opposed ↔ Opposed check_1559e72d6e75_10 f :=
  opposed_iff _ _
example : probes check_1559e72d6e75_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第十一条（节选）　市、县（区）人民政府应当向社会公告气象探测环境的保护标准、保护范围和具体要求，并组织发展改革、规划和自然资源、生态环境等部门实施。
并列义务
-/
def check_1559e72d6e75_11 : Clause := .both "市、县（区）人民政府" "向社会公告气象探测环境的保护标准、保护范围和具体要求" "组织发展改革、规划和自然资源、生态环境等部门实施"
theorem rule_1559e72d6e75_11 (f : Key → Fact) :
    evaluate check_1559e72d6e75_11 f = .opposed ↔ Opposed check_1559e72d6e75_11 f :=
  opposed_iff _ _
example : probes check_1559e72d6e75_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十二条（节选）　已经开垦种植的，应当按照国家有关规定逐步退耕还林还草。
条件义务
-/
def check_361576ddd06d_12 : Clause := .duty "已经开垦种植的" "" "按照国家有关规定逐步退耕还林还草"
theorem rule_361576ddd06d_12 (f : Key → Fact) :
    evaluate check_361576ddd06d_12 f = .opposed ↔ Opposed check_361576ddd06d_12 f :=
  opposed_iff _ _
example : probes check_361576ddd06d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十四条（节选）　发现重点污染物排放超过控制指标或者水质未达到水环境功能区划要求的，生态环境主管部门应当及时查明原因并依法采取限制生产、停产整顿等措施。
条件义务
-/
def check_e3b261dde8e6_14 : Clause := .duty "发现重点污染物排放超过控制指标或者水质未达到水环境功能区划要求的" "生态环境主管部门" "及时查明原因并依法采取限制生产、停产整顿等措施"
theorem rule_e3b261dde8e6_14 (f : Key → Fact) :
    evaluate check_e3b261dde8e6_14 f = .opposed ↔ Opposed check_e3b261dde8e6_14 f :=
  opposed_iff _ _
example : probes check_e3b261dde8e6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第十条（节选）　因规划、地质等特殊原因确需调整的，应当保证项目所在地排水分区雨水年径流总量控制率不变。
条件义务
-/
def check_f1fbfd5b9a98_10 : Clause := .duty "因规划、地质等特殊原因确需调整的" "" "保证项目所在地排水分区雨水年径流总量控制率不变"
theorem rule_f1fbfd5b9a98_10 (f : Key → Fact) :
    evaluate check_f1fbfd5b9a98_10 f = .opposed ↔ Opposed check_f1fbfd5b9a98_10 f :=
  opposed_iff _ _
example : probes check_f1fbfd5b9a98_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第三条（节选）　市、县（区）人民政府应当将消防工作纳入国民经济和社会发展规划，并将由地方财政承担的消防经费纳入财政预算。
并列义务
-/
def check_117594f21418_3 : Clause := .both "市、县（区）人民政府" "将消防工作纳入国民经济和社会发展规划" "将由地方财政承担的消防经费纳入财政预算"
theorem rule_117594f21418_3 (f : Key → Fact) :
    evaluate check_117594f21418_3 f = .opposed ↔ Opposed check_117594f21418_3 f :=
  opposed_iff _ _
example : probes check_117594f21418_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第十一条（节选）　公共消防设施、消防装备不足或者不适应实际需要的，应当增建、改建、配置或者进行技术改造。
条件义务
-/
def check_117594f21418_11 : Clause := .duty "公共消防设施、消防装备不足或者不适应实际需要的" "" "增建、改建、配置或者进行技术改造"
theorem rule_117594f21418_11 (f : Key → Fact) :
    evaluate check_117594f21418_11 f = .opposed ↔ Opposed check_117594f21418_11 f :=
  opposed_iff _ _
example : probes check_117594f21418_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第十二条（节选）　确需修改的，建设单位应当依照消防审验相关规定重新提交消防设计审查。
条件义务
-/
def check_117594f21418_12 : Clause := .duty "确需修改的" "建设单位" "依照消防审验相关规定重新提交消防设计审查"
theorem rule_117594f21418_12 (f : Key → Fact) :
    evaluate check_117594f21418_12 f = .opposed ↔ Opposed check_117594f21418_12 f :=
  opposed_iff _ _
example : probes check_117594f21418_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第十四条（节选）　外墙外保温系统存在破损、开裂或者脱落的，应当及时修复。
条件义务
-/
def check_117594f21418_14 : Clause := .duty "外墙外保温系统存在破损、开裂或者脱落的" "" "及时修复"
theorem rule_117594f21418_14 (f : Key → Fact) :
    evaluate check_117594f21418_14 f = .opposed ↔ Opposed check_117594f21418_14 f :=
  opposed_iff _ _
example : probes check_117594f21418_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十二条（节选）　机关、团体、企业、事业等单位应当制定本单位消防救援应急预案，并定期组织演练。
并列义务
-/
def check_117594f21418_22 : Clause := .both "机关、团体、企业、事业等单位" "制定本单位消防救援应急预案" "定期组织演练"
theorem rule_117594f21418_22 (f : Key → Fact) :
    evaluate check_117594f21418_22 f = .opposed ↔ Opposed check_117594f21418_22 f :=
  opposed_iff _ _
example : probes check_117594f21418_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第八条（节选）　确需调整的，应当按照原批准程序办理。
条件义务
-/
def check_cf50ac249548_8 : Clause := .duty "确需调整的" "" "按照原批准程序办理"
theorem rule_cf50ac249548_8 (f : Key → Fact) :
    evaluate check_cf50ac249548_8 f = .opposed ↔ Opposed check_cf50ac249548_8 f :=
  opposed_iff _ _
example : probes check_cf50ac249548_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第二十条（节选）　煤炭资源整合需调整煤炭矿山企业矿区范围的，煤炭矿山企业应当按照规定申请采矿变更登记或者办理新的证、照。
条件义务
-/
def check_a58592d3c24a_20 : Clause := .duty "煤炭资源整合需调整煤炭矿山企业矿区范围的" "煤炭矿山企业" "按照规定申请采矿变更登记或者办理新的证、照"
theorem rule_a58592d3c24a_20 (f : Key → Fact) :
    evaluate check_a58592d3c24a_20 f = .opposed ↔ Opposed check_a58592d3c24a_20 f :=
  opposed_iff _ _
example : probes check_a58592d3c24a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十一条（节选）　对于勘测成果不实或者不符合相关规定的，应当由相关部门责令其补测或者重测。
条件义务
-/
def check_a58592d3c24a_31 : Clause := .duty "对于勘测成果不实或者不符合相关规定的" "" "由相关部门责令其补测或者重测"
theorem rule_a58592d3c24a_31 (f : Key → Fact) :
    evaluate check_a58592d3c24a_31 f = .opposed ↔ Opposed check_a58592d3c24a_31 f :=
  opposed_iff _ _
example : probes check_a58592d3c24a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第八条（节选）　物业管理区域房屋出售并交付使用的建筑面积达到建筑总面积百分之五十以上的，应当成立业主大会。
条件义务
-/
def check_e3545483c009_8 : Clause := .duty "物业管理区域房屋出售并交付使用的建筑面积达到建筑总面积百分之五十以上的" "" "成立业主大会"
theorem rule_e3545483c009_8 (f : Key → Fact) :
    evaluate check_e3545483c009_8 f = .opposed ↔ Opposed check_e3545483c009_8 f :=
  opposed_iff _ _
example : probes check_e3545483c009_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第四十一条（节选）　业主或者使用人需要装饰装修房屋的，应当事先告知物业服务企业。
条件义务
-/
def check_e3545483c009_41 : Clause := .duty "业主或者使用人需要装饰装修房屋的" "" "事先告知物业服务企业"
theorem rule_e3545483c009_41 (f : Key → Fact) :
    evaluate check_e3545483c009_41 f = .opposed ↔ Opposed check_e3545483c009_41 f :=
  opposed_iff _ _
example : probes check_e3545483c009_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第四十七条（节选）　确属质量问题的，应当在七十二小时内予以维修。
条件义务
-/
def check_e3545483c009_47 : Clause := .duty "确属质量问题的" "" "在七十二小时内予以维修"
theorem rule_e3545483c009_47 (f : Key → Fact) :
    evaluate check_e3545483c009_47 f = .opposed ↔ Opposed check_e3545483c009_47 f :=
  opposed_iff _ _
example : probes check_e3545483c009_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第五十条（节选）　商品住房和已售公有住房等物业未交纳专项维修资金的，业主和公有住房出售单位应当按照国家和省、市有关规定补交专项维修资金。
条件义务
-/
def check_e3545483c009_50 : Clause := .duty "商品住房和已售公有住房等物业未交纳专项维修资金的" "业主和公有住房出售单位" "按照国家和省、市有关规定补交专项维修资金"
theorem rule_e3545483c009_50 (f : Key → Fact) :
    evaluate check_e3545483c009_50 f = .opposed ↔ Opposed check_e3545483c009_50 f :=
  opposed_iff _ _
example : probes check_e3545483c009_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二十四条（节选）　从事可回收物、厨余垃圾、其他垃圾经营性收集、运输、处理的，应当按照规定取得经营资格。
条件义务
-/
def check_08e395906c66_24 : Clause := .duty "从事可回收物、厨余垃圾、其他垃圾经营性收集、运输、处理的" "" "按照规定取得经营资格"
theorem rule_08e395906c66_24 (f : Key → Fact) :
    evaluate check_08e395906c66_24 f = .opposed ↔ Opposed check_08e395906c66_24 f :=
  opposed_iff _ _
example : probes check_08e395906c66_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第十条（节选）　原制造单位已经注销或者无法取得原制造单位委托的，改造单位应当在取得电梯产权单位同意后进行改造。
条件义务
-/
def check_939d1fcd30ea_10 : Clause := .duty "原制造单位已经注销或者无法取得原制造单位委托的" "改造单位" "在取得电梯产权单位同意后进行改造"
theorem rule_939d1fcd30ea_10 (f : Key → Fact) :
    evaluate check_939d1fcd30ea_10 f = .opposed ↔ Opposed check_939d1fcd30ea_10 f :=
  opposed_iff _ _
example : probes check_939d1fcd30ea_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第十八条（节选）　电梯报废的，使用单位应当在决定报废后三十日内到原使用登记机关办理报废手续。
条件义务
-/
def check_939d1fcd30ea_18 : Clause := .duty "电梯报废的" "使用单位" "在决定报废后三十日内到原使用登记机关办理报废手续"
theorem rule_939d1fcd30ea_18 (f : Key → Fact) :
    evaluate check_939d1fcd30ea_18 f = .opposed ↔ Opposed check_939d1fcd30ea_18 f :=
  opposed_iff _ _
example : probes check_939d1fcd30ea_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第二十条（节选）　经检查维保及应急救援能力不符合规定的，不得在本市从事电梯维保业务。
条件禁止
-/
def check_939d1fcd30ea_20 : Clause := .ban "经检查维保及应急救援能力不符合规定的" "" "在本市从事电梯维保业务"
theorem rule_939d1fcd30ea_20 (f : Key → Fact) :
    evaluate check_939d1fcd30ea_20 f = .opposed ↔ Opposed check_939d1fcd30ea_20 f :=
  opposed_iff _ _
example : probes check_939d1fcd30ea_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第三十二条（节选）　因电梯事故造成人身伤害的，电梯使用单位应当做好受伤人员的救助、安置工作。
条件义务
-/
def check_939d1fcd30ea_32 : Clause := .duty "因电梯事故造成人身伤害的" "电梯使用单位" "做好受伤人员的救助、安置工作"
theorem rule_939d1fcd30ea_32 (f : Key → Fact) :
    evaluate check_939d1fcd30ea_32 f = .opposed ↔ Opposed check_939d1fcd30ea_32 f :=
  opposed_iff _ _
example : probes check_939d1fcd30ea_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第三十三条（节选）　因事故造成人身损害或者财产损失的，事故责任单位应当依法承担赔偿责任。
条件义务
-/
def check_939d1fcd30ea_33 : Clause := .duty "因事故造成人身损害或者财产损失的" "事故责任单位" "依法承担赔偿责任"
theorem rule_939d1fcd30ea_33 (f : Key → Fact) :
    evaluate check_939d1fcd30ea_33 f = .opposed ↔ Opposed check_939d1fcd30ea_33 f :=
  opposed_iff _ _
example : probes check_939d1fcd30ea_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第三十三条（节选）　阻碍有关部门对其违法行为进行调查的，应当从重处分。
条件义务
-/
def check_5fe93e8bc769_33 : Clause := .duty "阻碍有关部门对其违法行为进行调查的" "" "从重处分"
theorem rule_5fe93e8bc769_33 (f : Key → Fact) :
    evaluate check_5fe93e8bc769_33 f = .opposed ↔ Opposed check_5fe93e8bc769_33 f :=
  opposed_iff _ _
example : probes check_5fe93e8bc769_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第二十一条（节选）　对有犯罪嫌疑的，应当及时向公安机关报警。
条件义务
-/
def check_2efcf87bd8c9_21 : Clause := .duty "对有犯罪嫌疑的" "" "及时向公安机关报警"
theorem rule_2efcf87bd8c9_21 (f : Key → Fact) :
    evaluate check_2efcf87bd8c9_21 f = .opposed ↔ Opposed check_2efcf87bd8c9_21 f :=
  opposed_iff _ _
example : probes check_2efcf87bd8c9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第二十四条（节选）　妇女、老年人、未成年人、残疾人等遭受家庭暴力没有能力向人民法院起诉的，妇联、工会、共青团、老龄委、残联等组织应当为其向人民法院起诉提供支持和帮助。
条件义务
-/
def check_2efcf87bd8c9_24 : Clause := .duty "妇女、老年人、未成年人、残疾人等遭受家庭暴力没有能力向人民法院起诉的" "妇联、工会、共青团、老龄委、残联等组织" "为其向人民法院起诉提供支持和帮助"
theorem rule_2efcf87bd8c9_24 (f : Key → Fact) :
    evaluate check_2efcf87bd8c9_24 f = .opposed ↔ Opposed check_2efcf87bd8c9_24 f :=
  opposed_iff _ _
example : probes check_2efcf87bd8c9_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第十五条（节选）　市、县（区）城市管理部门应当通过招投标等公平竞争的方式确定餐厨废弃物专业收集、运输单位，并与中标人签订收集、运输服务协议。
并列义务
-/
def check_484ceb686cc5_15 : Clause := .both "市、县（区）城市管理部门" "通过招投标等公平竞争的方式确定餐厨废弃物专业收集、运输单位" "与中标人签订收集、运输服务协议"
theorem rule_484ceb686cc5_15 (f : Key → Fact) :
    evaluate check_484ceb686cc5_15 f = .opposed ↔ Opposed check_484ceb686cc5_15 f :=
  opposed_iff _ _
example : probes check_484ceb686cc5_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第二十三条（节选）　餐厨废弃物收集、运输和处置单位应当制定餐厨废弃物污染突发事件防范的应急方案，并分别报市、县（区）城市管理部门备案。
并列义务
-/
def check_484ceb686cc5_23 : Clause := .both "餐厨废弃物收集、运输和处置单位" "制定餐厨废弃物污染突发事件防范的应急方案" "分别报市、县（区）城市管理部门备案"
theorem rule_484ceb686cc5_23 (f : Key → Fact) :
    evaluate check_484ceb686cc5_23 f = .opposed ↔ Opposed check_484ceb686cc5_23 f :=
  opposed_iff _ _
example : probes check_484ceb686cc5_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第十条（节选）　恒山风景名胜区内文物单位保护范围和建设控制地带进行工程建设的，应当报文物行政主管部门审核。
条件义务
-/
def check_3c85cd6c83a1_10 : Clause := .duty "恒山风景名胜区内文物单位保护范围和建设控制地带进行工程建设的" "" "报文物行政主管部门审核"
theorem rule_3c85cd6c83a1_10 (f : Key → Fact) :
    evaluate check_3c85cd6c83a1_10 f = .opposed ↔ Opposed check_3c85cd6c83a1_10 f :=
  opposed_iff _ _
example : probes check_3c85cd6c83a1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第二十一条（节选）　恒山风景名胜区内居民在三级保护区内挖砂、取土自用的，应当在恒山风景名胜区管理机构指定的地点挖取。
条件义务
-/
def check_3c85cd6c83a1_21 : Clause := .duty "恒山风景名胜区内居民在三级保护区内挖砂、取土自用的" "" "在恒山风景名胜区管理机构指定的地点挖取"
theorem rule_3c85cd6c83a1_21 (f : Key → Fact) :
    evaluate check_3c85cd6c83a1_21 f = .opposed ↔ Opposed check_3c85cd6c83a1_21 f :=
  opposed_iff _ _
example : probes check_3c85cd6c83a1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
