import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第十二条（节选）　用人单位在招聘、录用人员时，除国家规定的不适合妇女的工种或者岗位外，不得设置性别要求，不得以性别、婚姻、生育等为由提高妇女的招录标准。
并列禁止记录核对
-/
def check_7cb2c352e524_12 : Rule :=
  ⟨"用人单位在招聘、录用人员时，除国家规定的不适合妇女的工种或者岗位外，", ["不得设置性别要求", "不得以性别、婚姻、生育等为由提高妇女的招录标准"]⟩
theorem rule_7cb2c352e524_12 (e : Evidence) :
    (review check_7cb2c352e524_12 e = .noneOccurred ↔
      check_7cb2c352e524_12.prohibitions ≠ [] ∧ e.scope check_7cb2c352e524_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7cb2c352e524_12.prohibitions, e.occurred s = .no) ∧
    (review check_7cb2c352e524_12 e = .prohibitedSeen ↔
      check_7cb2c352e524_12.prohibitions ≠ [] ∧ e.scope check_7cb2c352e524_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7cb2c352e524_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_7cb2c352e524_12 e
example : tests check_7cb2c352e524_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第十三条（节选）　技术交易会的举办者不得作虚假宣传，非法牟利。
单项禁止记录核对
-/
def check_4bb0702fabce_13 : Rule :=
  ⟨"技术交易会的举办者", ["不得作虚假宣传，非法牟利"]⟩
theorem rule_4bb0702fabce_13 (e : Evidence) :
    (review check_4bb0702fabce_13 e = .noneOccurred ↔
      check_4bb0702fabce_13.prohibitions ≠ [] ∧ e.scope check_4bb0702fabce_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4bb0702fabce_13.prohibitions, e.occurred s = .no) ∧
    (review check_4bb0702fabce_13 e = .prohibitedSeen ↔
      check_4bb0702fabce_13.prohibitions ≠ [] ∧ e.scope check_4bb0702fabce_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4bb0702fabce_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_4bb0702fabce_13 e
example : tests check_4bb0702fabce_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
