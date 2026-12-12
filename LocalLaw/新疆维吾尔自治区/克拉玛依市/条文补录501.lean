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

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十六条（节选）　常务委员会决定接受辞职后，应当报市人民代表大会下次会议备案。
阶段义务
-/
def check_7867c84ff0fc_46 : Clause := .duty "常务委员会决定接受辞职后" "" "报市人民代表大会下次会议备案"
theorem rule_7867c84ff0fc_46 (f : Key → Fact) :
    evaluate check_7867c84ff0fc_46 f = .opposed ↔ Opposed check_7867c84ff0fc_46 f :=
  opposed_iff _ _
example : probes check_7867c84ff0fc_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
原文节选
第十八条（节选）　有关部门接到投诉、举报后，应当及时受理、处理并将处理结果向投诉人、举报人反馈。
阶段义务
-/
def check_a2056ca709d1_18 : Clause := .duty "有关部门接到投诉、举报后" "" "及时受理、处理并将处理结果向投诉人、举报人反馈"
theorem rule_a2056ca709d1_18 (f : Key → Fact) :
    evaluate check_a2056ca709d1_18 f = .opposed ↔ Opposed check_a2056ca709d1_18 f :=
  opposed_iff _ _
example : probes check_a2056ca709d1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第七条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_19c1c03c1a7a_7 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_19c1c03c1a7a_7 (f : Key → Fact) :
    evaluate check_19c1c03c1a7a_7 f = .opposed ↔ Opposed check_19c1c03c1a7a_7 f :=
  opposed_iff _ _
example : probes check_19c1c03c1a7a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第二十五条（节选）　在城市规划区内新建、改建、扩建工程建设前，建设单位或者个人应当依法向市自然资源主管部门申请核发建设工程规划许可证。
阶段义务
-/
def check_19c1c03c1a7a_25 : Clause := .duty "在城市规划区内新建、改建、扩建工程建设前" "建设单位或者个人" "依法向市自然资源主管部门申请核发建设工程规划许可证"
theorem rule_19c1c03c1a7a_25 (f : Key → Fact) :
    evaluate check_19c1c03c1a7a_25 f = .opposed ↔ Opposed check_19c1c03c1a7a_25 f :=
  opposed_iff _ _
example : probes check_19c1c03c1a7a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市城区蚊虫治理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40
原文节选
第五条（节选）　专业服务机构对地下管井实施化学防治时，供热、给排水等单位应当配合。
阶段义务
-/
def check_b112665c6913_5 : Clause := .duty "专业服务机构对地下管井实施化学防治时" "供热、给排水等单位" "配合"
theorem rule_b112665c6913_5 (f : Key → Fact) :
    evaluate check_b112665c6913_5 f = .opposed ↔ Opposed check_b112665c6913_5 f :=
  opposed_iff _ _
example : probes check_b112665c6913_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第十七条（节选）　石油工业遗产保护区确定后，市人民政府应当及时公布。
阶段义务
-/
def check_14f25fe57614_17 : Clause := .duty "石油工业遗产保护区确定后" "市人民政府" "及时公布"
theorem rule_14f25fe57614_17 (f : Key → Fact) :
    evaluate check_14f25fe57614_17 f = .opposed ↔ Opposed check_14f25fe57614_17 f :=
  opposed_iff _ _
example : probes check_14f25fe57614_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
