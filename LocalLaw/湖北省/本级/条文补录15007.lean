import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第三十七条（节选）　退回人员返回原征集地后，由原征集地人民政府按照国家和省有关规定纳入社会保障体系，享受相应待遇。
指定主体实际经办的核对
-/
def check_968c326561c4_37 : Rule :=
  ⟨"退回人员返回原征集地后，由", "原征集地人民政府", "按照国家和省有关规定纳入社会保障体系，享受相应待遇", .routine⟩
theorem rule_968c326561c4_37 (e : Evidence) :
    completed check_968c326561c4_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_968c326561c4_37.scope = .yes ∧
    e.identity check_968c326561c4_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_968c326561c4_37.office check_968c326561c4_37.task = .yes ∧
    e.recorded check_968c326561c4_37.office check_968c326561c4_37.task = .yes ∧ routeCheck check_968c326561c4_37.route e = .yes :=
  completed_iff check_968c326561c4_37 e
example : tests check_968c326561c4_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
