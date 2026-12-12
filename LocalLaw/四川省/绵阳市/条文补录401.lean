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

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十六条（节选）　涉及需要省人民代表大会常务委员会审查批准的立法项目的，应当报省人民代表大会常务委员会法制工作机构。
条件义务
-/
def check_72594047bd5b_16 : Clause := .duty "涉及需要省人民代表大会常务委员会审查批准的立法项目的" "" "报省人民代表大会常务委员会法制工作机构"
theorem rule_72594047bd5b_16 (f : Key → Fact) :
    evaluate check_72594047bd5b_16 f = .opposed ↔ Opposed check_72594047bd5b_16 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十九条（节选）　由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的，市人民政府有关部门应当参与配合。
条件义务
-/
def check_72594047bd5b_19 : Clause := .duty "由市人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的" "市人民政府有关部门" "参与配合"
theorem rule_72594047bd5b_19 (f : Key → Fact) :
    evaluate check_72594047bd5b_19 f = .opposed ↔ Opposed check_72594047bd5b_19 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第二十三条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_72594047bd5b_23 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_72594047bd5b_23 (f : Key → Fact) :
    evaluate check_72594047bd5b_23 f = .opposed ↔ Opposed check_72594047bd5b_23 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第三十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_72594047bd5b_34 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_72594047bd5b_34 (f : Key → Fact) :
    evaluate check_72594047bd5b_34 f = .opposed ↔ Opposed check_72594047bd5b_34 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第四十二条（节选）　对有关的专门委员会的重要审议意见、有关的常务委员会工作机构的重要审查意见没有采纳的，应当向有关的专门委员会、常务委员会工作机构反馈。
条件义务
-/
def check_72594047bd5b_42 : Clause := .duty "对有关的专门委员会的重要审议意见、有关的常务委员会工作机构的重要审查意见没有采纳的" "" "向有关的专门委员会、常务委员会工作机构反馈"
theorem rule_72594047bd5b_42 (f : Key → Fact) :
    evaluate check_72594047bd5b_42 f = .opposed ↔ Opposed check_72594047bd5b_42 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五十五条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_72594047bd5b_55 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_72594047bd5b_55 (f : Key → Fact) :
    evaluate check_72594047bd5b_55 f = .opposed ↔ Opposed check_72594047bd5b_55 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_72594047bd5b_58 : Clause := .duty "市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_72594047bd5b_58 (f : Key → Fact) :
    evaluate check_72594047bd5b_58 f = .opposed ↔ Opposed check_72594047bd5b_58 f :=
  opposed_iff _ _
example : probes check_72594047bd5b_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二十三条（节选）　个人在重点管理区内养犬的，应当在居所内饲养。
条件义务
-/
def check_f16a70cecd1a_23 : Clause := .duty "个人在重点管理区内养犬的" "" "在居所内饲养"
theorem rule_f16a70cecd1a_23 (f : Key → Fact) :
    evaluate check_f16a70cecd1a_23 f = .opposed ↔ Opposed check_f16a70cecd1a_23 f :=
  opposed_iff _ _
example : probes check_f16a70cecd1a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二十六条（节选）　携带犬只乘坐巡游出租汽车和网约车的，应当征得驾驶人的同意。
条件义务
-/
def check_f16a70cecd1a_26 : Clause := .duty "携带犬只乘坐巡游出租汽车和网约车的" "" "征得驾驶人的同意"
theorem rule_f16a70cecd1a_26 (f : Key → Fact) :
    evaluate check_f16a70cecd1a_26 f = .opposed ↔ Opposed check_f16a70cecd1a_26 f :=
  opposed_iff _ _
example : probes check_f16a70cecd1a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二十九条（节选）　任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的，应当立即向所在地的农业农村主管部门或者动物疫病预防控制机构报告。
条件义务
-/
def check_f16a70cecd1a_29 : Clause := .duty "任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的" "" "立即向所在地的农业农村主管部门或者动物疫病预防控制机构报告"
theorem rule_f16a70cecd1a_29 (f : Key → Fact) :
    evaluate check_f16a70cecd1a_29 f = .opposed ↔ Opposed check_f16a70cecd1a_29 f :=
  opposed_iff _ _
example : probes check_f16a70cecd1a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第二十五条（节选）　不具备就近处理条件的，应当妥善储存并定期运输到指定的垃圾处理场所集中处理或者转运站集中转运。
条件义务
-/
def check_6b618fdf92f3_25 : Clause := .duty "不具备就近处理条件的" "" "妥善储存并定期运输到指定的垃圾处理场所集中处理或者转运站集中转运"
theorem rule_6b618fdf92f3_25 (f : Key → Fact) :
    evaluate check_6b618fdf92f3_25 f = .opposed ↔ Opposed check_6b618fdf92f3_25 f :=
  opposed_iff _ _
example : probes check_6b618fdf92f3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第三十二条（节选）　发现畜禽养殖污染环境的，应当及时制止并向市人民政府生态环境主管部门及其派出机构或者市、县（市、区）人民政府农业农村主管部门报告。
条件义务
-/
def check_6b618fdf92f3_32 : Clause := .duty "发现畜禽养殖污染环境的" "" "及时制止并向市人民政府生态环境主管部门及其派出机构或者市、县（市、区）人民政府农业农村主管部门报告"
theorem rule_6b618fdf92f3_32 (f : Key → Fact) :
    evaluate check_6b618fdf92f3_32 f = .opposed ↔ Opposed check_6b618fdf92f3_32 f :=
  opposed_iff _ _
example : probes check_6b618fdf92f3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十六条（节选）　对历史建筑实施维护修缮、装修装饰的，应当符合保护手册的要求。
条件义务
-/
def check_08d775fd3901_26 : Clause := .duty "对历史建筑实施维护修缮、装修装饰的" "" "符合保护手册的要求"
theorem rule_08d775fd3901_26 (f : Key → Fact) :
    evaluate check_08d775fd3901_26 f = .opposed ↔ Opposed check_08d775fd3901_26 f :=
  opposed_iff _ _
example : probes check_08d775fd3901_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三十八条（节选）　在历史文化街区核心保护范围内新建、扩建必要的基础设施及公共服务设施和在历史文化街区建设控制地带内进行新建、扩建、改建等活动的，建设单位或者个人应当申请办理规划许可。
条件义务
-/
def check_08d775fd3901_38 : Clause := .duty "在历史文化街区核心保护范围内新建、扩建必要的基础设施及公共服务设施和在历史文化街区建设控制地带内进行新建、扩建、改建等活动的" "建设单位或者个人" "申请办理规划许可"
theorem rule_08d775fd3901_38 (f : Key → Fact) :
    evaluate check_08d775fd3901_38 f = .opposed ↔ Opposed check_08d775fd3901_38 f :=
  opposed_iff _ _
example : probes check_08d775fd3901_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第四十条（节选）　对社会力量承担保护改造、参与合理利用工作的，政府应当制定政策给予鼓励。
条件义务
-/
def check_08d775fd3901_40 : Clause := .duty "对社会力量承担保护改造、参与合理利用工作的" "政府" "制定政策给予鼓励"
theorem rule_08d775fd3901_40 (f : Key → Fact) :
    evaluate check_08d775fd3901_40 f = .opposed ↔ Opposed check_08d775fd3901_40 f :=
  opposed_iff _ _
example : probes check_08d775fd3901_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十三条（节选）　县（市、区）人民政府文物主管部门应当在历史文化遗址保护名录公布后将保护责任书面告知保护责任人，并对保护责任人开展保护工作给予支持。
并列义务
-/
def check_c2bddb678f07_23 : Clause := .both "县（市、区）人民政府文物主管部门" "在历史文化遗址保护名录公布后将保护责任书面告知保护责任人" "对保护责任人开展保护工作给予支持"
theorem rule_c2bddb678f07_23 (f : Key → Fact) :
    evaluate check_c2bddb678f07_23 f = .opposed ↔ Opposed check_c2bddb678f07_23 f :=
  opposed_iff _ _
example : probes check_c2bddb678f07_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十五条（节选）　县（市、区）人民政府文物主管部门应当指导保护责任人进行抢救保护，并同时向市人民政府文物主管部门报告。
并列义务
-/
def check_c2bddb678f07_25 : Clause := .both "县（市、区）人民政府文物主管部门" "指导保护责任人进行抢救保护" "同时向市人民政府文物主管部门报告"
theorem rule_c2bddb678f07_25 (f : Key → Fact) :
    evaluate check_c2bddb678f07_25 f = .opposed ↔ Opposed check_c2bddb678f07_25 f :=
  opposed_iff _ _
example : probes check_c2bddb678f07_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第十五条（节选）　新建停车设施项目使用新增建设用地的，应当在土地利用年度计划指标中统筹安排。
条件义务
-/
def check_cf3157517ad5_15 : Clause := .duty "新建停车设施项目使用新增建设用地的" "" "在土地利用年度计划指标中统筹安排"
theorem rule_cf3157517ad5_15 (f : Key → Fact) :
    evaluate check_cf3157517ad5_15 f = .opposed ↔ Opposed check_cf3157517ad5_15 f :=
  opposed_iff _ _
example : probes check_cf3157517ad5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第十八条（节选）　设置时段性机动车停放区域和机动车临停快走区域的，公安机关交通管理部门应当在现场公示停放时段、停放范围等内容。
条件义务
-/
def check_cf3157517ad5_18 : Clause := .duty "设置时段性机动车停放区域和机动车临停快走区域的" "公安机关交通管理部门" "在现场公示停放时段、停放范围等内容"
theorem rule_cf3157517ad5_18 (f : Key → Fact) :
    evaluate check_cf3157517ad5_18 f = .opposed ↔ Opposed check_cf3157517ad5_18 f :=
  opposed_iff _ _
example : probes check_cf3157517ad5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第十五条（节选）　确需建设的，应当依法履行规划等审批手续。
条件义务
-/
def check_76429ab315e3_15 : Clause := .duty "确需建设的" "" "依法履行规划等审批手续"
theorem rule_76429ab315e3_15 (f : Key → Fact) :
    evaluate check_76429ab315e3_15 f = .opposed ↔ Opposed check_76429ab315e3_15 f :=
  opposed_iff _ _
example : probes check_76429ab315e3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第二十六条（节选）　绿地（带）损坏、行道树缺株、枯死的，应当及时补植、更换。
条件义务
-/
def check_76429ab315e3_26 : Clause := .duty "绿地（带）损坏、行道树缺株、枯死的" "" "及时补植、更换"
theorem rule_76429ab315e3_26 (f : Key → Fact) :
    evaluate check_76429ab315e3_26 f = .opposed ↔ Opposed check_76429ab315e3_26 f :=
  opposed_iff _ _
example : probes check_76429ab315e3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第六十二条（节选）　违法行为轻微的，应当采取疏导、劝解、教育等措施。
条件义务
-/
def check_76429ab315e3_62 : Clause := .duty "违法行为轻微的" "" "采取疏导、劝解、教育等措施"
theorem rule_76429ab315e3_62 (f : Key → Fact) :
    evaluate check_76429ab315e3_62 f = .opposed ↔ Opposed check_76429ab315e3_62 f :=
  opposed_iff _ _
example : probes check_76429ab315e3_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第四条（节选）　市、县（市、区）人民政府应当将水环境保护工作纳入国民经济和社会发展规划，并将水环境保护目标完成情况作为对本级人民政府有关部门及其负责人和下级人民政府及其负责人考核评价的重要内容。
并列义务
-/
def check_958467b713fd_4 : Clause := .both "市、县（市、区）人民政府" "将水环境保护工作纳入国民经济和社会发展规划" "将水环境保护目标完成情况作为对本级人民政府有关部门及其负责人和下级人民政府及其负责人考核评价的重要内容"
theorem rule_958467b713fd_4 (f : Key → Fact) :
    evaluate check_958467b713fd_4 f = .opposed ↔ Opposed check_958467b713fd_4 f :=
  opposed_iff _ _
example : probes check_958467b713fd_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第八条（节选）　市、县（市）人民政府有关主管部门应当将海绵城市建设相关要求和内容纳入国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划，并将雨水年径流总量控制率作为刚性控制指标。
并列义务
-/
def check_660871b695af_8 : Clause := .both "市、县（市）人民政府有关主管部门" "将海绵城市建设相关要求和内容纳入国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划" "将雨水年径流总量控制率作为刚性控制指标"
theorem rule_660871b695af_8 (f : Key → Fact) :
    evaluate check_660871b695af_8 f = .opposed ↔ Opposed check_660871b695af_8 f :=
  opposed_iff _ _
example : probes check_660871b695af_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第二十一条（节选）　物业服务人指派的项目负责人应当具备相应专业技术和管理能力，并在到岗七日内告知物业所在地的居（村）民委员会。
并列义务
-/
def check_f64256987074_21 : Clause := .both "物业服务人指派的项目负责人" "具备相应专业技术和管理能力" "在到岗七日内告知物业所在地的居（村）民委员会"
theorem rule_f64256987074_21 (f : Key → Fact) :
    evaluate check_f64256987074_21 f = .opposed ↔ Opposed check_f64256987074_21 f :=
  opposed_iff _ _
example : probes check_f64256987074_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第二十五条（节选）　物业服务人发现存在高空坠物安全隐患的，应当通知业主、物业使用人及时处理。
条件义务
-/
def check_f64256987074_25 : Clause := .duty "物业服务人发现存在高空坠物安全隐患的" "" "通知业主、物业使用人及时处理"
theorem rule_f64256987074_25 (f : Key → Fact) :
    evaluate check_f64256987074_25 f = .opposed ↔ Opposed check_f64256987074_25 f :=
  opposed_iff _ _
example : probes check_f64256987074_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第二十七条（节选）　业主、物业使用人装饰装修房屋的，应当事先告知物业服务人。
条件义务
-/
def check_f64256987074_27 : Clause := .duty "业主、物业使用人装饰装修房屋的" "" "事先告知物业服务人"
theorem rule_f64256987074_27 (f : Key → Fact) :
    evaluate check_f64256987074_27 f = .opposed ↔ Opposed check_f64256987074_27 f :=
  opposed_iff _ _
example : probes check_f64256987074_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第二十八条（节选）　违法建设情形消除的，有关行政主管部门应当及时提请不动产登记机构进行变更备注。
条件义务
-/
def check_f64256987074_28 : Clause := .duty "违法建设情形消除的" "有关行政主管部门" "及时提请不动产登记机构进行变更备注"
theorem rule_f64256987074_28 (f : Key → Fact) :
    evaluate check_f64256987074_28 f = .opposed ↔ Opposed check_f64256987074_28 f :=
  opposed_iff _ _
example : probes check_f64256987074_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四十三条（节选）　县（市、区）人民政府有关行政主管部门接到投诉、举报的，应当及时依法处理。
条件义务
-/
def check_f64256987074_43 : Clause := .duty "县（市、区）人民政府有关行政主管部门接到投诉、举报的" "" "及时依法处理"
theorem rule_f64256987074_43 (f : Key → Fact) :
    evaluate check_f64256987074_43 f = .opposed ↔ Opposed check_f64256987074_43 f :=
  opposed_iff _ _
example : probes check_f64256987074_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二十四条（节选）　县（市、区）、乡镇人民政府和街道办事处需要居民委员会协助开展工作的，应当提供必要的工作经费、人员、信息支持和业务指导。
条件义务
-/
def check_e431ec3760cc_24 : Clause := .duty "县（市、区）、乡镇人民政府和街道办事处需要居民委员会协助开展工作的" "" "提供必要的工作经费、人员、信息支持和业务指导"
theorem rule_e431ec3760cc_24 (f : Key → Fact) :
    evaluate check_e431ec3760cc_24 f = .opposed ↔ Opposed check_e431ec3760cc_24 f :=
  opposed_iff _ _
example : probes check_e431ec3760cc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
