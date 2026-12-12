import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第七条（节选）　市、县（区）林业主管部门应当建立举报制度，
同一记录办理事项核对
-/
def check_2a9fef91f002_7 : Rule :=
  ⟨"市、县（区）林业主管部门应当", false, .actBuild, "举报制度"⟩
theorem rule_2a9fef91f002_7 (e : Evidence) :
    review check_2a9fef91f002_7 e = .matched ↔ backed check_2a9fef91f002_7 e :=
  matched_iff check_2a9fef91f002_7 e
example : tests check_2a9fef91f002_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
