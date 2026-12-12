import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十六条（节选）　精神文明建设工作机构、有关部门应当建立不文明行为曝光机制和社会影响评价机制，
同一记录办理事项核对
-/
def check_5a029a726531_36 : Rule :=
  ⟨"精神文明建设工作机构、有关部门应当", false, .actBuild, "不文明行为曝光机制和社会影响评价机制"⟩
theorem rule_5a029a726531_36 (e : Evidence) :
    review check_5a029a726531_36 e = .matched ↔ backed check_5a029a726531_36 e :=
  matched_iff check_5a029a726531_36 e
example : tests check_5a029a726531_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十九条（节选）　有关部门应当建立不文明行为投诉、举报、查处以及奖励制度，
同一记录办理事项核对
-/
def check_5a029a726531_39 : Rule :=
  ⟨"有关部门应当", false, .actBuild, "不文明行为投诉、举报、查处以及奖励制度"⟩
theorem rule_5a029a726531_39 (e : Evidence) :
    review check_5a029a726531_39 e = .matched ↔ backed check_5a029a726531_39 e :=
  matched_iff check_5a029a726531_39 e
example : tests check_5a029a726531_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
