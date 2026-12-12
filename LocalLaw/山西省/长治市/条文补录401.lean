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

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第二十七条（节选）　市、县（区）人民政府应当支持和鼓励社会组织、个人捐资兴建中小学校、幼儿园，并及时落实国家、省、市有关优惠政策。
并列义务
-/
def check_0262f14c67f1_27 : Clause := .both "市、县（区）人民政府" "支持和鼓励社会组织、个人捐资兴建中小学校、幼儿园" "及时落实国家、省、市有关优惠政策"
theorem rule_0262f14c67f1_27 (f : Key → Fact) :
    evaluate check_0262f14c67f1_27 f = .opposed ↔ Opposed check_0262f14c67f1_27 f :=
  opposed_iff _ _
example : probes check_0262f14c67f1_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三十四条（节选）　对配建幼儿园不符合规划条件、设计方案、相关标准和规范要求或未与首期建设项目同步建设的，相关部门不得办理竣工验收备案手续。
条件禁止
-/
def check_0262f14c67f1_34 : Clause := .ban "对配建幼儿园不符合规划条件、设计方案、相关标准和规范要求或未与首期建设项目同步建设的" "相关部门" "办理竣工验收备案手续"
theorem rule_0262f14c67f1_34 (f : Key → Fact) :
    evaluate check_0262f14c67f1_34 f = .opposed ↔ Opposed check_0262f14c67f1_34 f :=
  opposed_iff _ _
example : probes check_0262f14c67f1_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三十六条（节选）　住宅建设项目不具备配建中小学校条件的，市、县（区）人民政府应当统筹协调教育资源。
条件义务
-/
def check_0262f14c67f1_36 : Clause := .duty "住宅建设项目不具备配建中小学校条件的" "市、县（区）人民政府" "统筹协调教育资源"
theorem rule_0262f14c67f1_36 (f : Key → Fact) :
    evaluate check_0262f14c67f1_36 f = .opposed ↔ Opposed check_0262f14c67f1_36 f :=
  opposed_iff _ _
example : probes check_0262f14c67f1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第九条（节选）　市、县（区）人民政府对举办非营利性养老机构申请划拨供地的，应当协调落实划拨用地政策。
条件义务
-/
def check_2a31c16b0e0b_9 : Clause := .duty "市、县（区）人民政府对举办非营利性养老机构申请划拨供地的" "" "协调落实划拨用地政策"
theorem rule_2a31c16b0e0b_9 (f : Key → Fact) :
    evaluate check_2a31c16b0e0b_9 f = .opposed ↔ Opposed check_2a31c16b0e0b_9 f :=
  opposed_iff _ _
example : probes check_2a31c16b0e0b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十条（节选）　已建成的居住区未配建或者建设的养老服务设施不符合规定要求的，应当通过新建、改建、扩建、购置、腾退、置换等方式逐步配置到位。
条件义务
-/
def check_2a31c16b0e0b_10 : Clause := .duty "已建成的居住区未配建或者建设的养老服务设施不符合规定要求的" "" "通过新建、改建、扩建、购置、腾退、置换等方式逐步配置到位"
theorem rule_2a31c16b0e0b_10 (f : Key → Fact) :
    evaluate check_2a31c16b0e0b_10 f = .opposed ↔ Opposed check_2a31c16b0e0b_10 f :=
  opposed_iff _ _
example : probes check_2a31c16b0e0b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第五条（节选）　确需占用农用地的，应当依法办理农用地转用审批手续。
条件义务
-/
def check_c6a002628e8d_5 : Clause := .duty "确需占用农用地的" "" "依法办理农用地转用审批手续"
theorem rule_c6a002628e8d_5 (f : Key → Fact) :
    evaluate check_c6a002628e8d_5 f = .opposed ↔ Opposed check_c6a002628e8d_5 f :=
  opposed_iff _ _
example : probes check_c6a002628e8d_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第八条（节选）　确需修改的，应当按照法定程序报批。
条件义务
-/
def check_812771473c87_8 : Clause := .duty "确需修改的" "" "按照法定程序报批"
theorem rule_812771473c87_8 (f : Key → Fact) :
    evaluate check_812771473c87_8 f = .opposed ↔ Opposed check_812771473c87_8 f :=
  opposed_iff _ _
example : probes check_812771473c87_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第十四条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_ff67299ea24b_14 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_ff67299ea24b_14 (f : Key → Fact) :
    evaluate check_ff67299ea24b_14 f = .opposed ↔ Opposed check_ff67299ea24b_14 f :=
  opposed_iff _ _
example : probes check_ff67299ea24b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第三十一条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_ff67299ea24b_31 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_ff67299ea24b_31 (f : Key → Fact) :
    evaluate check_ff67299ea24b_31 f = .opposed ↔ Opposed check_ff67299ea24b_31 f :=
  opposed_iff _ _
example : probes check_ff67299ea24b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第三十八条（节选）　举行听证会的，应当在听证会举行的十日以前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告。
条件义务
-/
def check_ff67299ea24b_38 : Clause := .duty "举行听证会的" "" "在听证会举行的十日以前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告"
theorem rule_ff67299ea24b_38 (f : Key → Fact) :
    evaluate check_ff67299ea24b_38 f = .opposed ↔ Opposed check_ff67299ea24b_38 f :=
  opposed_iff _ _
example : probes check_ff67299ea24b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五十二条（节选）　没有出现具体应用问题的，不得解释。
条件禁止
-/
def check_ff67299ea24b_52 : Clause := .ban "没有出现具体应用问题的" "" "解释"
theorem rule_ff67299ea24b_52 (f : Key → Fact) :
    evaluate check_ff67299ea24b_52 f = .opposed ↔ Opposed check_ff67299ea24b_52 f :=
  opposed_iff _ _
example : probes check_ff67299ea24b_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六十三条（节选）　法规部分条文被修改或者废止的，应当公布新的法规文本。
条件义务
-/
def check_ff67299ea24b_63 : Clause := .duty "法规部分条文被修改或者废止的" "" "公布新的法规文本"
theorem rule_ff67299ea24b_63 (f : Key → Fact) :
    evaluate check_ff67299ea24b_63 f = .opposed ↔ Opposed check_ff67299ea24b_63 f :=
  opposed_iff _ _
example : probes check_ff67299ea24b_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第十四条（节选）　现有道路照明管线未敷设于地下的，应当按照规划逐步实施改造。
条件义务
-/
def check_d4a65dce4aa6_14 : Clause := .duty "现有道路照明管线未敷设于地下的" "" "按照规划逐步实施改造"
theorem rule_d4a65dce4aa6_14 (f : Key → Fact) :
    evaluate check_d4a65dce4aa6_14 f = .opposed ↔ Opposed check_d4a65dce4aa6_14 f :=
  opposed_iff _ _
example : probes check_d4a65dce4aa6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第十七条（节选）　城市照明设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_d4a65dce4aa6_17 : Clause := .ban "城市照明设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_d4a65dce4aa6_17 (f : Key → Fact) :
    evaluate check_d4a65dce4aa6_17 f = .opposed ↔ Opposed check_d4a65dce4aa6_17 f :=
  opposed_iff _ _
example : probes check_d4a65dce4aa6_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第十九条（节选）　设施移交后在保修期内的，建设单位应当承担质量保修责任。
条件义务
-/
def check_d4a65dce4aa6_19 : Clause := .duty "设施移交后在保修期内的" "建设单位" "承担质量保修责任"
theorem rule_d4a65dce4aa6_19 (f : Key → Fact) :
    evaluate check_d4a65dce4aa6_19 f = .opposed ↔ Opposed check_d4a65dce4aa6_19 f :=
  opposed_iff _ _
example : probes check_d4a65dce4aa6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第四十六条（节选）　任何单位和个人因故意或者过失造成城市照明设施损毁的，应当依法承担赔偿责任。
条件义务
-/
def check_d4a65dce4aa6_46 : Clause := .duty "任何单位和个人因故意或者过失造成城市照明设施损毁的" "" "依法承担赔偿责任"
theorem rule_d4a65dce4aa6_46 (f : Key → Fact) :
    evaluate check_d4a65dce4aa6_46 f = .opposed ↔ Opposed check_d4a65dce4aa6_46 f :=
  opposed_iff _ _
example : probes check_d4a65dce4aa6_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十九条（节选）　企业事业单位、社会团体和其他组织应当根据本行业、本单位的特点制定文明行为公约、守则，并将文明行为列入本单位入职培训内容。
并列义务
-/
def check_44829883b391_49 : Clause := .both "企业事业单位、社会团体和其他组织" "根据本行业、本单位的特点制定文明行为公约、守则" "将文明行为列入本单位入职培训内容"
theorem rule_44829883b391_49 (f : Key → Fact) :
    evaluate check_44829883b391_49 f = .opposed ↔ Opposed check_44829883b391_49 f :=
  opposed_iff _ _
example : probes check_44829883b391_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第十五条（节选）　对不符合国土空间用途管制要求的，不得办理规划许可。
条件禁止
-/
def check_c4f8107887d8_15 : Clause := .ban "对不符合国土空间用途管制要求的" "" "办理规划许可"
theorem rule_c4f8107887d8_15 (f : Key → Fact) :
    evaluate check_c4f8107887d8_15 f = .opposed ↔ Opposed check_c4f8107887d8_15 f :=
  opposed_iff _ _
example : probes check_c4f8107887d8_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第二十一条（节选）　排污单位应当按照法律、行政法规和国务院生态环境、水行政主管部门的规定设置入河排污口，并安装标志牌。
并列义务
-/
def check_c4f8107887d8_21 : Clause := .both "排污单位" "按照法律、行政法规和国务院生态环境、水行政主管部门的规定设置入河排污口" "安装标志牌"
theorem rule_c4f8107887d8_21 (f : Key → Fact) :
    evaluate check_c4f8107887d8_21 f = .opposed ↔ Opposed check_c4f8107887d8_21 f :=
  opposed_iff _ _
example : probes check_c4f8107887d8_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第三条（节选）　市人民政府应当具体划定漳泽湖保护区范围及重点保护区，并向社会公布。
并列义务
-/
def check_a782ba9ca328_3 : Clause := .both "市人民政府" "具体划定漳泽湖保护区范围及重点保护区" "向社会公布"
theorem rule_a782ba9ca328_3 (f : Key → Fact) :
    evaluate check_a782ba9ca328_3 f = .opposed ↔ Opposed check_a782ba9ca328_3 f :=
  opposed_iff _ _
example : probes check_a782ba9ca328_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第二十一条（节选）　市、县级人民政府应当组织相关部门建立漳泽湖生态环境保护与修复一体化联合执法检查机制，并对联合执法检查中发现的问题依法处理。
并列义务
-/
def check_a782ba9ca328_21 : Clause := .both "市、县级人民政府" "组织相关部门建立漳泽湖生态环境保护与修复一体化联合执法检查机制" "对联合执法检查中发现的问题依法处理"
theorem rule_a782ba9ca328_21 (f : Key → Fact) :
    evaluate check_a782ba9ca328_21 f = .opposed ↔ Opposed check_a782ba9ca328_21 f :=
  opposed_iff _ _
example : probes check_a782ba9ca328_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第二十二条（节选）　市、县级人民政府应当建立漳泽湖生态保护与修复目标责任考核评价制度，并定期将河湖生态保护与修复目标完成情况向本级人民代表大会常务委员会报告。
并列义务
-/
def check_a782ba9ca328_22 : Clause := .both "市、县级人民政府" "建立漳泽湖生态保护与修复目标责任考核评价制度" "定期将河湖生态保护与修复目标完成情况向本级人民代表大会常务委员会报告"
theorem rule_a782ba9ca328_22 (f : Key → Fact) :
    evaluate check_a782ba9ca328_22 f = .opposed ↔ Opposed check_a782ba9ca328_22 f :=
  opposed_iff _ _
example : probes check_a782ba9ca328_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十二条（节选）　将生活垃圾转运到其他县（区）集中处理的，应当向该县（区）支付生态环境补偿费。
条件义务
-/
def check_49cfae28f287_12 : Clause := .duty "将生活垃圾转运到其他县（区）集中处理的" "" "向该县（区）支付生态环境补偿费"
theorem rule_49cfae28f287_12 (f : Key → Fact) :
    evaluate check_49cfae28f287_12 f = .opposed ↔ Opposed check_49cfae28f287_12 f :=
  opposed_iff _ _
example : probes check_49cfae28f287_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第二十条（节选）　市、县（区）住房和城乡建设主管部门应当会同发展和改革、生态环境等部门组织制定建设工程配套生活垃圾分类设施建设规范，并纳入建设项目公共服务设施配套的规划设置要求。
并列义务
-/
def check_49cfae28f287_20 : Clause := .both "市、县（区）住房和城乡建设主管部门" "会同发展和改革、生态环境等部门组织制定建设工程配套生活垃圾分类设施建设规范" "纳入建设项目公共服务设施配套的规划设置要求"
theorem rule_49cfae28f287_20 (f : Key → Fact) :
    evaluate check_49cfae28f287_20 f = .opposed ↔ Opposed check_49cfae28f287_20 f :=
  opposed_iff _ _
example : probes check_49cfae28f287_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四十三条（节选）　因突发事由、设施检修、调整等暂停处理或者许可限期内需要终止分类收集、运输或者处理经营活动的，应当按照与生活垃圾分类管理部门签订的经营协议办理相关手续。
条件义务
-/
def check_49cfae28f287_43 : Clause := .duty "因突发事由、设施检修、调整等暂停处理或者许可限期内需要终止分类收集、运输或者处理经营活动的" "" "按照与生活垃圾分类管理部门签订的经营协议办理相关手续"
theorem rule_49cfae28f287_43 (f : Key → Fact) :
    evaluate check_49cfae28f287_43 f = .opposed ↔ Opposed check_49cfae28f287_43 f :=
  opposed_iff _ _
example : probes check_49cfae28f287_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第五十条（节选）　市、县（区）人民政府应当将生活垃圾污染环境防治情况纳入环境状况和环境保护目标完成情况年度报告，并向本级人民代表大会常务委员会报告工作。
并列义务
-/
def check_49cfae28f287_50 : Clause := .both "市、县（区）人民政府" "将生活垃圾污染环境防治情况纳入环境状况和环境保护目标完成情况年度报告" "向本级人民代表大会常务委员会报告工作"
theorem rule_49cfae28f287_50 (f : Key → Fact) :
    evaluate check_49cfae28f287_50 f = .opposed ↔ Opposed check_49cfae28f287_50 f :=
  opposed_iff _ _
example : probes check_49cfae28f287_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第三十三条（节选）　因抢救伤员需变动现场的，应当标明位置。
条件义务
-/
def check_f3ddab4cf500_33 : Clause := .duty "因抢救伤员需变动现场的" "" "标明位置"
theorem rule_f3ddab4cf500_33 (f : Key → Fact) :
    evaluate check_f3ddab4cf500_33 f = .opposed ↔ Opposed check_f3ddab4cf500_33 f :=
  opposed_iff _ _
example : probes check_f3ddab4cf500_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第十一条（节选）　电梯制造单位委托其他单位进行电梯安装、改造、修理的，受委托单位不得转委托或者变相转委托电梯安装、改造、修理业务。
条件禁止
-/
def check_c8d1b7493e21_11 : Clause := .ban "电梯制造单位委托其他单位进行电梯安装、改造、修理的" "受委托单位" "转委托或者变相转委托电梯安装、改造、修理业务"
theorem rule_c8d1b7493e21_11 (f : Key → Fact) :
    evaluate check_c8d1b7493e21_11 f = .opposed ↔ Opposed check_c8d1b7493e21_11 f :=
  opposed_iff _ _
example : probes check_c8d1b7493e21_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第十条（节选）　市、县（区）公安机关办理治安案件和刑事案件时发现见义勇为人员的，应当向行为发生地的见义勇为主管机构申报确认。
条件义务
-/
def check_510a1c28f8af_10 : Clause := .duty "市、县（区）公安机关办理治安案件和刑事案件时发现见义勇为人员的" "" "向行为发生地的见义勇为主管机构申报确认"
theorem rule_510a1c28f8af_10 (f : Key → Fact) :
    evaluate check_510a1c28f8af_10 f = .opposed ↔ Opposed check_510a1c28f8af_10 f :=
  opposed_iff _ _
example : probes check_510a1c28f8af_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十八条（节选）　见义勇为负伤人员不符合享受工伤保险、不够评定伤残等级而又生活困难或者已享受见义勇为伤亡人员抚恤补助待遇仍有特殊生活困难的，当地县（区）人民政府应当采取措施给予帮扶。
条件义务
-/
def check_510a1c28f8af_28 : Clause := .duty "见义勇为负伤人员不符合享受工伤保险、不够评定伤残等级而又生活困难或者已享受见义勇为伤亡人员抚恤补助待遇仍有特殊生活困难的" "当地县（区）人民政府" "采取措施给予帮扶"
theorem rule_510a1c28f8af_28 (f : Key → Fact) :
    evaluate check_510a1c28f8af_28 f = .opposed ↔ Opposed check_510a1c28f8af_28 f :=
  opposed_iff _ _
example : probes check_510a1c28f8af_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十五条（节选）　见义勇为人员自主创业的，有关行政审批部门应当依法优先办理证照、减免有关费用。
条件义务
-/
def check_510a1c28f8af_35 : Clause := .duty "见义勇为人员自主创业的" "有关行政审批部门" "依法优先办理证照、减免有关费用"
theorem rule_510a1c28f8af_35 (f : Key → Fact) :
    evaluate check_510a1c28f8af_35 f = .opposed ↔ Opposed check_510a1c28f8af_35 f :=
  opposed_iff _ _
example : probes check_510a1c28f8af_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
