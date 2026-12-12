import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第二十条（节选）　市、县（市、区）人民政府及其部门应当落实居家养老服务机构有关税收优惠、行政事业性收费减免等政策，
同一记录办理事项核对
-/
def check_aa3aadd37932_20 : Rule :=
  ⟨"市、县（市、区）人民政府及其部门应当", false, .actImplement, "居家养老服务机构有关税收优惠、行政事业性收费减免等政策"⟩
theorem rule_aa3aadd37932_20 (e : Evidence) :
    review check_aa3aadd37932_20 e = .matched ↔ backed check_aa3aadd37932_20 e :=
  matched_iff check_aa3aadd37932_20 e
example : tests check_aa3aadd37932_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
