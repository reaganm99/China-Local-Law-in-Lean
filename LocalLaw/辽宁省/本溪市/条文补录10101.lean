import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第六条（节选）　在每年5月31日世界无烟日，禁止售烟，各单位要积极开展宣传活动。
单项禁止记录核对
-/
def check_00c9a1bca066_6 : Rule :=
  ⟨"在每年5月31日世界无烟日，", ["禁止售烟，各单位要积极开展宣传活动"]⟩
theorem rule_00c9a1bca066_6 (e : Evidence) :
    (review check_00c9a1bca066_6 e = .noneOccurred ↔
      check_00c9a1bca066_6.prohibitions ≠ [] ∧ e.scope check_00c9a1bca066_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_00c9a1bca066_6.prohibitions, e.occurred s = .no) ∧
    (review check_00c9a1bca066_6 e = .prohibitedSeen ↔
      check_00c9a1bca066_6.prohibitions ≠ [] ∧ e.scope check_00c9a1bca066_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_00c9a1bca066_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_00c9a1bca066_6 e
example : tests check_00c9a1bca066_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第九条（节选）　按照市政设施发展规划预留的市政设施用地，任何单位和个人不得占用。
单项禁止记录核对
-/
def check_e302e78354fc_9 : Rule :=
  ⟨"按照市政设施发展规划预留的市政设施用地，任何单位和个人", ["不得占用"]⟩
theorem rule_e302e78354fc_9 (e : Evidence) :
    (review check_e302e78354fc_9 e = .noneOccurred ↔
      check_e302e78354fc_9.prohibitions ≠ [] ∧ e.scope check_e302e78354fc_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e302e78354fc_9.prohibitions, e.occurred s = .no) ∧
    (review check_e302e78354fc_9 e = .prohibitedSeen ↔
      check_e302e78354fc_9.prohibitions ≠ [] ∧ e.scope check_e302e78354fc_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e302e78354fc_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_e302e78354fc_9 e
example : tests check_e302e78354fc_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第四条（节选）　本行政区域内死亡的人员实行火葬，禁止土葬。
单项禁止记录核对
-/
def check_8e4aec44149c_4 : Rule :=
  ⟨"本行政区域内死亡的人员实行火葬，", ["禁止土葬"]⟩
theorem rule_8e4aec44149c_4 (e : Evidence) :
    (review check_8e4aec44149c_4 e = .noneOccurred ↔
      check_8e4aec44149c_4.prohibitions ≠ [] ∧ e.scope check_8e4aec44149c_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8e4aec44149c_4.prohibitions, e.occurred s = .no) ∧
    (review check_8e4aec44149c_4 e = .prohibitedSeen ↔
      check_8e4aec44149c_4.prohibitions ≠ [] ∧ e.scope check_8e4aec44149c_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8e4aec44149c_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_8e4aec44149c_4 e
example : tests check_8e4aec44149c_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第十二条（节选）　占用业主共有的道路或者其他场地用于停放汽车的车位，属于全体业主共有，开发建设单位不得销售。
单项禁止记录核对
-/
def check_aebbb4524b01_12 : Rule :=
  ⟨"占用业主共有的道路或者其他场地用于停放汽车的车位，属于全体业主共有，开发建设单位", ["不得销售"]⟩
theorem rule_aebbb4524b01_12 (e : Evidence) :
    (review check_aebbb4524b01_12 e = .noneOccurred ↔
      check_aebbb4524b01_12.prohibitions ≠ [] ∧ e.scope check_aebbb4524b01_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aebbb4524b01_12.prohibitions, e.occurred s = .no) ∧
    (review check_aebbb4524b01_12 e = .prohibitedSeen ↔
      check_aebbb4524b01_12.prohibitions ≠ [] ∧ e.scope check_aebbb4524b01_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aebbb4524b01_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_aebbb4524b01_12 e
example : tests check_aebbb4524b01_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第十六条（节选）　在山地间的高压输电铁塔周边100米范围禁止采矿、地下挖掘或进行其他可能危及电力设施安全的作业。
单项禁止记录核对
-/
def check_fd4160b97f50_16 : Rule :=
  ⟨"在山地间的高压输电铁塔周边100米范围", ["禁止采矿、地下挖掘或进行其他可能危及电力设施安全的作业"]⟩
theorem rule_fd4160b97f50_16 (e : Evidence) :
    (review check_fd4160b97f50_16 e = .noneOccurred ↔
      check_fd4160b97f50_16.prohibitions ≠ [] ∧ e.scope check_fd4160b97f50_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fd4160b97f50_16.prohibitions, e.occurred s = .no) ∧
    (review check_fd4160b97f50_16 e = .prohibitedSeen ↔
      check_fd4160b97f50_16.prohibitions ≠ [] ∧ e.scope check_fd4160b97f50_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fd4160b97f50_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_fd4160b97f50_16 e
example : tests check_fd4160b97f50_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第十五条（节选）　非税收入财政专户中的资金，按照收入级次和规定科目，定期划解国库或财政专户，不得延解、占压、隐瞒、截留、挪用。
单项禁止记录核对
-/
def check_2626df5d829c_15 : Rule :=
  ⟨"非税收入财政专户中的资金，按照收入级次和规定科目，定期划解国库或财政专户，", ["不得延解、占压、隐瞒、截留、挪用"]⟩
theorem rule_2626df5d829c_15 (e : Evidence) :
    (review check_2626df5d829c_15 e = .noneOccurred ↔
      check_2626df5d829c_15.prohibitions ≠ [] ∧ e.scope check_2626df5d829c_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2626df5d829c_15.prohibitions, e.occurred s = .no) ∧
    (review check_2626df5d829c_15 e = .prohibitedSeen ↔
      check_2626df5d829c_15.prohibitions ≠ [] ∧ e.scope check_2626df5d829c_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2626df5d829c_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_2626df5d829c_15 e
example : tests check_2626df5d829c_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
