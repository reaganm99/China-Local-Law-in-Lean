import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第十三条（节选）　电动车、蓄电池租赁经营企业应当建立健全电动车停放、充电消防安全管理制度和措施，
同一记录办理事项核对
-/
def check_683f9d47e9aa_13 : Rule :=
  ⟨"电动车、蓄电池租赁经营企业应当", false, .actBuildAndImprove, "电动车停放、充电消防安全管理制度和措施"⟩
theorem rule_683f9d47e9aa_13 (e : Evidence) :
    review check_683f9d47e9aa_13 e = .matched ↔ backed check_683f9d47e9aa_13 e :=
  matched_iff check_683f9d47e9aa_13 e
example : tests check_683f9d47e9aa_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
