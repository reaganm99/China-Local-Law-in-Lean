import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第十八条（节选）　非经主席团或者常务主席会议决定，会议日程不得变更。
单项禁止记录核对
-/
def check_7984eee300de_18 : Rule :=
  ⟨"非经主席团或者常务主席会议决定，会议日程", ["不得变更"]⟩
theorem rule_7984eee300de_18 (e : Evidence) :
    (review check_7984eee300de_18 e = .noneOccurred ↔
      check_7984eee300de_18.prohibitions ≠ [] ∧ e.scope check_7984eee300de_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7984eee300de_18.prohibitions, e.occurred s = .no) ∧
    (review check_7984eee300de_18 e = .prohibitedSeen ↔
      check_7984eee300de_18.prohibitions ≠ [] ∧ e.scope check_7984eee300de_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7984eee300de_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_7984eee300de_18 e
example : tests check_7984eee300de_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第九条（节选）　经批准实施的户外广告设施设置专项规划、户外广告设施和招牌设置导则是户外广告设施和招牌设置管理的依据，未经法定程序不得擅自变更。
单项禁止记录核对
-/
def check_67704c2485db_9 : Rule :=
  ⟨"经批准实施的户外广告设施设置专项规划、户外广告设施和招牌设置导则是户外广告设施和招牌设置管理的依据，未经法定程序", ["不得擅自变更"]⟩
theorem rule_67704c2485db_9 (e : Evidence) :
    (review check_67704c2485db_9 e = .noneOccurred ↔
      check_67704c2485db_9.prohibitions ≠ [] ∧ e.scope check_67704c2485db_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_67704c2485db_9.prohibitions, e.occurred s = .no) ∧
    (review check_67704c2485db_9 e = .prohibitedSeen ↔
      check_67704c2485db_9.prohibitions ≠ [] ∧ e.scope check_67704c2485db_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_67704c2485db_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_67704c2485db_9 e
example : tests check_67704c2485db_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
