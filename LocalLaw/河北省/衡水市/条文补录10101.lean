import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十三条（节选）　实行政府指导价的物业服务收费标准不得突破价格主管部门与住房和城乡建设主管部门制定的基准价格及其浮动幅度，具体收费标准在物业服务合同中约定。
单项禁止记录核对
-/
def check_56d1cfab6dd6_33 : Rule :=
  ⟨"实行政府指导价的物业服务收费标准", ["不得突破价格主管部门与住房和城乡建设主管部门制定的基准价格及其浮动幅度，具体收费标准在物业服务合同中约定"]⟩
theorem rule_56d1cfab6dd6_33 (e : Evidence) :
    (review check_56d1cfab6dd6_33 e = .noneOccurred ↔
      check_56d1cfab6dd6_33.prohibitions ≠ [] ∧ e.scope check_56d1cfab6dd6_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_56d1cfab6dd6_33.prohibitions, e.occurred s = .no) ∧
    (review check_56d1cfab6dd6_33 e = .prohibitedSeen ↔
      check_56d1cfab6dd6_33.prohibitions ≠ [] ∧ e.scope check_56d1cfab6dd6_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_56d1cfab6dd6_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_56d1cfab6dd6_33 e
example : tests check_56d1cfab6dd6_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十八条（节选）　物业服务人不得以业主拖欠物业费、不配合管理为由，限制业主进出小区、入户、使用电梯以及车辆进出所属车位。
单项禁止记录核对
-/
def check_56d1cfab6dd6_38 : Rule :=
  ⟨"物业服务人", ["不得以业主拖欠物业费、不配合管理为由，限制业主进出小区、入户、使用电梯以及车辆进出所属车位"]⟩
theorem rule_56d1cfab6dd6_38 (e : Evidence) :
    (review check_56d1cfab6dd6_38 e = .noneOccurred ↔
      check_56d1cfab6dd6_38.prohibitions ≠ [] ∧ e.scope check_56d1cfab6dd6_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_56d1cfab6dd6_38.prohibitions, e.occurred s = .no) ∧
    (review check_56d1cfab6dd6_38 e = .prohibitedSeen ↔
      check_56d1cfab6dd6_38.prohibitions ≠ [] ∧ e.scope check_56d1cfab6dd6_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_56d1cfab6dd6_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_56d1cfab6dd6_38 e
example : tests check_56d1cfab6dd6_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第二十一条（节选）　电梯使用单位是电梯使用安全的责任主体，未明确使用单位的电梯不得投入使用。
单项禁止记录核对
-/
def check_3c3275fb22f5_21 : Rule :=
  ⟨"电梯使用单位是电梯使用安全的责任主体，未明确使用单位的电梯", ["不得投入使用"]⟩
theorem rule_3c3275fb22f5_21 (e : Evidence) :
    (review check_3c3275fb22f5_21 e = .noneOccurred ↔
      check_3c3275fb22f5_21.prohibitions ≠ [] ∧ e.scope check_3c3275fb22f5_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3c3275fb22f5_21.prohibitions, e.occurred s = .no) ∧
    (review check_3c3275fb22f5_21 e = .prohibitedSeen ↔
      check_3c3275fb22f5_21.prohibitions ≠ [] ∧ e.scope check_3c3275fb22f5_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3c3275fb22f5_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_3c3275fb22f5_21 e
example : tests check_3c3275fb22f5_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
