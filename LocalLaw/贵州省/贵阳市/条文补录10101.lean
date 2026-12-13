import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第十三条（节选）　志愿服务组织、提供志愿服务的其他组织未经志愿者本人同意，不得公开或者泄露其个人信息。
单项禁止记录核对
-/
def check_ef55b5288561_13 : Rule :=
  ⟨"志愿服务组织、提供志愿服务的其他组织未经志愿者本人同意，", ["不得公开或者泄露其个人信息"]⟩
theorem rule_ef55b5288561_13 (e : Evidence) :
    (review check_ef55b5288561_13 e = .noneOccurred ↔
      check_ef55b5288561_13.prohibitions ≠ [] ∧ e.scope check_ef55b5288561_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ef55b5288561_13.prohibitions, e.occurred s = .no) ∧
    (review check_ef55b5288561_13 e = .prohibitedSeen ↔
      check_ef55b5288561_13.prohibitions ≠ [] ∧ e.scope check_ef55b5288561_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ef55b5288561_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_ef55b5288561_13 e
example : tests check_ef55b5288561_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第二十一条（节选）　垂钓区外禁止垂钓。
单项禁止记录核对
-/
def check_97601d8be6a2_21 : Rule :=
  ⟨"垂钓区外", ["禁止垂钓"]⟩
theorem rule_97601d8be6a2_21 (e : Evidence) :
    (review check_97601d8be6a2_21 e = .noneOccurred ↔
      check_97601d8be6a2_21.prohibitions ≠ [] ∧ e.scope check_97601d8be6a2_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_97601d8be6a2_21.prohibitions, e.occurred s = .no) ∧
    (review check_97601d8be6a2_21 e = .prohibitedSeen ↔
      check_97601d8be6a2_21.prohibitions ≠ [] ∧ e.scope check_97601d8be6a2_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_97601d8be6a2_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_97601d8be6a2_21 e
example : tests check_97601d8be6a2_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第二十四条（节选）　实施检查不得干扰、妨碍被检查单位正常的生产经营秩序。
单项禁止记录核对
-/
def check_fbb5fd33cf3d_24 : Rule :=
  ⟨"实施检查", ["不得干扰、妨碍被检查单位正常的生产经营秩序"]⟩
theorem rule_fbb5fd33cf3d_24 (e : Evidence) :
    (review check_fbb5fd33cf3d_24 e = .noneOccurred ↔
      check_fbb5fd33cf3d_24.prohibitions ≠ [] ∧ e.scope check_fbb5fd33cf3d_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fbb5fd33cf3d_24.prohibitions, e.occurred s = .no) ∧
    (review check_fbb5fd33cf3d_24 e = .prohibitedSeen ↔
      check_fbb5fd33cf3d_24.prohibitions ≠ [] ∧ e.scope check_fbb5fd33cf3d_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fbb5fd33cf3d_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_fbb5fd33cf3d_24 e
example : tests check_fbb5fd33cf3d_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
