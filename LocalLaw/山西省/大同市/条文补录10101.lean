import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六十七条（节选）　经依法审定的修建性详细规划、建设工程总平面设计方案的总平面图不得擅自修改。
单项禁止记录核对
-/
def check_f61218c63b89_67 : Rule :=
  ⟨"经依法审定的修建性详细规划、建设工程总平面设计方案的总平面图", ["不得擅自修改"]⟩
theorem rule_f61218c63b89_67 (e : Evidence) :
    (review check_f61218c63b89_67 e = .noneOccurred ↔
      check_f61218c63b89_67.prohibitions ≠ [] ∧ e.scope check_f61218c63b89_67.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f61218c63b89_67.prohibitions, e.occurred s = .no) ∧
    (review check_f61218c63b89_67 e = .prohibitedSeen ↔
      check_f61218c63b89_67.prohibitions ≠ [] ∧ e.scope check_f61218c63b89_67.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f61218c63b89_67.prohibitions, e.occurred s = .yes) :=
  outcomes check_f61218c63b89_67 e
example : tests check_f61218c63b89_67 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第十条（节选）　任何单位和个人不得围圈、填堵文瀛湖水域，不得向文瀛湖水体排放污水、废液，倾倒固体废物，不得在文瀛湖水域及沿岸清洗机动车辆或者其他污物。
并列禁止记录核对
-/
def check_49f911ba85e6_10 : Rule :=
  ⟨"任何单位和个人", ["不得围圈、填堵文瀛湖水域", "不得向文瀛湖水体排放污水、废液，倾倒固体废物", "不得在文瀛湖水域及沿岸清洗机动车辆或者其他污物"]⟩
theorem rule_49f911ba85e6_10 (e : Evidence) :
    (review check_49f911ba85e6_10 e = .noneOccurred ↔
      check_49f911ba85e6_10.prohibitions ≠ [] ∧ e.scope check_49f911ba85e6_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_49f911ba85e6_10.prohibitions, e.occurred s = .no) ∧
    (review check_49f911ba85e6_10 e = .prohibitedSeen ↔
      check_49f911ba85e6_10.prohibitions ≠ [] ∧ e.scope check_49f911ba85e6_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_49f911ba85e6_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_49f911ba85e6_10 e
example : tests check_49f911ba85e6_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
