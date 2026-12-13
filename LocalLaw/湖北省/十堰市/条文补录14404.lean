import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第二十二条（节选）　村（居）民委员会负责本村（社区）范围内生活垃圾的清扫、分类、投放，根据实际情况合理配置保洁员，建立清扫保洁和日常巡查制度。
指定主体实际经办的核对
-/
def check_2fa121d39c19_22 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "负责本村（社区）范围内生活垃圾的清扫、分类、投放，根据实际情况合理配置保洁员，建立清扫保洁和日常巡查制度", .routine⟩
theorem rule_2fa121d39c19_22 (e : Evidence) :
    completed check_2fa121d39c19_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_2fa121d39c19_22.scope = .yes ∧
    e.identity check_2fa121d39c19_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2fa121d39c19_22.office check_2fa121d39c19_22.task = .yes ∧
    e.recorded check_2fa121d39c19_22.office check_2fa121d39c19_22.task = .yes ∧ routeCheck check_2fa121d39c19_22.route e = .yes :=
  completed_iff check_2fa121d39c19_22 e
example : tests check_2fa121d39c19_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
