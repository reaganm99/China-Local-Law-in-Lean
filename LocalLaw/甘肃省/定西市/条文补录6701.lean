import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第十九条（节选）　汪氏家族墓地的旅游开发或者其他经营活动，应当遵守文物保护法律、法规的相关规定，
同一记录办理事项核对
-/
def check_cc4364dfccc8_19 : Rule :=
  ⟨"汪氏家族墓地的旅游开发或者其他经营活动，应当", false, .actObserve, "文物保护法律、法规的相关规定"⟩
theorem rule_cc4364dfccc8_19 (e : Evidence) :
    review check_cc4364dfccc8_19 e = .matched ↔ backed check_cc4364dfccc8_19 e :=
  matched_iff check_cc4364dfccc8_19 e
example : tests check_cc4364dfccc8_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
