import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第二十三条（节选）　对保护规划未能有效实施的，应当纠正、处理。
分句条件义务
-/
def check_4ffdf117a502_23 : Branch := ⟨.d, "对保护规划未能有效实施的", "", "纠正、处理", ""⟩
theorem rule_4ffdf117a502_23 (e) :
    evaluate check_4ffdf117a502_23 e = .opposed ↔ Violated check_4ffdf117a502_23 e :=
  conflict_iff _ _
example : tests check_4ffdf117a502_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第三十二条（节选）　对亚鲁王非物质文化遗产资源进行挖掘整理、出版和艺术创作的，应当尊重其原真性和文化内涵，不得歪曲、贬损和滥用。
条件下的义务与禁止
-/
def check_4ffdf117a502_32 : Branch := ⟨.db, "对亚鲁王非物质文化遗产资源进行挖掘整理、出版和艺术创作的", "", "尊重其原真性和文化内涵", "歪曲、贬损和滥用"⟩
theorem rule_4ffdf117a502_32 (e) :
    evaluate check_4ffdf117a502_32 e = .opposed ↔ Violated check_4ffdf117a502_32 e :=
  conflict_iff _ _
example : tests check_4ffdf117a502_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第十一条（节选）　建设单车道的村道、组道时，应当根据地形地貌、工程难易程度和可视距离，科学合理设置错车道。
分句条件义务
-/
def check_561d2a8daa56_11 : Branch := ⟨.d, "建设单车道的村道、组道时", "", "根据地形地貌、工程难易程度和可视距离，科学合理设置错车道", ""⟩
theorem rule_561d2a8daa56_11 (e) :
    evaluate check_561d2a8daa56_11 e = .opposed ↔ Violated check_561d2a8daa56_11 e :=
  conflict_iff _ _
example : tests check_561d2a8daa56_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第十三条（节选）　农村公路建设项目和修复项目竣（交）工后，应当按照国家和省的有关规定进行竣（交）工验收；
分句条件义务
-/
def check_561d2a8daa56_13 : Branch := ⟨.d, "农村公路建设项目和修复项目竣（交）工后", "", "按照国家和省的有关规定进行竣（交）工验收", ""⟩
theorem rule_561d2a8daa56_13 (e) :
    evaluate check_561d2a8daa56_13 e = .opposed ↔ Violated check_561d2a8daa56_13 e :=
  conflict_iff _ _
example : tests check_561d2a8daa56_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第十五条（节选）　超过农村公路、桥梁、隧道限载、限高、限宽、限长的车辆运载不可解体物品时，应当按照指定的时间、路线、时速行驶，并悬挂明显标志。
条件下的两项义务
-/
def check_561d2a8daa56_15 : Branch := ⟨.dd, "超过农村公路、桥梁、隧道限载、限高、限宽、限长的车辆运载不可解体物品时", "", "按照指定的时间、路线、时速行驶", "悬挂明显标志"⟩
theorem rule_561d2a8daa56_15 (e) :
    evaluate check_561d2a8daa56_15 e = .opposed ↔ Violated check_561d2a8daa56_15 e :=
  conflict_iff _ _
example : tests check_561d2a8daa56_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第二十一条（节选）　确需砍伐的，应当办理审批手续，并按规定进行补种。
条件下的两项义务
-/
def check_561d2a8daa56_21 : Branch := ⟨.dd, "确需砍伐的", "", "办理审批手续", "按规定进行补种"⟩
theorem rule_561d2a8daa56_21 (e) :
    evaluate check_561d2a8daa56_21 e = .opposed ↔ Violated check_561d2a8daa56_21 e :=
  conflict_iff _ _
example : tests check_561d2a8daa56_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第十四条（节选）　书面或者电子文档征求意见的，应当写明反馈意见的时限、方式和相关要求，并附法规草案征求意见稿文本。
条件下的两项义务
-/
def check_f014f29b09b3_14 : Branch := ⟨.dd, "书面或者电子文档征求意见的", "", "写明反馈意见的时限、方式和相关要求", "附法规草案征求意见稿文本"⟩
theorem rule_f014f29b09b3_14 (e) :
    evaluate check_f014f29b09b3_14 e = .opposed ↔ Violated check_f014f29b09b3_14 e :=
  conflict_iff _ _
example : tests check_f014f29b09b3_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第三十七条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当予以反馈。
分句条件义务
-/
def check_f014f29b09b3_37 : Branch := ⟨.d, "对有关专门委员会的重要审议意见没有采纳的", "", "予以反馈", ""⟩
theorem rule_f014f29b09b3_37 (e) :
    evaluate check_f014f29b09b3_37 e = .opposed ↔ Violated check_f014f29b09b3_37 e :=
  conflict_iff _ _
example : tests check_f014f29b09b3_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十一条（节选）　未经竣工核验合格的，不得使用房屋。
分句条件禁止
-/
def check_e20c5a812fd7_21 : Branch := ⟨.b, "未经竣工核验合格的", "", "使用房屋", ""⟩
theorem rule_e20c5a812fd7_21 (e) :
    evaluate check_e20c5a812fd7_21 e = .opposed ↔ Violated check_e20c5a812fd7_21 e :=
  conflict_iff _ _
example : tests check_e20c5a812fd7_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第十四条（节选）　自然资源部门在核实提出建设项目规划条件时，应当明确海绵城市规划相关要求；
分句条件义务
-/
def check_71817b51683f_14 : Branch := ⟨.d, "自然资源部门在核实提出建设项目规划条件时", "", "明确海绵城市规划相关要求", ""⟩
theorem rule_71817b51683f_14 (e) :
    evaluate check_71817b51683f_14 e = .opposed ↔ Violated check_71817b51683f_14 e :=
  conflict_iff _ _
example : tests check_71817b51683f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第十五条（节选）　主体工程改造的，应当将海绵城市设施纳入计划，同步改造。
分句条件义务
-/
def check_71817b51683f_15 : Branch := ⟨.d, "主体工程改造的", "", "将海绵城市设施纳入计划，同步改造", ""⟩
theorem rule_71817b51683f_15 (e) :
    evaluate check_71817b51683f_15 e = .opposed ↔ Violated check_71817b51683f_15 e :=
  conflict_iff _ _
example : tests check_71817b51683f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第十六条（节选）　市政工程建设涉及虹山湖公园用地的，应当采取合理避让措施；
分句条件义务
-/
def check_5948e66cd92b_16 : Branch := ⟨.d, "市政工程建设涉及虹山湖公园用地的", "", "采取合理避让措施", ""⟩
theorem rule_5948e66cd92b_16 (e) :
    evaluate check_5948e66cd92b_16 e = .opposed ↔ Violated check_5948e66cd92b_16 e :=
  conflict_iff _ _
example : tests check_5948e66cd92b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第二十二条（节选）　在虹山湖公园内举办大型游乐等活动的，应当报经有关行政主管部门批准，并提前告知虹山湖公园管理机构。
条件下的两项义务
-/
def check_5948e66cd92b_22 : Branch := ⟨.dd, "在虹山湖公园内举办大型游乐等活动的", "", "报经有关行政主管部门批准", "提前告知虹山湖公园管理机构"⟩
theorem rule_5948e66cd92b_22 (e) :
    evaluate check_5948e66cd92b_22 e = .opposed ↔ Violated check_5948e66cd92b_22 e :=
  conflict_iff _ _
example : tests check_5948e66cd92b_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第二十三条（节选）　造成损失或者生态环境破坏的，应当赔偿。
分句条件义务
-/
def check_5948e66cd92b_23 : Branch := ⟨.d, "造成损失或者生态环境破坏的", "", "赔偿", ""⟩
theorem rule_5948e66cd92b_23 (e) :
    evaluate check_5948e66cd92b_23 e = .opposed ↔ Violated check_5948e66cd92b_23 e :=
  conflict_iff _ _
example : tests check_5948e66cd92b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第二十四条（节选）　造成损失或者生态环境破坏的，应当赔偿。
分句条件义务
-/
def check_5948e66cd92b_24 : Branch := ⟨.d, "造成损失或者生态环境破坏的", "", "赔偿", ""⟩
theorem rule_5948e66cd92b_24 (e) :
    evaluate check_5948e66cd92b_24 e = .opposed ↔ Violated check_5948e66cd92b_24 e :=
  conflict_iff _ _
example : tests check_5948e66cd92b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
