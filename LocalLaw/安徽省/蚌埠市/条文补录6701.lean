import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第三十一条（节选）　实行市场调节价的，应当遵循合理、公开以及费用与服务质量相适应的原则，
同一记录办理事项核对
-/
def check_95f0f617c283_31 : Rule :=
  ⟨"实行市场调节价的，应当", false, .actFollow, "合理、公开以及费用与服务质量相适应的原则"⟩
theorem rule_95f0f617c283_31 (e : Evidence) :
    review check_95f0f617c283_31 e = .matched ↔ backed check_95f0f617c283_31 e :=
  matched_iff check_95f0f617c283_31 e
example : tests check_95f0f617c283_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第十八条（节选）　城市管理行政执法部门和有关行政管理部门应当建立健全城市管理执法信息的互通共享机制，
同一记录办理事项核对
-/
def check_4f39c0c07268_18 : Rule :=
  ⟨"城市管理行政执法部门和有关行政管理部门应当", false, .actBuildAndImprove, "城市管理执法信息的互通共享机制"⟩
theorem rule_4f39c0c07268_18 (e : Evidence) :
    review check_4f39c0c07268_18 e = .matched ↔ backed check_4f39c0c07268_18 e :=
  matched_iff check_4f39c0c07268_18 e
example : tests check_4f39c0c07268_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
