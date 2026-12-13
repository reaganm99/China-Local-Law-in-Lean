import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第三十一条（节选）　位于公共供水管网覆盖范围内或者地下水资源匮乏地区的单位，禁止开采地下水作为自备水源。
单项禁止记录核对
-/
def check_7196138b4e4e_31 : Rule :=
  ⟨"位于公共供水管网覆盖范围内或者地下水资源匮乏地区的单位，", ["禁止开采地下水作为自备水源"]⟩
theorem rule_7196138b4e4e_31 (e : Evidence) :
    (review check_7196138b4e4e_31 e = .noneOccurred ↔
      check_7196138b4e4e_31.prohibitions ≠ [] ∧ e.scope check_7196138b4e4e_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7196138b4e4e_31.prohibitions, e.occurred s = .no) ∧
    (review check_7196138b4e4e_31 e = .prohibitedSeen ↔
      check_7196138b4e4e_31.prohibitions ≠ [] ∧ e.scope check_7196138b4e4e_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7196138b4e4e_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_7196138b4e4e_31 e
example : tests check_7196138b4e4e_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
