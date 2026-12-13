import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第三条（节选）　重大建设工程的具体范围由市人民政府确定并公布。
指定主体实际经办的核对
-/
def check_9068ab1e158f_3 : Rule :=
  ⟨"重大建设工程的具体范围由", "市人民政府", "确定并公布", .routine⟩
theorem rule_9068ab1e158f_3 (e : Evidence) :
    completed check_9068ab1e158f_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_9068ab1e158f_3.scope = .yes ∧
    e.identity check_9068ab1e158f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9068ab1e158f_3.office check_9068ab1e158f_3.task = .yes ∧
    e.recorded check_9068ab1e158f_3.office check_9068ab1e158f_3.task = .yes ∧ routeCheck check_9068ab1e158f_3.route e = .yes :=
  completed_iff check_9068ab1e158f_3 e
example : tests check_9068ab1e158f_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
