import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第二条（节选）　餐厨垃圾、绿化垃圾、市政污泥等固体废物的管理规定由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_7f6cc3eec192_2 : Rule :=
  ⟨"餐厨垃圾、绿化垃圾、市政污泥等固体废物的管理规定由", "市人民政府", "另行制定", .routine⟩
theorem rule_7f6cc3eec192_2 (e : Evidence) :
    completed check_7f6cc3eec192_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_7f6cc3eec192_2.scope = .yes ∧
    e.identity check_7f6cc3eec192_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7f6cc3eec192_2.office check_7f6cc3eec192_2.task = .yes ∧
    e.recorded check_7f6cc3eec192_2.office check_7f6cc3eec192_2.task = .yes ∧ routeCheck check_7f6cc3eec192_2.route e = .yes :=
  completed_iff check_7f6cc3eec192_2 e
example : tests check_7f6cc3eec192_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
