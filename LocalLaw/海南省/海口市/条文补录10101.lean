import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二十四条（节选）　经营者或者驾驶员不得转让、出租、出借出租汽车经营资格证、车辆运营证或者驾驶员客运资格证，不得将出租汽车交给无出租汽车驾驶员客运资格证的人员从事客运经营活动。
并列禁止记录核对
-/
def check_eb2336caf7cb_24 : Rule :=
  ⟨"经营者或者驾驶员", ["不得转让、出租、出借出租汽车经营资格证、车辆运营证或者驾驶员客运资格证", "不得将出租汽车交给无出租汽车驾驶员客运资格证的人员从事客运经营活动"]⟩
theorem rule_eb2336caf7cb_24 (e : Evidence) :
    (review check_eb2336caf7cb_24 e = .noneOccurred ↔
      check_eb2336caf7cb_24.prohibitions ≠ [] ∧ e.scope check_eb2336caf7cb_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eb2336caf7cb_24.prohibitions, e.occurred s = .no) ∧
    (review check_eb2336caf7cb_24 e = .prohibitedSeen ↔
      check_eb2336caf7cb_24.prohibitions ≠ [] ∧ e.scope check_eb2336caf7cb_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eb2336caf7cb_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_eb2336caf7cb_24 e
example : tests check_eb2336caf7cb_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第九条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序，不得擅自修改。
单项禁止记录核对
-/
def check_bfbbf9ab7d58_9 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序，", ["不得擅自修改"]⟩
theorem rule_bfbbf9ab7d58_9 (e : Evidence) :
    (review check_bfbbf9ab7d58_9 e = .noneOccurred ↔
      check_bfbbf9ab7d58_9.prohibitions ≠ [] ∧ e.scope check_bfbbf9ab7d58_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bfbbf9ab7d58_9.prohibitions, e.occurred s = .no) ∧
    (review check_bfbbf9ab7d58_9 e = .prohibitedSeen ↔
      check_bfbbf9ab7d58_9.prohibitions ≠ [] ∧ e.scope check_bfbbf9ab7d58_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bfbbf9ab7d58_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_bfbbf9ab7d58_9 e
example : tests check_bfbbf9ab7d58_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第二十六条（节选）　经营者取得的公交客运线路经营许可证不得转让、出租，不得将公交客运线路经营权以单车承包、带车挂靠等方式发包、分包给其他单位或者个人经营。
并列禁止记录核对
-/
def check_11d0d8697cc2_26 : Rule :=
  ⟨"经营者取得的公交客运线路经营许可证", ["不得转让、出租", "不得将公交客运线路经营权以单车承包、带车挂靠等方式发包、分包给其他单位或者个人经营"]⟩
theorem rule_11d0d8697cc2_26 (e : Evidence) :
    (review check_11d0d8697cc2_26 e = .noneOccurred ↔
      check_11d0d8697cc2_26.prohibitions ≠ [] ∧ e.scope check_11d0d8697cc2_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11d0d8697cc2_26.prohibitions, e.occurred s = .no) ∧
    (review check_11d0d8697cc2_26 e = .prohibitedSeen ↔
      check_11d0d8697cc2_26.prohibitions ≠ [] ∧ e.scope check_11d0d8697cc2_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11d0d8697cc2_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_11d0d8697cc2_26 e
example : tests check_11d0d8697cc2_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
