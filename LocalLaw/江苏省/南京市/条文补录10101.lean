import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第四条（节选）　经批准的计划和预算，非经法定程序，不得改变。
单项禁止记录核对
-/
def check_553514854e2c_4 : Rule :=
  ⟨"经批准的计划和预算，非经法定程序，", ["不得改变"]⟩
theorem rule_553514854e2c_4 (e : Evidence) :
    (review check_553514854e2c_4 e = .noneOccurred ↔
      check_553514854e2c_4.prohibitions ≠ [] ∧ e.scope check_553514854e2c_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_553514854e2c_4.prohibitions, e.occurred s = .no) ∧
    (review check_553514854e2c_4 e = .prohibitedSeen ↔
      check_553514854e2c_4.prohibitions ≠ [] ∧ e.scope check_553514854e2c_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_553514854e2c_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_553514854e2c_4 e
example : tests check_553514854e2c_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第四条（节选）　华侨及其投资企业、社会组织的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_1e1b99f27bb0_4 : Rule :=
  ⟨"华侨及其投资企业、社会组织的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_1e1b99f27bb0_4 (e : Evidence) :
    (review check_1e1b99f27bb0_4 e = .noneOccurred ↔
      check_1e1b99f27bb0_4.prohibitions ≠ [] ∧ e.scope check_1e1b99f27bb0_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1e1b99f27bb0_4.prohibitions, e.occurred s = .no) ∧
    (review check_1e1b99f27bb0_4 e = .prohibitedSeen ↔
      check_1e1b99f27bb0_4.prohibitions ≠ [] ∧ e.scope check_1e1b99f27bb0_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1e1b99f27bb0_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_1e1b99f27bb0_4 e
example : tests check_1e1b99f27bb0_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十条（节选）　流动人口合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_7554387f4172_20 : Rule :=
  ⟨"流动人口合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_7554387f4172_20 (e : Evidence) :
    (review check_7554387f4172_20 e = .noneOccurred ↔
      check_7554387f4172_20.prohibitions ≠ [] ∧ e.scope check_7554387f4172_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7554387f4172_20.prohibitions, e.occurred s = .no) ∧
    (review check_7554387f4172_20 e = .prohibitedSeen ↔
      check_7554387f4172_20.prohibitions ≠ [] ∧ e.scope check_7554387f4172_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7554387f4172_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_7554387f4172_20 e
example : tests check_7554387f4172_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第十九条（节选）　电梯使用单位是电梯使用安全的责任主体，未明确使用单位的电梯不得投入使用。
单项禁止记录核对
-/
def check_f55a0c3ff2b0_19 : Rule :=
  ⟨"电梯使用单位是电梯使用安全的责任主体，未明确使用单位的电梯", ["不得投入使用"]⟩
theorem rule_f55a0c3ff2b0_19 (e : Evidence) :
    (review check_f55a0c3ff2b0_19 e = .noneOccurred ↔
      check_f55a0c3ff2b0_19.prohibitions ≠ [] ∧ e.scope check_f55a0c3ff2b0_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f55a0c3ff2b0_19.prohibitions, e.occurred s = .no) ∧
    (review check_f55a0c3ff2b0_19 e = .prohibitedSeen ↔
      check_f55a0c3ff2b0_19.prohibitions ≠ [] ∧ e.scope check_f55a0c3ff2b0_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f55a0c3ff2b0_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_f55a0c3ff2b0_19 e
example : tests check_f55a0c3ff2b0_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
原文节选
第十条（节选）　科协及所属科学技术团体的经费、资产和知识产权等合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_eadd4a8c392f_10 : Rule :=
  ⟨"科协及所属科学技术团体的经费、资产和知识产权等合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_eadd4a8c392f_10 (e : Evidence) :
    (review check_eadd4a8c392f_10 e = .noneOccurred ↔
      check_eadd4a8c392f_10.prohibitions ≠ [] ∧ e.scope check_eadd4a8c392f_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eadd4a8c392f_10.prohibitions, e.occurred s = .no) ∧
    (review check_eadd4a8c392f_10 e = .prohibitedSeen ↔
      check_eadd4a8c392f_10.prohibitions ≠ [] ∧ e.scope check_eadd4a8c392f_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eadd4a8c392f_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_eadd4a8c392f_10 e
example : tests check_eadd4a8c392f_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第十一条（节选）　旅游配套设施建成后禁止分割销售。
单项禁止记录核对
-/
def check_f727755933b9_11 : Rule :=
  ⟨"旅游配套设施建成后", ["禁止分割销售"]⟩
theorem rule_f727755933b9_11 (e : Evidence) :
    (review check_f727755933b9_11 e = .noneOccurred ↔
      check_f727755933b9_11.prohibitions ≠ [] ∧ e.scope check_f727755933b9_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f727755933b9_11.prohibitions, e.occurred s = .no) ∧
    (review check_f727755933b9_11 e = .prohibitedSeen ↔
      check_f727755933b9_11.prohibitions ≠ [] ∧ e.scope check_f727755933b9_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f727755933b9_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_f727755933b9_11 e
example : tests check_f727755933b9_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
