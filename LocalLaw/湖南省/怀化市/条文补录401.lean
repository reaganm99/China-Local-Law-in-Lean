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

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第二十条（节选）　行政审批机关应当制定极简审批程序和容缺审批材料清单，并向社会公开。
并列义务
-/
def check_c32f4876f2f3_20 : Clause := .both "行政审批机关" "制定极简审批程序和容缺审批材料清单" "向社会公开"
theorem rule_c32f4876f2f3_20 (f : Key → Fact) :
    evaluate check_c32f4876f2f3_20 f = .opposed ↔ Opposed check_c32f4876f2f3_20 f :=
  opposed_iff _ _
example : probes check_c32f4876f2f3_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第十六条（节选）　不列入常务委员会会议议程的，应当及时向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_11f709295a9f_16 : Clause := .duty "不列入常务委员会会议议程的" "" "及时向常务委员会会议报告或者向提案人说明"
theorem rule_11f709295a9f_16 (f : Key → Fact) :
    evaluate check_11f709295a9f_16 f = .opposed ↔ Opposed check_11f709295a9f_16 f :=
  opposed_iff _ _
example : probes check_11f709295a9f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第二十三条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_11f709295a9f_23 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_11f709295a9f_23 (f : Key → Fact) :
    evaluate check_11f709295a9f_23 f = .opposed ↔ Opposed check_11f709295a9f_23 f :=
  opposed_iff _ _
example : probes check_11f709295a9f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十一条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_11f709295a9f_41 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的地方性法规文本"
theorem rule_11f709295a9f_41 (f : Key → Fact) :
    evaluate check_11f709295a9f_41 f = .opposed ↔ Opposed check_11f709295a9f_41 f :=
  opposed_iff _ _
example : probes check_11f709295a9f_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第四十二条（节选）　有关国家机关未能在规定的期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_11f709295a9f_42 : Clause := .duty "有关国家机关未能在规定的期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_11f709295a9f_42 (f : Key → Fact) :
    evaluate check_11f709295a9f_42 f = .opposed ↔ Opposed check_11f709295a9f_42 f :=
  opposed_iff _ _
example : probes check_11f709295a9f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第十一条（节选）　县（市、区）人民政府应当保障落实规划实施所需的建设用地，并完善水、电、路等基础设施。
并列义务
-/
def check_d9d0476b263e_11 : Clause := .both "县（市、区）人民政府" "保障落实规划实施所需的建设用地" "完善水、电、路等基础设施"
theorem rule_d9d0476b263e_11 (f : Key → Fact) :
    evaluate check_d9d0476b263e_11 f = .opposed ↔ Opposed check_d9d0476b263e_11 f :=
  opposed_iff _ _
example : probes check_d9d0476b263e_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第十八条（节选）　传统建筑的所有人或者使用人自筹资金修缮传统建筑的，市、县（市、区）人民政府应当给予财政补助、贷款贴息或奖励。
条件义务
-/
def check_d9d0476b263e_18 : Clause := .duty "传统建筑的所有人或者使用人自筹资金修缮传统建筑的" "市、县（市、区）人民政府" "给予财政补助、贷款贴息或奖励"
theorem rule_d9d0476b263e_18 (f : Key → Fact) :
    evaluate check_d9d0476b263e_18 f = .opposed ↔ Opposed check_d9d0476b263e_18 f :=
  opposed_iff _ _
example : probes check_d9d0476b263e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第三条（节选）　市、县（市、区）人民政府自然资源和规划主管部门应当强化土地供应保障，并且预留长远发展空间。
并列义务
-/
def check_9aa399e23cf7_3 : Clause := .both "市、县（市、区）人民政府自然资源和规划主管部门" "强化土地供应保障" "预留长远发展空间"
theorem rule_9aa399e23cf7_3 (f : Key → Fact) :
    evaluate check_9aa399e23cf7_3 f = .opposed ↔ Opposed check_9aa399e23cf7_3 f :=
  opposed_iff _ _
example : probes check_9aa399e23cf7_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第八条（节选）　建设项目适用停车设施配建标准不能满足停车需求的，应当根据实际停车需求配建停车泊位。
条件义务
-/
def check_30470bf9a6cb_8 : Clause := .duty "建设项目适用停车设施配建标准不能满足停车需求的" "" "根据实际停车需求配建停车泊位"
theorem rule_30470bf9a6cb_8 (f : Key → Fact) :
    evaluate check_30470bf9a6cb_8 f = .opposed ↔ Opposed check_30470bf9a6cb_8 f :=
  opposed_iff _ _
example : probes check_30470bf9a6cb_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第十三条（节选）　住宅小区内部和周边停车设施无法满足停车需求的，公安机关交通管理部门应当选择具备条件的道路允许居民在夜间、节假日等基本停车需求较大的时段限时免费停车。
条件义务
-/
def check_30470bf9a6cb_13 : Clause := .duty "住宅小区内部和周边停车设施无法满足停车需求的" "公安机关交通管理部门" "选择具备条件的道路允许居民在夜间、节假日等基本停车需求较大的时段限时免费停车"
theorem rule_30470bf9a6cb_13 (f : Key → Fact) :
    evaluate check_30470bf9a6cb_13 f = .opposed ↔ Opposed check_30470bf9a6cb_13 f :=
  opposed_iff _ _
example : probes check_30470bf9a6cb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第十二条（节选）　涉及占用农用地的，应当自受理行政许可申请之日起三个月内完成转用审批手续。
条件义务
-/
def check_b4ed4de3f226_12 : Clause := .duty "涉及占用农用地的" "" "自受理行政许可申请之日起三个月内完成转用审批手续"
theorem rule_b4ed4de3f226_12 (f : Key → Fact) :
    evaluate check_b4ed4de3f226_12 f = .opposed ↔ Opposed check_b4ed4de3f226_12 f :=
  opposed_iff _ _
example : probes check_b4ed4de3f226_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第十七条（节选）　农村村民未采用通用设计图或者标准设计图集建房的，应当提供合格的住宅建设工程设计方案或者图纸。
条件义务
-/
def check_b4ed4de3f226_17 : Clause := .duty "农村村民未采用通用设计图或者标准设计图集建房的" "" "提供合格的住宅建设工程设计方案或者图纸"
theorem rule_b4ed4de3f226_17 (f : Key → Fact) :
    evaluate check_b4ed4de3f226_17 f = .opposed ↔ Opposed check_b4ed4de3f226_17 f :=
  opposed_iff _ _
example : probes check_b4ed4de3f226_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第二十条（节选）　农村村民未经审批擅自建房的，供电、供水单位不得办理供应或者接入手续。
条件禁止
-/
def check_b4ed4de3f226_20 : Clause := .ban "农村村民未经审批擅自建房的" "供电、供水单位" "办理供应或者接入手续"
theorem rule_b4ed4de3f226_20 (f : Key → Fact) :
    evaluate check_b4ed4de3f226_20 f = .opposed ↔ Opposed check_b4ed4de3f226_20 f :=
  opposed_iff _ _
example : probes check_b4ed4de3f226_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
