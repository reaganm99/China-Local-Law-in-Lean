import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_24cb41f81f3e_5 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_24cb41f81f3e_5 (e : Evidence) :
    (review check_24cb41f81f3e_5 e = .noneOccurred ↔
      check_24cb41f81f3e_5.prohibitions ≠ [] ∧ e.scope check_24cb41f81f3e_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_24cb41f81f3e_5.prohibitions, e.occurred s = .no) ∧
    (review check_24cb41f81f3e_5 e = .prohibitedSeen ↔
      check_24cb41f81f3e_5.prohibitions ≠ [] ∧ e.scope check_24cb41f81f3e_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_24cb41f81f3e_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_24cb41f81f3e_5 e
example : tests check_24cb41f81f3e_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第二十四条（节选）　供热期内，除不可抗力外，未经供热行政主管部门批准，供热单位不得擅自停止供热。
单项禁止记录核对
-/
def check_56ef24c27cfe_24 : Rule :=
  ⟨"供热期内，除不可抗力外，未经供热行政主管部门批准，供热单位", ["不得擅自停止供热"]⟩
theorem rule_56ef24c27cfe_24 (e : Evidence) :
    (review check_56ef24c27cfe_24 e = .noneOccurred ↔
      check_56ef24c27cfe_24.prohibitions ≠ [] ∧ e.scope check_56ef24c27cfe_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_56ef24c27cfe_24.prohibitions, e.occurred s = .no) ∧
    (review check_56ef24c27cfe_24 e = .prohibitedSeen ↔
      check_56ef24c27cfe_24.prohibitions ≠ [] ∧ e.scope check_56ef24c27cfe_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_56ef24c27cfe_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_56ef24c27cfe_24 e
example : tests check_56ef24c27cfe_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第十一条（节选）　市、区人民政府有关工作部门不得以签订责任状、分解下达指标、考核验收等方式，擅自将职责范围内的行政事务委托或者交由街道办事处承担。
单项禁止记录核对
-/
def check_f0d140b1bfe4_11 : Rule :=
  ⟨"市、区人民政府有关工作部门", ["不得以签订责任状、分解下达指标、考核验收等方式，擅自将职责范围内的行政事务委托或者交由街道办事处承担"]⟩
theorem rule_f0d140b1bfe4_11 (e : Evidence) :
    (review check_f0d140b1bfe4_11 e = .noneOccurred ↔
      check_f0d140b1bfe4_11.prohibitions ≠ [] ∧ e.scope check_f0d140b1bfe4_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f0d140b1bfe4_11.prohibitions, e.occurred s = .no) ∧
    (review check_f0d140b1bfe4_11 e = .prohibitedSeen ↔
      check_f0d140b1bfe4_11.prohibitions ≠ [] ∧ e.scope check_f0d140b1bfe4_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f0d140b1bfe4_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_f0d140b1bfe4_11 e
example : tests check_f0d140b1bfe4_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
