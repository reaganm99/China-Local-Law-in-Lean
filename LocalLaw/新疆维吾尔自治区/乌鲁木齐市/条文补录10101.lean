import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第五条（节选）　本市五年规划、计划和预算一经市人民代表大会批准，非经法定程序，不得改变。
单项禁止记录核对
-/
def check_55f0e797b17b_5 : Rule :=
  ⟨"本市五年规划、计划和预算一经市人民代表大会批准，非经法定程序，", ["不得改变"]⟩
theorem rule_55f0e797b17b_5 (e : Evidence) :
    (review check_55f0e797b17b_5 e = .noneOccurred ↔
      check_55f0e797b17b_5.prohibitions ≠ [] ∧ e.scope check_55f0e797b17b_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_55f0e797b17b_5.prohibitions, e.occurred s = .no) ∧
    (review check_55f0e797b17b_5 e = .prohibitedSeen ↔
      check_55f0e797b17b_5.prohibitions ≠ [] ∧ e.scope check_55f0e797b17b_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_55f0e797b17b_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_55f0e797b17b_5 e
example : tests check_55f0e797b17b_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第六条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_4c38efe96492_6 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_4c38efe96492_6 (e : Evidence) :
    (review check_4c38efe96492_6 e = .noneOccurred ↔
      check_4c38efe96492_6.prohibitions ≠ [] ∧ e.scope check_4c38efe96492_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4c38efe96492_6.prohibitions, e.occurred s = .no) ∧
    (review check_4c38efe96492_6 e = .prohibitedSeen ↔
      check_4c38efe96492_6.prohibitions ≠ [] ∧ e.scope check_4c38efe96492_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4c38efe96492_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_4c38efe96492_6 e
example : tests check_4c38efe96492_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十九条（节选）　因修建房屋、疏通排水设施或进行园林绿化及水、电、通讯等施工作业产生的废弃物，责任单位应在规定的期限内清除，不得积存。
单项禁止记录核对
-/
def check_c566d4a0ec6d_19 : Rule :=
  ⟨"因修建房屋、疏通排水设施或进行园林绿化及水、电、通讯等施工作业产生的废弃物，责任单位应在规定的期限内清除，", ["不得积存"]⟩
theorem rule_c566d4a0ec6d_19 (e : Evidence) :
    (review check_c566d4a0ec6d_19 e = .noneOccurred ↔
      check_c566d4a0ec6d_19.prohibitions ≠ [] ∧ e.scope check_c566d4a0ec6d_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c566d4a0ec6d_19.prohibitions, e.occurred s = .no) ∧
    (review check_c566d4a0ec6d_19 e = .prohibitedSeen ↔
      check_c566d4a0ec6d_19.prohibitions ≠ [] ∧ e.scope check_c566d4a0ec6d_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c566d4a0ec6d_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_c566d4a0ec6d_19 e
example : tests check_c566d4a0ec6d_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
