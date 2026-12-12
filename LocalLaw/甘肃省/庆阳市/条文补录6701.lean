import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十一条（节选）　市人民代表大会常务委员会会议审议法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_ccda66aa0b63_31 : Rule :=
  ⟨"市人民代表大会常务委员会会议审议法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_ccda66aa0b63_31 (e : Evidence) :
    review check_ccda66aa0b63_31 e = .matched ↔ backed check_ccda66aa0b63_31 e :=
  matched_iff check_ccda66aa0b63_31 e
example : tests check_ccda66aa0b63_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十六条（节选）　市人民代表大会专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_ccda66aa0b63_36 : Rule :=
  ⟨"市人民代表大会专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_ccda66aa0b63_36 (e : Evidence) :
    review check_ccda66aa0b63_36 e = .matched ↔ backed check_ccda66aa0b63_36 e :=
  matched_iff check_ccda66aa0b63_36 e
example : tests check_ccda66aa0b63_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
