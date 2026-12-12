import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第四条（节选）　市人民代表大会及其常务委员会的立法应当遵循《中华人民共和国立法法》确立的基本原则，
同一记录办理事项核对
-/
def check_6ff3f224b483_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会的立法应当", false, .actFollow, "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_6ff3f224b483_4 (e : Evidence) :
    review check_6ff3f224b483_4 e = .matched ↔ backed check_6ff3f224b483_4 e :=
  matched_iff check_6ff3f224b483_4 e
example : tests check_6ff3f224b483_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第二十条（节选）　携带饲养犬出户应当采取牵引等约束措施，
同一记录办理事项核对
-/
def check_d7c4982696b7_20 : Rule :=
  ⟨"携带饲养犬出户应当", false, .actTake, "牵引等约束措施"⟩
theorem rule_d7c4982696b7_20 (e : Evidence) :
    review check_d7c4982696b7_20 e = .matched ↔ backed check_d7c4982696b7_20 e :=
  matched_iff check_d7c4982696b7_20 e
example : tests check_d7c4982696b7_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
