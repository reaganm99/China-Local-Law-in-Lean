import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十九条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当采取自然保护恢复、工程治理、禁牧休牧、划区轮牧、封山（河滩）育林育草、生态补偿等措施，
同一记录办理事项核对
-/
def check_b9019dab9155_19 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当", false, .actTake, "自然保护恢复、工程治理、禁牧休牧、划区轮牧、封山（河滩）育林育草、生态补偿等措施"⟩
theorem rule_b9019dab9155_19 (e : Evidence) :
    review check_b9019dab9155_19 e = .matched ↔ backed check_b9019dab9155_19 e :=
  matched_iff check_b9019dab9155_19 e
example : tests check_b9019dab9155_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
