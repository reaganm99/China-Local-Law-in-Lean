import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第六条（节选）　县（市）人民政府应当制定乡村清洁政策措施，
同一记录办理事项核对
-/
def check_7444f6a4f3d9_6 : Rule :=
  ⟨"县（市）人民政府应当", false, .actMake, "乡村清洁政策措施"⟩
theorem rule_7444f6a4f3d9_6 (e : Evidence) :
    review check_7444f6a4f3d9_6 e = .matched ↔ backed check_7444f6a4f3d9_6 e :=
  matched_iff check_7444f6a4f3d9_6 e
example : tests check_7444f6a4f3d9_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
