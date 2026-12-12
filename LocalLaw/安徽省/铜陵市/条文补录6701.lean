import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第九条（节选）　新闻媒体应当开展扬尘污染防治公益宣传和舆论监督。
同一记录办理事项核对
-/
def check_94eb813a40e6_9 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "扬尘污染防治公益宣传和舆论监督"⟩
theorem rule_94eb813a40e6_9 (e : Evidence) :
    review check_94eb813a40e6_9 e = .matched ↔ backed check_94eb813a40e6_9 e :=
  matched_iff check_94eb813a40e6_9 e
example : tests check_94eb813a40e6_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
