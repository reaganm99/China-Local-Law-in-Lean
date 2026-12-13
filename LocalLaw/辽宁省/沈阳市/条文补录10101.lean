import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十六条（节选）　目录清单之外的前述收费和保证金一律不得执行。
单项禁止记录核对
-/
def check_1374f146715e_16 : Rule :=
  ⟨"目录清单之外的前述收费和保证金一律", ["不得执行"]⟩
theorem rule_1374f146715e_16 (e : Evidence) :
    (review check_1374f146715e_16 e = .noneOccurred ↔
      check_1374f146715e_16.prohibitions ≠ [] ∧ e.scope check_1374f146715e_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1374f146715e_16.prohibitions, e.occurred s = .no) ∧
    (review check_1374f146715e_16 e = .prohibitedSeen ↔
      check_1374f146715e_16.prohibitions ≠ [] ∧ e.scope check_1374f146715e_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1374f146715e_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_1374f146715e_16 e
example : tests check_1374f146715e_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十六条（节选）　经依法批准的城乡规划，不因法定事由，未经法定程序不得修改。
单项禁止记录核对
-/
def check_3b41a35a9a30_26 : Rule :=
  ⟨"经依法批准的城乡规划，不因法定事由，未经法定程序", ["不得修改"]⟩
theorem rule_3b41a35a9a30_26 (e : Evidence) :
    (review check_3b41a35a9a30_26 e = .noneOccurred ↔
      check_3b41a35a9a30_26.prohibitions ≠ [] ∧ e.scope check_3b41a35a9a30_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3b41a35a9a30_26.prohibitions, e.occurred s = .no) ∧
    (review check_3b41a35a9a30_26 e = .prohibitedSeen ↔
      check_3b41a35a9a30_26.prohibitions ≠ [] ∧ e.scope check_3b41a35a9a30_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3b41a35a9a30_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_3b41a35a9a30_26 e
example : tests check_3b41a35a9a30_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十二条（节选）　幼儿园除规定的收费项目外，不得向在园儿童家长或者其他监护人收取任何费用。
单项禁止记录核对
-/
def check_7cc8d1f1f843_32 : Rule :=
  ⟨"幼儿园除规定的收费项目外，", ["不得向在园儿童家长或者其他监护人收取任何费用"]⟩
theorem rule_7cc8d1f1f843_32 (e : Evidence) :
    (review check_7cc8d1f1f843_32 e = .noneOccurred ↔
      check_7cc8d1f1f843_32.prohibitions ≠ [] ∧ e.scope check_7cc8d1f1f843_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7cc8d1f1f843_32.prohibitions, e.occurred s = .no) ∧
    (review check_7cc8d1f1f843_32 e = .prohibitedSeen ↔
      check_7cc8d1f1f843_32.prohibitions ≠ [] ∧ e.scope check_7cc8d1f1f843_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7cc8d1f1f843_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_7cc8d1f1f843_32 e
example : tests check_7cc8d1f1f843_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第七条（节选）　室内工作场所、公共交通工具内禁止吸烟。
单项禁止记录核对
-/
def check_2b3a1814a6e5_7 : Rule :=
  ⟨"室内工作场所、公共交通工具内", ["禁止吸烟"]⟩
theorem rule_2b3a1814a6e5_7 (e : Evidence) :
    (review check_2b3a1814a6e5_7 e = .noneOccurred ↔
      check_2b3a1814a6e5_7.prohibitions ≠ [] ∧ e.scope check_2b3a1814a6e5_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2b3a1814a6e5_7.prohibitions, e.occurred s = .no) ∧
    (review check_2b3a1814a6e5_7 e = .prohibitedSeen ↔
      check_2b3a1814a6e5_7.prohibitions ≠ [] ∧ e.scope check_2b3a1814a6e5_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2b3a1814a6e5_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_2b3a1814a6e5_7 e
example : tests check_2b3a1814a6e5_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
