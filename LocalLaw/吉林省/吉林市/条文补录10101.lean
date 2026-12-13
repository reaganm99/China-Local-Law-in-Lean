import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第五条（节选）　经市人民代表大会批准的国民经济和社会发展计划，非经法定程序，不得改变。
单项禁止记录核对
-/
def check_23b58d4111ba_5 : Rule :=
  ⟨"经市人民代表大会批准的国民经济和社会发展计划，非经法定程序，", ["不得改变"]⟩
theorem rule_23b58d4111ba_5 (e : Evidence) :
    (review check_23b58d4111ba_5 e = .noneOccurred ↔
      check_23b58d4111ba_5.prohibitions ≠ [] ∧ e.scope check_23b58d4111ba_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_23b58d4111ba_5.prohibitions, e.occurred s = .no) ∧
    (review check_23b58d4111ba_5 e = .prohibitedSeen ↔
      check_23b58d4111ba_5.prohibitions ≠ [] ∧ e.scope check_23b58d4111ba_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_23b58d4111ba_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_23b58d4111ba_5 e
example : tests check_23b58d4111ba_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第十八条（节选）　客运出租汽车不得在设有禁停标志、标线的路段停车。
单项禁止记录核对
-/
def check_0c7313950453_18 : Rule :=
  ⟨"客运出租汽车", ["不得在设有禁停标志、标线的路段停车"]⟩
theorem rule_0c7313950453_18 (e : Evidence) :
    (review check_0c7313950453_18 e = .noneOccurred ↔
      check_0c7313950453_18.prohibitions ≠ [] ∧ e.scope check_0c7313950453_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c7313950453_18.prohibitions, e.occurred s = .no) ∧
    (review check_0c7313950453_18 e = .prohibitedSeen ↔
      check_0c7313950453_18.prohibitions ≠ [] ∧ e.scope check_0c7313950453_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c7313950453_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_0c7313950453_18 e
example : tests check_0c7313950453_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第二十八条（节选）　经协商可有偿移交，不得损坏和擅自砍伐。
单项禁止记录核对
-/
def check_97a3e3e7b107_28 : Rule :=
  ⟨"经协商可有偿移交，", ["不得损坏和擅自砍伐"]⟩
theorem rule_97a3e3e7b107_28 (e : Evidence) :
    (review check_97a3e3e7b107_28 e = .noneOccurred ↔
      check_97a3e3e7b107_28.prohibitions ≠ [] ∧ e.scope check_97a3e3e7b107_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_97a3e3e7b107_28.prohibitions, e.occurred s = .no) ∧
    (review check_97a3e3e7b107_28 e = .prohibitedSeen ↔
      check_97a3e3e7b107_28.prohibitions ≠ [] ∧ e.scope check_97a3e3e7b107_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_97a3e3e7b107_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_97a3e3e7b107_28 e
example : tests check_97a3e3e7b107_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
