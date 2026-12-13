import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第二十八条（节选）　供餐单位严禁采购、贮存、使用不符合法律、法规、规章或者食品安全标准的食品、食品添加剂、食品相关产品。
单项禁止记录核对
-/
def check_1074fba9df06_28 : Rule :=
  ⟨"供餐单位", ["严禁采购、贮存、使用不符合法律、法规、规章或者食品安全标准的食品、食品添加剂、食品相关产品"]⟩
theorem rule_1074fba9df06_28 (e : Evidence) :
    (review check_1074fba9df06_28 e = .noneOccurred ↔
      check_1074fba9df06_28.prohibitions ≠ [] ∧ e.scope check_1074fba9df06_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1074fba9df06_28.prohibitions, e.occurred s = .no) ∧
    (review check_1074fba9df06_28 e = .prohibitedSeen ↔
      check_1074fba9df06_28.prohibitions ≠ [] ∧ e.scope check_1074fba9df06_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1074fba9df06_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_1074fba9df06_28 e
example : tests check_1074fba9df06_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
