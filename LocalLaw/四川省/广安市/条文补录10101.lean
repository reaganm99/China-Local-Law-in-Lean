import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二十三条（节选）　任何单位和个人不得占用，不得砍伐树木，不得改变用途。
并列禁止记录核对
-/
def check_95a3f9332520_23 : Rule :=
  ⟨"任何单位和个人", ["不得占用", "不得砍伐树木", "不得改变用途"]⟩
theorem rule_95a3f9332520_23 (e : Evidence) :
    (review check_95a3f9332520_23 e = .noneOccurred ↔
      check_95a3f9332520_23.prohibitions ≠ [] ∧ e.scope check_95a3f9332520_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_95a3f9332520_23.prohibitions, e.occurred s = .no) ∧
    (review check_95a3f9332520_23 e = .prohibitedSeen ↔
      check_95a3f9332520_23.prohibitions ≠ [] ∧ e.scope check_95a3f9332520_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_95a3f9332520_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_95a3f9332520_23 e
example : tests check_95a3f9332520_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第十六条（节选）　临街和广场周边商场、商店、餐馆等经营场所的经营者，不得在市、县级人民政府市容环境卫生主管部门规定的时间内，超出门窗、外墙摆卖经营或者展示、堆放物品。
单项禁止记录核对
-/
def check_74345f4028a3_16 : Rule :=
  ⟨"临街和广场周边商场、商店、餐馆等经营场所的经营者，", ["不得在市、县级人民政府市容环境卫生主管部门规定的时间内，超出门窗、外墙摆卖经营或者展示、堆放物品"]⟩
theorem rule_74345f4028a3_16 (e : Evidence) :
    (review check_74345f4028a3_16 e = .noneOccurred ↔
      check_74345f4028a3_16.prohibitions ≠ [] ∧ e.scope check_74345f4028a3_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_74345f4028a3_16.prohibitions, e.occurred s = .no) ∧
    (review check_74345f4028a3_16 e = .prohibitedSeen ↔
      check_74345f4028a3_16.prohibitions ≠ [] ∧ e.scope check_74345f4028a3_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_74345f4028a3_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_74345f4028a3_16 e
example : tests check_74345f4028a3_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
