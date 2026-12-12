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

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十条（节选）　区、县（市）人民政府应当保证本行政区域内所有适龄儿童、少年均有公办学校学习的席位，并组织适龄儿童、少年在户籍所在地学校免试就近入学。
并列义务
-/
def check_2f77d31f0e78_10 : Clause := .both "区、县（市）人民政府" "保证本行政区域内所有适龄儿童、少年均有公办学校学习的席位" "组织适龄儿童、少年在户籍所在地学校免试就近入学"
theorem rule_2f77d31f0e78_10 (f : Key → Fact) :
    evaluate check_2f77d31f0e78_10 f = .opposed ↔ Opposed check_2f77d31f0e78_10 f :=
  opposed_iff _ _
example : probes check_2f77d31f0e78_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十一条（节选）　学校应当严格按照学区划分的规定接收学生，并公布接收情况。
并列义务
-/
def check_2f77d31f0e78_11 : Clause := .both "学校" "严格按照学区划分的规定接收学生" "公布接收情况"
theorem rule_2f77d31f0e78_11 (f : Key → Fact) :
    evaluate check_2f77d31f0e78_11 f = .opposed ↔ Opposed check_2f77d31f0e78_11 f :=
  opposed_iff _ _
example : probes check_2f77d31f0e78_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第十三条（节选）　居民委员会、村民委员会发现未入学的适龄儿童、少年或者辍学学生的，应当及时向乡镇人民政府、街道办事处报告。
条件义务
-/
def check_2f77d31f0e78_13 : Clause := .duty "居民委员会、村民委员会发现未入学的适龄儿童、少年或者辍学学生的" "" "及时向乡镇人民政府、街道办事处报告"
theorem rule_2f77d31f0e78_13 (f : Key → Fact) :
    evaluate check_2f77d31f0e78_13 f = .opposed ↔ Opposed check_2f77d31f0e78_13 f :=
  opposed_iff _ _
example : probes check_2f77d31f0e78_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第二十五条（节选）　需要维修、改造的，应当及时予以维修、改造。
条件义务
-/
def check_2f77d31f0e78_25 : Clause := .duty "需要维修、改造的" "" "及时予以维修、改造"
theorem rule_2f77d31f0e78_25 (f : Key → Fact) :
    evaluate check_2f77d31f0e78_25 f = .opposed ↔ Opposed check_2f77d31f0e78_25 f :=
  opposed_iff _ _
example : probes check_2f77d31f0e78_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三十二条（节选）　对于需要实体证照的，应当与电子证照实行同步签发、同步更新、同步注销。
条件义务
-/
def check_1374f146715e_32 : Clause := .duty "对于需要实体证照的" "" "与电子证照实行同步签发、同步更新、同步注销"
theorem rule_1374f146715e_32 (f : Key → Fact) :
    evaluate check_1374f146715e_32 f = .opposed ↔ Opposed check_1374f146715e_32 f :=
  opposed_iff _ _
example : probes check_1374f146715e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三十四条（节选）　市和区、县（市）有关主管部门应当将承诺人履行承诺情况依法纳入本市公共信用信息管理系统，并加强事中事后监管。
并列义务
-/
def check_1374f146715e_34 : Clause := .both "市和区、县（市）有关主管部门" "将承诺人履行承诺情况依法纳入本市公共信用信息管理系统" "加强事中事后监管"
theorem rule_1374f146715e_34 (f : Key → Fact) :
    evaluate check_1374f146715e_34 f = .opposed ↔ Opposed check_1374f146715e_34 f :=
  opposed_iff _ _
example : probes check_1374f146715e_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第九条（节选）　市和区、县（市）人民政府应当在本级财政预算中安排扶持中小企业发展专项资金，并根据地方财政增长情况适当增加。
并列义务
-/
def check_47043b4c55d2_9 : Clause := .both "市和区、县（市）人民政府" "在本级财政预算中安排扶持中小企业发展专项资金" "根据地方财政增长情况适当增加"
theorem rule_47043b4c55d2_9 (f : Key → Fact) :
    evaluate check_47043b4c55d2_9 f = .opposed ↔ Opposed check_47043b4c55d2_9 f :=
  opposed_iff _ _
example : probes check_47043b4c55d2_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第十条（节选）　已建的居民住宅区配套公共体育设施不足的，市和区、县（市）人民政府应当安排资金逐步补建。
条件义务
-/
def check_e2642e249346_10 : Clause := .duty "已建的居民住宅区配套公共体育设施不足的" "市和区、县（市）人民政府" "安排资金逐步补建"
theorem rule_e2642e249346_10 (f : Key → Fact) :
    evaluate check_e2642e249346_10 f = .opposed ↔ Opposed check_e2642e249346_10 f :=
  opposed_iff _ _
example : probes check_e2642e249346_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第十三条（节选）　对公路造成损坏的，应当按照损坏程度给予补偿。
条件义务
-/
def check_1dd93ce1ee1b_13 : Clause := .duty "对公路造成损坏的" "" "按照损坏程度给予补偿"
theorem rule_1dd93ce1ee1b_13 (f : Key → Fact) :
    evaluate check_1dd93ce1ee1b_13 f = .opposed ↔ Opposed check_1dd93ce1ee1b_13 f :=
  opposed_iff _ _
example : probes check_1dd93ce1ee1b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第五条（节选）　编制土地整治、农业综合开发等规划涉及农田水利设施的，应当征求本级人民政府水行政主管部门的意见。
条件义务
-/
def check_3bf5821a4a0a_5 : Clause := .duty "编制土地整治、农业综合开发等规划涉及农田水利设施的" "" "征求本级人民政府水行政主管部门的意见"
theorem rule_3bf5821a4a0a_5 (f : Key → Fact) :
    evaluate check_3bf5821a4a0a_5 f = .opposed ↔ Opposed check_3bf5821a4a0a_5 f :=
  opposed_iff _ _
example : probes check_3bf5821a4a0a_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第十一条（节选）　农村土地承包经营权依法流转的，应当同时明确该土地上农田水利设施的运行与维护主体。
条件义务
-/
def check_3bf5821a4a0a_11 : Clause := .duty "农村土地承包经营权依法流转的" "" "同时明确该土地上农田水利设施的运行与维护主体"
theorem rule_3bf5821a4a0a_11 (f : Key → Fact) :
    evaluate check_3bf5821a4a0a_11 f = .opposed ↔ Opposed check_3bf5821a4a0a_11 f :=
  opposed_iff _ _
example : probes check_3bf5821a4a0a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_cbc36c1f145c_33 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_cbc36c1f145c_33 (f : Key → Fact) :
    evaluate check_cbc36c1f145c_33 f = .opposed ↔ Opposed check_cbc36c1f145c_33 f :=
  opposed_iff _ _
example : probes check_cbc36c1f145c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第四十四条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_cbc36c1f145c_44 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_cbc36c1f145c_44 (f : Key → Fact) :
    evaluate check_cbc36c1f145c_44 f = .opposed ↔ Opposed check_cbc36c1f145c_44 f :=
  opposed_iff _ _
example : probes check_cbc36c1f145c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第十六条（节选）　口头申请的，调解组织应当当场记录申请人基本情况、申请调解的争议事项、理由和时间。
条件义务
-/
def check_e4657d5ccd5d_16 : Clause := .duty "口头申请的" "调解组织" "当场记录申请人基本情况、申请调解的争议事项、理由和时间"
theorem rule_e4657d5ccd5d_16 (f : Key → Fact) :
    evaluate check_e4657d5ccd5d_16 f = .opposed ↔ Opposed check_e4657d5ccd5d_16 f :=
  opposed_iff _ _
example : probes check_e4657d5ccd5d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第十八条（节选）　卫生健康主管部门应当加强对城市公共供水单位供水和用户水龙头出水水质的卫生监督监测，并至少每季度在市人民政府网站和主要新闻媒体上向社会发布一次监测信息。
并列义务
-/
def check_f2d8f4d6441a_18 : Clause := .both "卫生健康主管部门" "加强对城市公共供水单位供水和用户水龙头出水水质的卫生监督监测" "至少每季度在市人民政府网站和主要新闻媒体上向社会发布一次监测信息"
theorem rule_f2d8f4d6441a_18 (f : Key → Fact) :
    evaluate check_f2d8f4d6441a_18 f = .opposed ↔ Opposed check_f2d8f4d6441a_18 f :=
  opposed_iff _ _
example : probes check_f2d8f4d6441a_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十条（节选）　发现用水设施中水质受污染的，应当及时向市城市供水主管部门、卫生健康主管部门、城市供水单位及相关用户报告或者告知。
条件义务
-/
def check_f2d8f4d6441a_20 : Clause := .duty "发现用水设施中水质受污染的" "" "及时向市城市供水主管部门、卫生健康主管部门、城市供水单位及相关用户报告或者告知"
theorem rule_f2d8f4d6441a_20 (f : Key → Fact) :
    evaluate check_f2d8f4d6441a_20 f = .opposed ↔ Opposed check_f2d8f4d6441a_20 f :=
  opposed_iff _ _
example : probes check_f2d8f4d6441a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十八条（节选）　因工程建设确需改建、拆除或者迁移城市公共供水设施的，建设单位应当报自然资源主管部门和市城市供水主管部门批准。
条件义务
-/
def check_f2d8f4d6441a_28 : Clause := .duty "因工程建设确需改建、拆除或者迁移城市公共供水设施的" "建设单位" "报自然资源主管部门和市城市供水主管部门批准"
theorem rule_f2d8f4d6441a_28 (f : Key → Fact) :
    evaluate check_f2d8f4d6441a_28 f = .opposed ↔ Opposed check_f2d8f4d6441a_28 f :=
  opposed_iff _ _
example : probes check_f2d8f4d6441a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十九条（节选）　在城市公共供水设施安全保护区内进行施工作业的，施工单位应当及时通知城市公共供水单位。
条件义务
-/
def check_f2d8f4d6441a_29 : Clause := .duty "在城市公共供水设施安全保护区内进行施工作业的" "施工单位" "及时通知城市公共供水单位"
theorem rule_f2d8f4d6441a_29 (f : Key → Fact) :
    evaluate check_f2d8f4d6441a_29 f = .opposed ↔ Opposed check_f2d8f4d6441a_29 f :=
  opposed_iff _ _
example : probes check_f2d8f4d6441a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第三十五条（节选）　用户改变用水性质的，应当到城市公共供水单位办理变更手续。
条件义务
-/
def check_f2d8f4d6441a_35 : Clause := .duty "用户改变用水性质的" "" "到城市公共供水单位办理变更手续"
theorem rule_f2d8f4d6441a_35 (f : Key → Fact) :
    evaluate check_f2d8f4d6441a_35 f = .opposed ↔ Opposed check_f2d8f4d6441a_35 f :=
  opposed_iff _ _
example : probes check_f2d8f4d6441a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第二十五条（节选）　建设地下管线工程的，建设单位应当委托具有相应资质的测绘单位开展地下管线测量。
条件义务
-/
def check_bb6f50f8b131_25 : Clause := .duty "建设地下管线工程的" "建设单位" "委托具有相应资质的测绘单位开展地下管线测量"
theorem rule_bb6f50f8b131_25 (f : Key → Fact) :
    evaluate check_bb6f50f8b131_25 f = .opposed ↔ Opposed check_bb6f50f8b131_25 f :=
  opposed_iff _ _
example : probes check_bb6f50f8b131_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第五条（节选）　市和区、县（市）人民政府应当将市容和环境卫生事业纳入经济和社会发展规划，并组织实施。
并列义务
-/
def check_2f130a0cf90e_5 : Clause := .both "市和区、县（市）人民政府" "将市容和环境卫生事业纳入经济和社会发展规划" "组织实施"
theorem rule_2f130a0cf90e_5 (f : Key → Fact) :
    evaluate check_2f130a0cf90e_5 f = .opposed ↔ Opposed check_2f130a0cf90e_5 f :=
  opposed_iff _ _
example : probes check_2f130a0cf90e_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十条（节选）　出现破旧、污损的，应当及时粉饰、修饰。
条件义务
-/
def check_2f130a0cf90e_20 : Clause := .duty "出现破旧、污损的" "" "及时粉饰、修饰"
theorem rule_2f130a0cf90e_20 (f : Key → Fact) :
    evaluate check_2f130a0cf90e_20 f = .opposed ↔ Opposed check_2f130a0cf90e_20 f :=
  opposed_iff _ _
example : probes check_2f130a0cf90e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第四十三条（节选）　将环境卫生设施移交给环境卫生专业单位维护的，应当按照规定办理移交手续。
条件义务
-/
def check_2f130a0cf90e_43 : Clause := .duty "将环境卫生设施移交给环境卫生专业单位维护的" "" "按照规定办理移交手续"
theorem rule_2f130a0cf90e_43 (f : Key → Fact) :
    evaluate check_2f130a0cf90e_43 f = .opposed ↔ Opposed check_2f130a0cf90e_43 f :=
  opposed_iff _ _
example : probes check_2f130a0cf90e_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第四十五条（节选）　环境卫生设施实行有偿使用的，应当达到国家和省、市规定的标准、条件。
条件义务
-/
def check_2f130a0cf90e_45 : Clause := .duty "环境卫生设施实行有偿使用的" "" "达到国家和省、市规定的标准、条件"
theorem rule_2f130a0cf90e_45 (f : Key → Fact) :
    evaluate check_2f130a0cf90e_45 f = .opposed ↔ Opposed check_2f130a0cf90e_45 f :=
  opposed_iff _ _
example : probes check_2f130a0cf90e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第四十六条（节选）　公共场所没有附设公共厕所或者原有公共厕所数量不足的，市容和环境卫生主管部门应当根据需要组织建设。
条件义务
-/
def check_2f130a0cf90e_46 : Clause := .duty "公共场所没有附设公共厕所或者原有公共厕所数量不足的" "市容和环境卫生主管部门" "根据需要组织建设"
theorem rule_2f130a0cf90e_46 (f : Key → Fact) :
    evaluate check_2f130a0cf90e_46 f = .opposed ↔ Opposed check_2f130a0cf90e_46 f :=
  opposed_iff _ _
example : probes check_2f130a0cf90e_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第十八条（节选）　建设单位已向市城建档案馆或者区、县（市）城建档案馆（室）移交的城建档案资料需要变更、补充的，应当经城建档案资料的原形成单位确认后方可申请补充归档。
条件义务
-/
def check_0567c9cbefc0_18 : Clause := .duty "建设单位已向市城建档案馆或者区、县（市）城建档案馆（室）移交的城建档案资料需要变更、补充的" "" "经城建档案资料的原形成单位确认后方可申请补充归档"
theorem rule_0567c9cbefc0_18 (f : Key → Fact) :
    evaluate check_0567c9cbefc0_18 f = .opposed ↔ Opposed check_0567c9cbefc0_18 f :=
  opposed_iff _ _
example : probes check_0567c9cbefc0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第八条（节选）　订立、变更、终止租赁合同的，当事人应当向城市房屋租赁行政主管部门登记备案。
条件义务
-/
def check_60221131462e_8 : Clause := .duty "订立、变更、终止租赁合同的" "当事人" "向城市房屋租赁行政主管部门登记备案"
theorem rule_60221131462e_8 (f : Key → Fact) :
    evaluate check_60221131462e_8 f = .opposed ↔ Opposed check_60221131462e_8 f :=
  opposed_iff _ _
example : probes check_60221131462e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第二十条（节选）　城市房屋租赁行政主管部门发现利用出租房屋从事违法活动的，应当及时告知有关部门。
条件义务
-/
def check_60221131462e_20 : Clause := .duty "城市房屋租赁行政主管部门发现利用出租房屋从事违法活动的" "" "及时告知有关部门"
theorem rule_60221131462e_20 (f : Key → Fact) :
    evaluate check_60221131462e_20 f = .opposed ↔ Opposed check_60221131462e_20 f :=
  opposed_iff _ _
example : probes check_60221131462e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第十六条（节选）　影响交通通行的，应当及时调整或者取消。
条件义务
-/
def check_2429ea763ce3_16 : Clause := .duty "影响交通通行的" "" "及时调整或者取消"
theorem rule_2429ea763ce3_16 (f : Key → Fact) :
    evaluate check_2429ea763ce3_16 f = .opposed ↔ Opposed check_2429ea763ce3_16 f :=
  opposed_iff _ _
example : probes check_2429ea763ce3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三十一条（节选）　沿街商铺、单位需要临时占用道路停车泊位装卸货物的，应当不收费。
条件义务
-/
def check_2429ea763ce3_31 : Clause := .duty "沿街商铺、单位需要临时占用道路停车泊位装卸货物的" "" "不收费"
theorem rule_2429ea763ce3_31 (f : Key → Fact) :
    evaluate check_2429ea763ce3_31 f = .opposed ↔ Opposed check_2429ea763ce3_31 f :=
  opposed_iff _ _
example : probes check_2429ea763ce3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第三十条（节选）　市和区、县（市）人民政府应当将城市社区服务项目纳入政府购买服务指导性目录，并将政府购买服务经费纳入同级财政预算。
并列义务
-/
def check_d4a0d6f40023_30 : Clause := .both "市和区、县（市）人民政府" "将城市社区服务项目纳入政府购买服务指导性目录" "将政府购买服务经费纳入同级财政预算"
theorem rule_d4a0d6f40023_30 (f : Key → Fact) :
    evaluate check_d4a0d6f40023_30 f = .opposed ↔ Opposed check_d4a0d6f40023_30 f :=
  opposed_iff _ _
example : probes check_d4a0d6f40023_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第三十四条（节选）　市和区、县（市）人民政府应当对城市社区建设经费给予保障，并纳入同级财政预算。
并列义务
-/
def check_d4a0d6f40023_34 : Clause := .both "市和区、县（市）人民政府" "对城市社区建设经费给予保障" "纳入同级财政预算"
theorem rule_d4a0d6f40023_34 (f : Key → Fact) :
    evaluate check_d4a0d6f40023_34 f = .opposed ↔ Opposed check_d4a0d6f40023_34 f :=
  opposed_iff _ _
example : probes check_d4a0d6f40023_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第十三条（节选）　因调整绿线减少规划绿地的，应当落实新的规划绿地。
条件义务
-/
def check_a1efe5e31b9a_13 : Clause := .duty "因调整绿线减少规划绿地的" "" "落实新的规划绿地"
theorem rule_a1efe5e31b9a_13 (f : Key → Fact) :
    evaluate check_a1efe5e31b9a_13 f = .opposed ↔ Opposed check_a1efe5e31b9a_13 f :=
  opposed_iff _ _
example : probes check_a1efe5e31b9a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第三十三条（节选）　因条件限制不具备修剪能力的，绿地保护管理单位或者个人应当委托专业养护机构进行修剪。
条件义务
-/
def check_a1efe5e31b9a_33 : Clause := .duty "因条件限制不具备修剪能力的" "绿地保护管理单位或者个人" "委托专业养护机构进行修剪"
theorem rule_a1efe5e31b9a_33 (f : Key → Fact) :
    evaluate check_a1efe5e31b9a_33 f = .opposed ↔ Opposed check_a1efe5e31b9a_33 f :=
  opposed_iff _ _
example : probes check_a1efe5e31b9a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第四十条（节选）　在巡查中发现古树名木、古树名木后备资源生长有异常或者环境状况影响古树名木、古树名木后备资源生长的，市或者区、县（市）城市绿化主管部门应当及时采取保护措施。
条件义务
-/
def check_a1efe5e31b9a_40 : Clause := .duty "在巡查中发现古树名木、古树名木后备资源生长有异常或者环境状况影响古树名木、古树名木后备资源生长的" "市或者区、县（市）城市绿化主管部门" "及时采取保护措施"
theorem rule_a1efe5e31b9a_40 (f : Key → Fact) :
    evaluate check_a1efe5e31b9a_40 f = .opposed ↔ Opposed check_a1efe5e31b9a_40 f :=
  opposed_iff _ _
example : probes check_a1efe5e31b9a_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第十二条（节选）　单位或者个人投资建设城市道路的，应当符合城市道路的发展规划。
条件义务
-/
def check_986a460e49dd_12 : Clause := .duty "单位或者个人投资建设城市道路的" "" "符合城市道路的发展规划"
theorem rule_986a460e49dd_12 (f : Key → Fact) :
    evaluate check_986a460e49dd_12 f = .opposed ↔ Opposed check_986a460e49dd_12 f :=
  opposed_iff _ _
example : probes check_986a460e49dd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第十八条（节选）　确需移动的，应当提前办理审批手续。
条件义务
-/
def check_986a460e49dd_18 : Clause := .duty "确需移动的" "" "提前办理审批手续"
theorem rule_986a460e49dd_18 (f : Key → Fact) :
    evaluate check_986a460e49dd_18 f = .opposed ↔ Opposed check_986a460e49dd_18 f :=
  opposed_iff _ _
example : probes check_986a460e49dd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第三十二条（节选）　因工程建设需要挖掘城市道路（包括地下顶进施工）的，应当于每年二月末前将本年度计划报市政设施行政主管部门统一安排。
条件义务
-/
def check_986a460e49dd_32 : Clause := .duty "因工程建设需要挖掘城市道路（包括地下顶进施工）的" "" "于每年二月末前将本年度计划报市政设施行政主管部门统一安排"
theorem rule_986a460e49dd_32 (f : Key → Fact) :
    evaluate check_986a460e49dd_32 f = .opposed ↔ Opposed check_986a460e49dd_32 f :=
  opposed_iff _ _
example : probes check_986a460e49dd_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第十二条（节选）　市人民政府需要对战略规划作出部分调整的，应当依法将调整方案提请市人民代表大会常务委员会审查和批准。
条件义务
-/
def check_0126f2501054_12 : Clause := .duty "市人民政府需要对战略规划作出部分调整的" "" "依法将调整方案提请市人民代表大会常务委员会审查和批准"
theorem rule_0126f2501054_12 (f : Key → Fact) :
    evaluate check_0126f2501054_12 f = .opposed ↔ Opposed check_0126f2501054_12 f :=
  opposed_iff _ _
example : probes check_0126f2501054_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第二十一条（节选）　区、县（市）人民政府应当根据煤炭消费总量控制方案制定煤炭削减和清洁能源改造计划，并组织实施。
并列义务
-/
def check_98dd6e7f29af_21 : Clause := .both "区、县（市）人民政府" "根据煤炭消费总量控制方案制定煤炭削减和清洁能源改造计划" "组织实施"
theorem rule_98dd6e7f29af_21 (f : Key → Fact) :
    evaluate check_98dd6e7f29af_21 f = .opposed ↔ Opposed check_98dd6e7f29af_21 f :=
  opposed_iff _ _
example : probes check_98dd6e7f29af_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第四十五条（节选）　有关企业事业单位应当根据重污染天气应急预案的要求编制重污染天气应急响应操作方案，并按照规定执行相应的应急措施。
并列义务
-/
def check_98dd6e7f29af_45 : Clause := .both "有关企业事业单位" "根据重污染天气应急预案的要求编制重污染天气应急响应操作方案" "按照规定执行相应的应急措施"
theorem rule_98dd6e7f29af_45 (f : Key → Fact) :
    evaluate check_98dd6e7f29af_45 f = .opposed ↔ Opposed check_98dd6e7f29af_45 f :=
  opposed_iff _ _
example : probes check_98dd6e7f29af_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十五条（节选）　涉及个人隐私的，应当予以保密。
条件义务
-/
def check_6c9e04c59817_15 : Clause := .duty "涉及个人隐私的" "" "予以保密"
theorem rule_6c9e04c59817_15 (f : Key → Fact) :
    evaluate check_6c9e04c59817_15 f = .opposed ↔ Opposed check_6c9e04c59817_15 f :=
  opposed_iff _ _
example : probes check_6c9e04c59817_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第九条（节选）　已建成住宅区幼儿园设置不足的，当地人民政府应当将空置楼宇、校舍和办公用房以及其他富余的公共资源优先改建成幼儿园。
条件义务
-/
def check_7cc8d1f1f843_9 : Clause := .duty "已建成住宅区幼儿园设置不足的" "当地人民政府" "将空置楼宇、校舍和办公用房以及其他富余的公共资源优先改建成幼儿园"
theorem rule_7cc8d1f1f843_9 (f : Key → Fact) :
    evaluate check_7cc8d1f1f843_9 f = .opposed ↔ Opposed check_7cc8d1f1f843_9 f :=
  opposed_iff _ _
example : probes check_7cc8d1f1f843_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十七条（节选）　新建、改建、扩建幼儿园的，应当参照义务教育阶段中小学建设的有关规定减免相关费用。
条件义务
-/
def check_7cc8d1f1f843_27 : Clause := .duty "新建、改建、扩建幼儿园的" "" "参照义务教育阶段中小学建设的有关规定减免相关费用"
theorem rule_7cc8d1f1f843_27 (f : Key → Fact) :
    evaluate check_7cc8d1f1f843_27 f = .opposed ↔ Opposed check_7cc8d1f1f843_27 f :=
  opposed_iff _ _
example : probes check_7cc8d1f1f843_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第六条（节选）　市和区、县（市）人民政府应当根据国民经济和社会发展规划制定安全生产规划，并组织实施。
并列义务
-/
def check_0d54bd2d8dd6_6 : Clause := .both "市和区、县（市）人民政府" "根据国民经济和社会发展规划制定安全生产规划" "组织实施"
theorem rule_0d54bd2d8dd6_6 (f : Key → Fact) :
    evaluate check_0d54bd2d8dd6_6 f = .opposed ↔ Opposed check_0d54bd2d8dd6_6 f :=
  opposed_iff _ _
example : probes check_0d54bd2d8dd6_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十二条（节选）　现有控制性详细规划未明确或者不能满足有关居家养老服务设施标准的，应当按照标准将居家养老服务设施作为规划条件纳入土地出让合同。
条件义务
-/
def check_cc39fc899056_12 : Clause := .duty "现有控制性详细规划未明确或者不能满足有关居家养老服务设施标准的" "" "按照标准将居家养老服务设施作为规划条件纳入土地出让合同"
theorem rule_cc39fc899056_12 (f : Key → Fact) :
    evaluate check_cc39fc899056_12 f = .opposed ↔ Opposed check_cc39fc899056_12 f :=
  opposed_iff _ _
example : probes check_cc39fc899056_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第九条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_e37fe7aefd50_9 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_e37fe7aefd50_9 (f : Key → Fact) :
    evaluate check_e37fe7aefd50_9 f = .opposed ↔ Opposed check_e37fe7aefd50_9 f :=
  opposed_iff _ _
example : probes check_e37fe7aefd50_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第九条（节选）　确需压缩建设工期且具备可行性的，建设单位应当采取保证市政工程质量和安全的技术措施及方案。
条件义务
-/
def check_62c7126ac2c4_9 : Clause := .duty "确需压缩建设工期且具备可行性的" "建设单位" "采取保证市政工程质量和安全的技术措施及方案"
theorem rule_62c7126ac2c4_9 (f : Key → Fact) :
    evaluate check_62c7126ac2c4_9 f = .opposed ↔ Opposed check_62c7126ac2c4_9 f :=
  opposed_iff _ _
example : probes check_62c7126ac2c4_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第十八条（节选）　专职督学与被督导单位有利害关系或者其他关系可能影响教育督导工作公正进行的，应当回避。
条件义务
-/
def check_93e1e9685eff_18 : Clause := .duty "专职督学与被督导单位有利害关系或者其他关系可能影响教育督导工作公正进行的" "" "回避"
theorem rule_93e1e9685eff_18 (f : Key → Fact) :
    evaluate check_93e1e9685eff_18 f = .opposed ↔ Opposed check_93e1e9685eff_18 f :=
  opposed_iff _ _
example : probes check_93e1e9685eff_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第三十六条（节选）　市和区、县（市）教育、人力资源和社会保障、科技等有关主管部门应当鼓励企业事业单位、社会组织等引入和培育数字经济领域高层次、高技能人才，并在住房、子女教育、医疗服务、职称评定等方面予以支持。
并列义务
-/
def check_290cf068bc0e_36 : Clause := .both "市和区、县（市）教育、人力资源和社会保障、科技等有关主管部门" "鼓励企业事业单位、社会组织等引入和培育数字经济领域高层次、高技能人才" "在住房、子女教育、医疗服务、职称评定等方面予以支持"
theorem rule_290cf068bc0e_36 (f : Key → Fact) :
    evaluate check_290cf068bc0e_36 f = .opposed ↔ Opposed check_290cf068bc0e_36 f :=
  opposed_iff _ _
example : probes check_290cf068bc0e_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十八条（节选）　志愿者参加志愿服务活动做出突出贡献的，市和区、县（市）人民政府或者有关部门应当按照规定给予表彰、奖励。
条件义务
-/
def check_4d4d502c67ce_18 : Clause := .duty "志愿者参加志愿服务活动做出突出贡献的" "市和区、县（市）人民政府或者有关部门" "按照规定给予表彰、奖励"
theorem rule_4d4d502c67ce_18 (f : Key → Fact) :
    evaluate check_4d4d502c67ce_18 f = .opposed ↔ Opposed check_4d4d502c67ce_18 f :=
  opposed_iff _ _
example : probes check_4d4d502c67ce_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三十五条（节选）　市和区、县（市）精神文明建设工作机构应当开展社会文明程度指数测评工作，并对文明城市、文明单位、文明村镇、文明家庭、文明校园进行考核。
并列义务
-/
def check_4d4d502c67ce_35 : Clause := .both "市和区、县（市）精神文明建设工作机构" "开展社会文明程度指数测评工作" "对文明城市、文明单位、文明村镇、文明家庭、文明校园进行考核"
theorem rule_4d4d502c67ce_35 (f : Key → Fact) :
    evaluate check_4d4d502c67ce_35 f = .opposed ↔ Opposed check_4d4d502c67ce_35 f :=
  opposed_iff _ _
example : probes check_4d4d502c67ce_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十八条（节选）　经批准占用林地的，占用林地的单位应当依法缴纳植被恢复费。
条件义务
-/
def check_ea5a2d1917e1_18 : Clause := .duty "经批准占用林地的" "占用林地的单位" "依法缴纳植被恢复费"
theorem rule_ea5a2d1917e1_18 (f : Key → Fact) :
    evaluate check_ea5a2d1917e1_18 f = .opposed ↔ Opposed check_ea5a2d1917e1_18 f :=
  opposed_iff _ _
example : probes check_ea5a2d1917e1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十九条（节选）　因重大基础设施项目、民生项目等确需占用储备林地的，应当依法报请审核同意并办理建设用地审批手续。
条件义务
-/
def check_ea5a2d1917e1_19 : Clause := .duty "因重大基础设施项目、民生项目等确需占用储备林地的" "" "依法报请审核同意并办理建设用地审批手续"
theorem rule_ea5a2d1917e1_19 (f : Key → Fact) :
    evaluate check_ea5a2d1917e1_19 f = .opposed ↔ Opposed check_ea5a2d1917e1_19 f :=
  opposed_iff _ _
example : probes check_ea5a2d1917e1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第十七条（节选）　需要提前或者延长移交档案期限的，应当经同级档案行政管理部门同意。
条件义务
-/
def check_f70145dd7620_17 : Clause := .duty "需要提前或者延长移交档案期限的" "" "经同级档案行政管理部门同意"
theorem rule_f70145dd7620_17 (f : Key → Fact) :
    evaluate check_f70145dd7620_17 f = .opposed ↔ Opposed check_f70145dd7620_17 f :=
  opposed_iff _ _
example : probes check_f70145dd7620_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第十条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_8bc4ec1029c8_10 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_8bc4ec1029c8_10 (f : Key → Fact) :
    evaluate check_8bc4ec1029c8_10 f = .opposed ↔ Opposed check_8bc4ec1029c8_10 f :=
  opposed_iff _ _
example : probes check_8bc4ec1029c8_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第十二条（节选）　因实施分户供热改造给用热户装饰装修造成损坏的，供热单位应当予以修复。
条件义务
-/
def check_8bc4ec1029c8_12 : Clause := .duty "因实施分户供热改造给用热户装饰装修造成损坏的" "供热单位" "予以修复"
theorem rule_8bc4ec1029c8_12 (f : Key → Fact) :
    evaluate check_8bc4ec1029c8_12 f = .opposed ↔ Opposed check_8bc4ec1029c8_12 f :=
  opposed_iff _ _
example : probes check_8bc4ec1029c8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第二十三条（节选）　在共用供热设施保护范围内进行施工的，施工单位应当与供热单位商定保护措施。
条件义务
-/
def check_8bc4ec1029c8_23 : Clause := .duty "在共用供热设施保护范围内进行施工的" "施工单位" "与供热单位商定保护措施"
theorem rule_8bc4ec1029c8_23 (f : Key → Fact) :
    evaluate check_8bc4ec1029c8_23 f = .opposed ↔ Opposed check_8bc4ec1029c8_23 f :=
  opposed_iff _ _
example : probes check_8bc4ec1029c8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第十九条（节选）　建设单位必须提供完整、准确的申报资料，并对其真实性负责。
并列义务
-/
def check_55810b30d087_19 : Clause := .both "建设单位" "提供完整、准确的申报资料" "对其真实性负责"
theorem rule_55810b30d087_19 (f : Key → Fact) :
    evaluate check_55810b30d087_19 f = .opposed ↔ Opposed check_55810b30d087_19 f :=
  opposed_iff _ _
example : probes check_55810b30d087_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当组织编制既有建筑节能改造规划和年度改造计划，并组织实施。
并列义务
-/
def check_55810b30d087_22 : Clause := .both "市和区、县（市）人民政府" "组织编制既有建筑节能改造规划和年度改造计划" "组织实施"
theorem rule_55810b30d087_22 (f : Key → Fact) :
    evaluate check_55810b30d087_22 f = .opposed ↔ Opposed check_55810b30d087_22 f :=
  opposed_iff _ _
example : probes check_55810b30d087_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第十三条（节选）　市人民政府应当制定年度总量控制计划，并对重点水污染物排放总量控制指标的完成情况予以考核。
并列义务
-/
def check_f52b376657da_13 : Clause := .both "市人民政府" "制定年度总量控制计划" "对重点水污染物排放总量控制指标的完成情况予以考核"
theorem rule_f52b376657da_13 (f : Key → Fact) :
    evaluate check_f52b376657da_13 f = .opposed ↔ Opposed check_f52b376657da_13 f :=
  opposed_iff _ _
example : probes check_f52b376657da_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第十六条（节选）　新建、改建、扩大水体排污口的，应当经过市生态环境主管部门批准。
条件义务
-/
def check_f52b376657da_16 : Clause := .duty "新建、改建、扩大水体排污口的" "" "经过市生态环境主管部门批准"
theorem rule_f52b376657da_16 (f : Key → Fact) :
    evaluate check_f52b376657da_16 f = .opposed ↔ Opposed check_f52b376657da_16 f :=
  opposed_iff _ _
example : probes check_f52b376657da_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第二十四条（节选）　饮用水水源受到污染的，所在地人民政府或者市人民政府有关主管部门应当依法及时向社会发布有关饮用水水源污染状况、应急措施和恢复供水等相关信息。
条件义务
-/
def check_f52b376657da_24 : Clause := .duty "饮用水水源受到污染的" "所在地人民政府或者市人民政府有关主管部门" "依法及时向社会发布有关饮用水水源污染状况、应急措施和恢复供水等相关信息"
theorem rule_f52b376657da_24 (f : Key → Fact) :
    evaluate check_f52b376657da_24 f = .opposed ↔ Opposed check_f52b376657da_24 f :=
  opposed_iff _ _
example : probes check_f52b376657da_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四十二条（节选）　从事航运的船舶进入内河和港口的，应当遵守内河的船舶污染物排放标准。
条件义务
-/
def check_f52b376657da_42 : Clause := .duty "从事航运的船舶进入内河和港口的" "" "遵守内河的船舶污染物排放标准"
theorem rule_f52b376657da_42 (f : Key → Fact) :
    evaluate check_f52b376657da_42 f = .opposed ↔ Opposed check_f52b376657da_42 f :=
  opposed_iff _ _
example : probes check_f52b376657da_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第五十二条（节选）　污水处理单位将产生的污泥委托其他单位处置的，应当与被委托单位约定双方的污染防治责任。
条件义务
-/
def check_f52b376657da_52 : Clause := .duty "污水处理单位将产生的污泥委托其他单位处置的" "" "与被委托单位约定双方的污染防治责任"
theorem rule_f52b376657da_52 (f : Key → Fact) :
    evaluate check_f52b376657da_52 f = .opposed ↔ Opposed check_f52b376657da_52 f :=
  opposed_iff _ _
example : probes check_f52b376657da_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第五十六条（节选）　水产养殖排水直接排入水体的，应当符合受纳水体的水环境质量标准要求。
条件义务
-/
def check_f52b376657da_56 : Clause := .duty "水产养殖排水直接排入水体的" "" "符合受纳水体的水环境质量标准要求"
theorem rule_f52b376657da_56 (f : Key → Fact) :
    evaluate check_f52b376657da_56 f = .opposed ↔ Opposed check_f52b376657da_56 f :=
  opposed_iff _ _
example : probes check_f52b376657da_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第十九条（节选）　市自然资源主管部门应当依据相关规定制定建立市级湿地公园、湿地保护小区的标准，并组织实施。
并列义务
-/
def check_72b2a6ac4a80_19 : Clause := .both "市自然资源主管部门" "依据相关规定制定建立市级湿地公园、湿地保护小区的标准" "组织实施"
theorem rule_72b2a6ac4a80_19 (f : Key → Fact) :
    evaluate check_72b2a6ac4a80_19 f = .opposed ↔ Opposed check_72b2a6ac4a80_19 f :=
  opposed_iff _ _
example : probes check_72b2a6ac4a80_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第十四条（节选）　从事管道燃气、压缩天然气、液化天然气、液化石油气等经营的，应当向市或者区、县（市）城乡建设主管部门申请燃气经营许可。
条件义务
-/
def check_0c4013472330_14 : Clause := .duty "从事管道燃气、压缩天然气、液化天然气、液化石油气等经营的" "" "向市或者区、县（市）城乡建设主管部门申请燃气经营许可"
theorem rule_0c4013472330_14 (f : Key → Fact) :
    evaluate check_0c4013472330_14 f = .opposed ↔ Opposed check_0c4013472330_14 f :=
  opposed_iff _ _
example : probes check_0c4013472330_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十条（节选）　物业服务企业或者相关管理人经查实存在失信行为的，应当记入物业行业信用档案。
条件义务
-/
def check_81d0ef21968e_40 : Clause := .duty "物业服务企业或者相关管理人经查实存在失信行为的" "" "记入物业行业信用档案"
theorem rule_81d0ef21968e_40 (f : Key → Fact) :
    evaluate check_81d0ef21968e_40 f = .opposed ↔ Opposed check_81d0ef21968e_40 f :=
  opposed_iff _ _
example : probes check_81d0ef21968e_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十二条（节选）　业主对机动车辆有保管要求的，应当与物业服务企业另行约定。
条件义务
-/
def check_81d0ef21968e_42 : Clause := .duty "业主对机动车辆有保管要求的" "" "与物业服务企业另行约定"
theorem rule_81d0ef21968e_42 (f : Key → Fact) :
    evaluate check_81d0ef21968e_42 f = .opposed ↔ Opposed check_81d0ef21968e_42 f :=
  opposed_iff _ _
example : probes check_81d0ef21968e_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十七条（节选）　市和区、县（市）人民政府应当对配套设施不齐全、环境较差的旧住宅区进行改造整治，并向社会公布改造整治规划和年度计划。
并列义务
-/
def check_81d0ef21968e_47 : Clause := .both "市和区、县（市）人民政府" "对配套设施不齐全、环境较差的旧住宅区进行改造整治" "向社会公布改造整治规划和年度计划"
theorem rule_81d0ef21968e_47 (f : Key → Fact) :
    evaluate check_81d0ef21968e_47 f = .opposed ↔ Opposed check_81d0ef21968e_47 f :=
  opposed_iff _ _
example : probes check_81d0ef21968e_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第五条（节选）　农村集体经济组织、村（居）民委员会应当依法开展对耕地质量的保护，并配合相关主管部门和乡（镇）人民政府、涉农街道办事处依法做好耕地质量保护工作。
并列义务
-/
def check_cc8bf1ee6755_5 : Clause := .both "农村集体经济组织、村（居）民委员会" "依法开展对耕地质量的保护" "配合相关主管部门和乡（镇）人民政府、涉农街道办事处依法做好耕地质量保护工作"
theorem rule_cc8bf1ee6755_5 (f : Key → Fact) :
    evaluate check_cc8bf1ee6755_5 f = .opposed ↔ Opposed check_cc8bf1ee6755_5 f :=
  opposed_iff _ _
example : probes check_cc8bf1ee6755_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十五条（节选）　耕地使用者发现田间基础设施损坏的，应当及时向农村集体经济组织或者村（居）民委员会报告。
条件义务
-/
def check_cc8bf1ee6755_15 : Clause := .duty "耕地使用者发现田间基础设施损坏的" "" "及时向农村集体经济组织或者村（居）民委员会报告"
theorem rule_cc8bf1ee6755_15 (f : Key → Fact) :
    evaluate check_cc8bf1ee6755_15 f = .opposed ↔ Opposed check_cc8bf1ee6755_15 f :=
  opposed_iff _ _
example : probes check_cc8bf1ee6755_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第二十三条（节选）　市和区、县（市）农业农村主管部门应当建立耕地质量监测点，并设立标志。
并列义务
-/
def check_cc8bf1ee6755_23 : Clause := .both "市和区、县（市）农业农村主管部门" "建立耕地质量监测点" "设立标志"
theorem rule_cc8bf1ee6755_23 (f : Key → Fact) :
    evaluate check_cc8bf1ee6755_23 f = .opposed ↔ Opposed check_cc8bf1ee6755_23 f :=
  opposed_iff _ _
example : probes check_cc8bf1ee6755_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第十一条（节选）　尚未设置村邮站的，邮政企业应当与村委会签订接收转投协议。
条件义务
-/
def check_b4208d65eeef_11 : Clause := .duty "尚未设置村邮站的" "邮政企业" "与村委会签订接收转投协议"
theorem rule_b4208d65eeef_11 (f : Key → Fact) :
    evaluate check_b4208d65eeef_11 f = .opposed ↔ Opposed check_b4208d65eeef_11 f :=
  opposed_iff _ _
example : probes check_b4208d65eeef_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第十八条（节选）　邮政企业、快递企业造成邮件和快件延误、丢失、损毁、内件不符的，应当按照有关法律、法规及国家标准的规定予以赔偿。
条件义务
-/
def check_b4208d65eeef_18 : Clause := .duty "邮政企业、快递企业造成邮件和快件延误、丢失、损毁、内件不符的" "" "按照有关法律、法规及国家标准的规定予以赔偿"
theorem rule_b4208d65eeef_18 (f : Key → Fact) :
    evaluate check_b4208d65eeef_18 f = .opposed ↔ Opposed check_b4208d65eeef_18 f :=
  opposed_iff _ _
example : probes check_b4208d65eeef_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第五条（节选）　市和区、县（市）人民政府应当组织编制防御雷电灾害规划，并纳入城市总体规划。
并列义务
-/
def check_1a042d6476bf_5 : Clause := .both "市和区、县（市）人民政府" "组织编制防御雷电灾害规划" "纳入城市总体规划"
theorem rule_1a042d6476bf_5 (f : Key → Fact) :
    evaluate check_1a042d6476bf_5 f = .opposed ↔ Opposed check_1a042d6476bf_5 f :=
  opposed_iff _ _
example : probes check_1a042d6476bf_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第十四条（节选）　向市或者区、县（市）气象主管机构申请防雷装置设计审核的，应当提交防雷装置设计、施工图和《防雷装置设计审核申请书》。
条件义务
-/
def check_1a042d6476bf_14 : Clause := .duty "向市或者区、县（市）气象主管机构申请防雷装置设计审核的" "" "提交防雷装置设计、施工图和《防雷装置设计审核申请书》"
theorem rule_1a042d6476bf_14 (f : Key → Fact) :
    evaluate check_1a042d6476bf_14 f = .opposed ↔ Opposed check_1a042d6476bf_14 f :=
  opposed_iff _ _
example : probes check_1a042d6476bf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第十六条（节选）　确需变更和修改设计的，应当重新履行审核手续。
条件义务
-/
def check_1a042d6476bf_16 : Clause := .duty "确需变更和修改设计的" "" "重新履行审核手续"
theorem rule_1a042d6476bf_16 (f : Key → Fact) :
    evaluate check_1a042d6476bf_16 f = .opposed ↔ Opposed check_1a042d6476bf_16 f :=
  opposed_iff _ _
example : probes check_1a042d6476bf_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
