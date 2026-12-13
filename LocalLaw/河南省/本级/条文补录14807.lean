import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第十九条（节选）　在规定的人工影响天气作业范围内，任何组织和个人不得进行对人工影响天气作业有影响的活动，不得侵占作业场地，不得挤占、干扰人工影响天气作业通讯频道，不得损毁、擅自移动人工影响天气专用装备及相关设施。
并列禁止记录核对
-/
def check_8d38401746cb_19 : Rule :=
  ⟨"在规定的人工影响天气作业范围内，任何组织和个人", ["不得进行对人工影响天气作业有影响的活动", "不得侵占作业场地", "不得挤占、干扰人工影响天气作业通讯频道", "不得损毁、擅自移动人工影响天气专用装备及相关设施"]⟩
theorem rule_8d38401746cb_19 (e : Evidence) :
    (review check_8d38401746cb_19 e = .noneOccurred ↔
      check_8d38401746cb_19.prohibitions ≠ [] ∧ e.scope check_8d38401746cb_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8d38401746cb_19.prohibitions, e.occurred s = .no) ∧
    (review check_8d38401746cb_19 e = .prohibitedSeen ↔
      check_8d38401746cb_19.prohibitions ≠ [] ∧ e.scope check_8d38401746cb_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8d38401746cb_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_8d38401746cb_19 e
example : tests check_8d38401746cb_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
