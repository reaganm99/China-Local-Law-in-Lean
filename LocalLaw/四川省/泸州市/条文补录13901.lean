import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第五十九条（节选）　常务委员会会议认为有必要提请市人民代表大会审议的地方性法规案，经常务委员会会议决定，提请市人民代表大会审议。
指定主体实际经办的核对
-/
def check_27c17fb32b75_59 : Rule :=
  ⟨"常务委员会会议认为有必要提请市人民代表大会", "常务委员会会议认为有必要提请市人民代表大会", "审议的地方性法规案，经常务委员会会议决定，提请市人民代表大会审议", .routine⟩
theorem rule_27c17fb32b75_59 (e : Evidence) :
    completed check_27c17fb32b75_59 e = true ↔ e.sameMatter = true ∧ e.conditions check_27c17fb32b75_59.scope = .yes ∧
    e.identity check_27c17fb32b75_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_27c17fb32b75_59.office check_27c17fb32b75_59.task = .yes ∧
    e.recorded check_27c17fb32b75_59.office check_27c17fb32b75_59.task = .yes ∧ routeCheck check_27c17fb32b75_59.route e = .yes :=
  completed_iff check_27c17fb32b75_59 e
example : tests check_27c17fb32b75_59 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
