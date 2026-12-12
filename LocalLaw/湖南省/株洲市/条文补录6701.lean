import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第六条（节选）　公民应当遵守宪法和法律法规，
同一记录办理事项核对
-/
def check_f4e8343e0238_6 : Rule :=
  ⟨"公民应当", false, .actObserve, "宪法和法律法规"⟩
theorem rule_f4e8343e0238_6 (e : Evidence) :
    review check_f4e8343e0238_6 e = .matched ↔ backed check_f4e8343e0238_6 e :=
  matched_iff check_f4e8343e0238_6 e
example : tests check_f4e8343e0238_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第六条（节选）　畜禽养殖场、养殖小区和养殖户应当履行畜禽养殖污染防治义务，
同一记录办理事项核对
-/
def check_824367abfa9d_6 : Rule :=
  ⟨"畜禽养殖场、养殖小区和养殖户应当", false, .actFulfill, "畜禽养殖污染防治义务"⟩
theorem rule_824367abfa9d_6 (e : Evidence) :
    review check_824367abfa9d_6 e = .matched ↔ backed check_824367abfa9d_6 e :=
  matched_iff check_824367abfa9d_6 e
example : tests check_824367abfa9d_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
