import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第十九条（节选）　沿海县级人民政府对不宜连续开展海域养殖的区域实行阶段性休养，指导养殖单位和个人通过交替养殖区域、养殖方式或者养殖品种等方式实行轮养，降低养殖海域的开发利用强度。
指定主体实际经办的核对
-/
def check_d9b4be4ef8e4_19 : Rule :=
  ⟨"沿海县级人民政府", "沿海县级人民政府", "对不宜连续开展海域养殖的区域实行阶段性休养，指导养殖单位和个人通过交替养殖区域、养殖方式或者养殖品种等方式实行轮养，降低养殖海域的开发利用强度", .routine⟩
theorem rule_d9b4be4ef8e4_19 (e : Evidence) :
    completed check_d9b4be4ef8e4_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_d9b4be4ef8e4_19.scope = .yes ∧
    e.identity check_d9b4be4ef8e4_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d9b4be4ef8e4_19.office check_d9b4be4ef8e4_19.task = .yes ∧
    e.recorded check_d9b4be4ef8e4_19.office check_d9b4be4ef8e4_19.task = .yes ∧ routeCheck check_d9b4be4ef8e4_19.route e = .yes :=
  completed_iff check_d9b4be4ef8e4_19 e
example : tests check_d9b4be4ef8e4_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
