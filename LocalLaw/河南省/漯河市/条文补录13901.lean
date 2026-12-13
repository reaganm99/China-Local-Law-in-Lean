import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第三条（节选）　散煤污染防治坚持政府主导、部门实施、公众参与、防治结合、损害担责，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
指定主体实际经办的核对
-/
def check_d1ab598c05ba_3 : Rule :=
  ⟨"散煤污染防治坚持政府主导、部门", "散煤污染防治坚持政府主导、部门", "实施、公众参与、防治结合、损害担责，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治", .routine⟩
theorem rule_d1ab598c05ba_3 (e : Evidence) :
    completed check_d1ab598c05ba_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_d1ab598c05ba_3.scope = .yes ∧
    e.identity check_d1ab598c05ba_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d1ab598c05ba_3.office check_d1ab598c05ba_3.task = .yes ∧
    e.recorded check_d1ab598c05ba_3.office check_d1ab598c05ba_3.task = .yes ∧ routeCheck check_d1ab598c05ba_3.route e = .yes :=
  completed_iff check_d1ab598c05ba_3 e
example : tests check_d1ab598c05ba_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第五条（节选）　生态环境主管部门对散煤污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_d1ab598c05ba_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对散煤污染防治工作实施统一监督管理", .routine⟩
theorem rule_d1ab598c05ba_5 (e : Evidence) :
    completed check_d1ab598c05ba_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d1ab598c05ba_5.scope = .yes ∧
    e.identity check_d1ab598c05ba_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d1ab598c05ba_5.office check_d1ab598c05ba_5.task = .yes ∧
    e.recorded check_d1ab598c05ba_5.office check_d1ab598c05ba_5.task = .yes ∧ routeCheck check_d1ab598c05ba_5.route e = .yes :=
  completed_iff check_d1ab598c05ba_5 e
example : tests check_d1ab598c05ba_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
