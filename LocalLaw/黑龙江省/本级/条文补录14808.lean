import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十四条（节选）　广告的经营者、发布者不得在明知或者应知的情况下代理、设计、制作、发布虚假的或者引人误解的广告。
单项禁止记录核对
-/
def check_edfff2d48ad5_14 : Rule :=
  ⟨"广告的经营者、发布者", ["不得在明知或者应知的情况下代理、设计、制作、发布虚假的或者引人误解的广告"]⟩
theorem rule_edfff2d48ad5_14 (e : Evidence) :
    (review check_edfff2d48ad5_14 e = .noneOccurred ↔
      check_edfff2d48ad5_14.prohibitions ≠ [] ∧ e.scope check_edfff2d48ad5_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_edfff2d48ad5_14.prohibitions, e.occurred s = .no) ∧
    (review check_edfff2d48ad5_14 e = .prohibitedSeen ↔
      check_edfff2d48ad5_14.prohibitions ≠ [] ∧ e.scope check_edfff2d48ad5_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_edfff2d48ad5_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_edfff2d48ad5_14 e
example : tests check_edfff2d48ad5_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十二条（节选）　在文物保护单位的保护范围内不得进行改变地貌、风貌、环境等工程活动。
单项禁止记录核对
-/
def check_68dcd8146f67_12 : Rule :=
  ⟨"在文物保护单位的保护范围内", ["不得进行改变地貌、风貌、环境等工程活动"]⟩
theorem rule_68dcd8146f67_12 (e : Evidence) :
    (review check_68dcd8146f67_12 e = .noneOccurred ↔
      check_68dcd8146f67_12.prohibitions ≠ [] ∧ e.scope check_68dcd8146f67_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_68dcd8146f67_12.prohibitions, e.occurred s = .no) ∧
    (review check_68dcd8146f67_12 e = .prohibitedSeen ↔
      check_68dcd8146f67_12.prohibitions ≠ [] ∧ e.scope check_68dcd8146f67_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_68dcd8146f67_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_68dcd8146f67_12 e
example : tests check_68dcd8146f67_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十四条（节选）　馆藏文物禁止做为实景或道具使用。
单项禁止记录核对
-/
def check_68dcd8146f67_34 : Rule :=
  ⟨"馆藏文物", ["禁止做为实景或道具使用"]⟩
theorem rule_68dcd8146f67_34 (e : Evidence) :
    (review check_68dcd8146f67_34 e = .noneOccurred ↔
      check_68dcd8146f67_34.prohibitions ≠ [] ∧ e.scope check_68dcd8146f67_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_68dcd8146f67_34.prohibitions, e.occurred s = .no) ∧
    (review check_68dcd8146f67_34 e = .prohibitedSeen ↔
      check_68dcd8146f67_34.prohibitions ≠ [] ∧ e.scope check_68dcd8146f67_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_68dcd8146f67_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_68dcd8146f67_34 e
example : tests check_68dcd8146f67_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十七条（节选）　文物管理人员应秉公执法、清正廉洁，不得徇私舞弊、以权谋私。
单项禁止记录核对
-/
def check_68dcd8146f67_37 : Rule :=
  ⟨"文物管理人员应秉公执法、清正廉洁，", ["不得徇私舞弊、以权谋私"]⟩
theorem rule_68dcd8146f67_37 (e : Evidence) :
    (review check_68dcd8146f67_37 e = .noneOccurred ↔
      check_68dcd8146f67_37.prohibitions ≠ [] ∧ e.scope check_68dcd8146f67_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_68dcd8146f67_37.prohibitions, e.occurred s = .no) ∧
    (review check_68dcd8146f67_37 e = .prohibitedSeen ↔
      check_68dcd8146f67_37.prohibitions ≠ [] ∧ e.scope check_68dcd8146f67_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_68dcd8146f67_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_68dcd8146f67_37 e
example : tests check_68dcd8146f67_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第八条（节选）　价格鉴证机构是公益性事业单位，专门从事涉案物价格鉴证工作，不得从事社会中介活动。
单项禁止记录核对
-/
def check_70c73e77f330_8 : Rule :=
  ⟨"价格鉴证机构是公益性事业单位，专门从事涉案物价格鉴证工作，", ["不得从事社会中介活动"]⟩
theorem rule_70c73e77f330_8 (e : Evidence) :
    (review check_70c73e77f330_8 e = .noneOccurred ↔
      check_70c73e77f330_8.prohibitions ≠ [] ∧ e.scope check_70c73e77f330_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_70c73e77f330_8.prohibitions, e.occurred s = .no) ∧
    (review check_70c73e77f330_8 e = .prohibitedSeen ↔
      check_70c73e77f330_8.prohibitions ≠ [] ∧ e.scope check_70c73e77f330_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_70c73e77f330_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_70c73e77f330_8 e
example : tests check_70c73e77f330_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
