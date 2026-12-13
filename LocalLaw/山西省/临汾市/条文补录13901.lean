import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第二十九条（节选）　农村厕所建设改造工作遵循政府组织、部门负责、社会参与、群众动手，因地制宜、分类指导的原则，按照群众接受、经济适用、维护方便、不污染公共水体的要求，普及不同水平的无害化卫生厕所。
指定主体实际经办的核对
-/
def check_d2161f2e7789_29 : Rule :=
  ⟨"农村厕所建设改造工作遵循政府组织、部门", "农村厕所建设改造工作遵循政府组织、部门", "负责、社会参与、群众动手，因地制宜、分类指导的原则，按照群众接受、经济适用、维护方便、不污染公共水体的要求，普及不同水平的无害化卫生厕所", .routine⟩
theorem rule_d2161f2e7789_29 (e : Evidence) :
    completed check_d2161f2e7789_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2161f2e7789_29.scope = .yes ∧
    e.identity check_d2161f2e7789_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2161f2e7789_29.office check_d2161f2e7789_29.task = .yes ∧
    e.recorded check_d2161f2e7789_29.office check_d2161f2e7789_29.task = .yes ∧ routeCheck check_d2161f2e7789_29.route e = .yes :=
  completed_iff check_d2161f2e7789_29 e
example : tests check_d2161f2e7789_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第七十四条（节选）　常务委员会对法规作出的立法解释，同法规具有同等法律效力。
指定主体实际经办的核对
-/
def check_832ca0ef4d41_74 : Rule :=
  ⟨"常务委员会", "常务委员会", "对法规作出的立法解释，同法规具有同等法律效力", .routine⟩
theorem rule_832ca0ef4d41_74 (e : Evidence) :
    completed check_832ca0ef4d41_74 e = true ↔ e.sameMatter = true ∧ e.conditions check_832ca0ef4d41_74.scope = .yes ∧
    e.identity check_832ca0ef4d41_74.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_832ca0ef4d41_74.office check_832ca0ef4d41_74.task = .yes ∧
    e.recorded check_832ca0ef4d41_74.office check_832ca0ef4d41_74.task = .yes ∧ routeCheck check_832ca0ef4d41_74.route e = .yes :=
  completed_iff check_832ca0ef4d41_74 e
example : tests check_832ca0ef4d41_74 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十条（节选）　市、县（市、区）人民政府在控制大气污染物排放总量的前提下，按照有利于总量减少的原则，逐步推行重点大气污染物排污权交易。
指定主体实际经办的核对
-/
def check_d442be7e0010_10 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "在控制大气污染物排放总量的前提下，按照有利于总量减少的原则，逐步推行重点大气污染物排污权交易", .routine⟩
theorem rule_d442be7e0010_10 (e : Evidence) :
    completed check_d442be7e0010_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_d442be7e0010_10.scope = .yes ∧
    e.identity check_d442be7e0010_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d442be7e0010_10.office check_d442be7e0010_10.task = .yes ∧
    e.recorded check_d442be7e0010_10.office check_d442be7e0010_10.task = .yes ∧ routeCheck check_d442be7e0010_10.route e = .yes :=
  completed_iff check_d442be7e0010_10 e
example : tests check_d442be7e0010_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第五条（节选）　区域内县级人民政府对本行政区域内晋西太德塬生态保护工作负责。
指定主体实际经办的核对
-/
def check_0653bb47e2a6_5 : Rule :=
  ⟨"区域内县级人民政府", "区域内县级人民政府", "对本行政区域内晋西太德塬生态保护工作负责", .routine⟩
theorem rule_0653bb47e2a6_5 (e : Evidence) :
    completed check_0653bb47e2a6_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0653bb47e2a6_5.scope = .yes ∧
    e.identity check_0653bb47e2a6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0653bb47e2a6_5.office check_0653bb47e2a6_5.task = .yes ∧
    e.recorded check_0653bb47e2a6_5.office check_0653bb47e2a6_5.task = .yes ∧ routeCheck check_0653bb47e2a6_5.route e = .yes :=
  completed_iff check_0653bb47e2a6_5 e
example : tests check_0653bb47e2a6_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第四条（节选）　市人民政府对全市行政区域内燃煤污染防治负责。
指定主体实际经办的核对
-/
def check_80641606b31d_4 : Rule :=
  ⟨"市人民政府", "市人民政府", "对全市行政区域内燃煤污染防治负责", .routine⟩
theorem rule_80641606b31d_4 (e : Evidence) :
    completed check_80641606b31d_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_80641606b31d_4.scope = .yes ∧
    e.identity check_80641606b31d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_80641606b31d_4.office check_80641606b31d_4.task = .yes ∧
    e.recorded check_80641606b31d_4.office check_80641606b31d_4.task = .yes ∧ routeCheck check_80641606b31d_4.route e = .yes :=
  completed_iff check_80641606b31d_4 e
example : tests check_80641606b31d_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
