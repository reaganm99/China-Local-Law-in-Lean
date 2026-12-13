import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十五条（节选）　对认定通过的林木品种，应当颁发认定证书，
同一记录办理事项核对
-/
def check_4d2536d2ddb1_15 : Rule :=
  ⟨"对认定通过的林木品种，应当", false, .actGrant, "认定证书"⟩
theorem rule_4d2536d2ddb1_15 (e : Evidence) :
    review check_4d2536d2ddb1_15 e = .matched ↔ backed check_4d2536d2ddb1_15 e :=
  matched_iff check_4d2536d2ddb1_15 e
example : tests check_4d2536d2ddb1_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
