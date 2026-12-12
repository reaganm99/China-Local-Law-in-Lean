import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第十九条（节选）　出租人是出租房安全管理责任主体，应当遵守出租房安全管理规定，
同一记录办理事项核对
-/
def check_f4fe4f2bf951_19 : Rule :=
  ⟨"出租人是出租房安全管理责任主体，应当", false, .actObserve, "出租房安全管理规定"⟩
theorem rule_f4fe4f2bf951_19 (e : Evidence) :
    review check_f4fe4f2bf951_19 e = .matched ↔ backed check_f4fe4f2bf951_19 e :=
  matched_iff check_f4fe4f2bf951_19 e
example : tests check_f4fe4f2bf951_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
