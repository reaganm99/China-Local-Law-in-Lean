import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第四条（节选）　市场主体的财产权利以及其他合法权益和企业经营者的人身权利、财产权利以及其他合法权益受法律保护，任何组织或者个人不得侵犯。
单项禁止记录核对
-/
def check_3d593e3ad18e_4 : Rule :=
  ⟨"市场主体的财产权利以及其他合法权益和企业经营者的人身权利、财产权利以及其他合法权益受法律保护，任何组织或者个人", ["不得侵犯"]⟩
theorem rule_3d593e3ad18e_4 (e : Evidence) :
    (review check_3d593e3ad18e_4 e = .noneOccurred ↔
      check_3d593e3ad18e_4.prohibitions ≠ [] ∧ e.scope check_3d593e3ad18e_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3d593e3ad18e_4.prohibitions, e.occurred s = .no) ∧
    (review check_3d593e3ad18e_4 e = .prohibitedSeen ↔
      check_3d593e3ad18e_4.prohibitions ≠ [] ∧ e.scope check_3d593e3ad18e_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3d593e3ad18e_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_3d593e3ad18e_4 e
example : tests check_3d593e3ad18e_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十二条（节选）　经依法批准的城乡规划是城乡建设和规划管理的依据，未经法定程序任何单位和个人不得擅自修改。
单项禁止记录核对
-/
def check_adfa622165bf_42 : Rule :=
  ⟨"经依法批准的城乡规划是城乡建设和规划管理的依据，未经法定程序任何单位和个人", ["不得擅自修改"]⟩
theorem rule_adfa622165bf_42 (e : Evidence) :
    (review check_adfa622165bf_42 e = .noneOccurred ↔
      check_adfa622165bf_42.prohibitions ≠ [] ∧ e.scope check_adfa622165bf_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_adfa622165bf_42.prohibitions, e.occurred s = .no) ∧
    (review check_adfa622165bf_42 e = .prohibitedSeen ↔
      check_adfa622165bf_42.prohibitions ≠ [] ∧ e.scope check_adfa622165bf_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_adfa622165bf_42.prohibitions, e.occurred s = .yes) :=
  outcomes check_adfa622165bf_42 e
example : tests check_adfa622165bf_42 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
