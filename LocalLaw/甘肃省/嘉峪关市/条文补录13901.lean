import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第二十七条（节选）　常务委员会会议认为有必要提请人民代表大会审议的地方性法规案，经常务委员会会议决定，提请代表大会审议。
指定主体实际经办的核对
-/
def check_212ad163d4c3_27 : Rule :=
  ⟨"常务委员会会议认为有必要提请人民代表大会", "常务委员会会议认为有必要提请人民代表大会", "审议的地方性法规案，经常务委员会会议决定，提请代表大会审议", .routine⟩
theorem rule_212ad163d4c3_27 (e : Evidence) :
    completed check_212ad163d4c3_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_212ad163d4c3_27.scope = .yes ∧
    e.identity check_212ad163d4c3_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_212ad163d4c3_27.office check_212ad163d4c3_27.task = .yes ∧
    e.recorded check_212ad163d4c3_27.office check_212ad163d4c3_27.task = .yes ∧ routeCheck check_212ad163d4c3_27.route e = .yes :=
  completed_iff check_212ad163d4c3_27 e
example : tests check_212ad163d4c3_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
