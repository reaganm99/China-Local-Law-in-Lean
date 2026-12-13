import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第二十五条（节选）　评估结果区域内项目共享，区域评估费用不得由申请人承担。
单项禁止记录核对
-/
def check_6e673c210492_25 : Rule :=
  ⟨"评估结果区域内项目共享，区域评估费用", ["不得由申请人承担"]⟩
theorem rule_6e673c210492_25 (e : Evidence) :
    (review check_6e673c210492_25 e = .noneOccurred ↔
      check_6e673c210492_25.prohibitions ≠ [] ∧ e.scope check_6e673c210492_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6e673c210492_25.prohibitions, e.occurred s = .no) ∧
    (review check_6e673c210492_25 e = .prohibitedSeen ↔
      check_6e673c210492_25.prohibitions ≠ [] ∧ e.scope check_6e673c210492_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6e673c210492_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_6e673c210492_25 e
example : tests check_6e673c210492_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第十条（节选）　电梯生产、经营、维护保养单位不得在电梯控制系统中设置或者变相设置技术障碍，影响电梯的正常使用和维护保养。
单项禁止记录核对
-/
def check_7071c553e9c2_10 : Rule :=
  ⟨"电梯生产、经营、维护保养单位", ["不得在电梯控制系统中设置或者变相设置技术障碍，影响电梯的正常使用和维护保养"]⟩
theorem rule_7071c553e9c2_10 (e : Evidence) :
    (review check_7071c553e9c2_10 e = .noneOccurred ↔
      check_7071c553e9c2_10.prohibitions ≠ [] ∧ e.scope check_7071c553e9c2_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7071c553e9c2_10.prohibitions, e.occurred s = .no) ∧
    (review check_7071c553e9c2_10 e = .prohibitedSeen ↔
      check_7071c553e9c2_10.prohibitions ≠ [] ∧ e.scope check_7071c553e9c2_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7071c553e9c2_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_7071c553e9c2_10 e
example : tests check_7071c553e9c2_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
