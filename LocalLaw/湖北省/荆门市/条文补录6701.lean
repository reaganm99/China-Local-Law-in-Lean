import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第四条（节选）　城市管理应当遵循以人为本、依法治理、科学高效、公众参与的原则。
同一记录办理事项核对
-/
def check_0369012b6af4_4 : Rule :=
  ⟨"城市管理应当", false, .actFollow, "以人为本、依法治理、科学高效、公众参与的原则"⟩
theorem rule_0369012b6af4_4 (e : Evidence) :
    review check_0369012b6af4_4 e = .matched ↔ backed check_0369012b6af4_4 e :=
  matched_iff check_0369012b6af4_4 e
example : tests check_0369012b6af4_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第二十四条（节选）　依法应当办理施工许可的公共建筑装饰装修工程，
同一记录办理事项核对
-/
def check_b688ea95188a_24 : Rule :=
  ⟨"依法应当", false, .actProcess, "施工许可的公共建筑装饰装修工程"⟩
theorem rule_b688ea95188a_24 (e : Evidence) :
    review check_b688ea95188a_24 e = .matched ↔ backed check_b688ea95188a_24 e :=
  matched_iff check_b688ea95188a_24 e
example : tests check_b688ea95188a_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
