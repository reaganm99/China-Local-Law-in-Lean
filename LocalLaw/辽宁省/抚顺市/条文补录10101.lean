import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第七条（节选）　地方铁路建设需要使用国有荒山、荒地或者需要在国有荒山、荒地、滩涂上挖沙、采石、取土，依照有关法律、法规的规定办理相关申请和批准手续后，在批准的内容和范围内挖沙、采石、取土，任何单位或者个人不得阻挠或者收取非法费用。
单项禁止记录核对
-/
def check_970e82d344b8_7 : Rule :=
  ⟨"地方铁路建设需要使用国有荒山、荒地或者需要在国有荒山、荒地、滩涂上挖沙、采石、取土，依照有关法律、法规的规定办理相关申请和批准手续后，在批准的内容和范围内挖沙、采石、取土，任何单位或者个人", ["不得阻挠或者收取非法费用"]⟩
theorem rule_970e82d344b8_7 (e : Evidence) :
    (review check_970e82d344b8_7 e = .noneOccurred ↔
      check_970e82d344b8_7.prohibitions ≠ [] ∧ e.scope check_970e82d344b8_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_970e82d344b8_7.prohibitions, e.occurred s = .no) ∧
    (review check_970e82d344b8_7 e = .prohibitedSeen ↔
      check_970e82d344b8_7.prohibitions ≠ [] ∧ e.scope check_970e82d344b8_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_970e82d344b8_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_970e82d344b8_7 e
example : tests check_970e82d344b8_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第十三条（节选）　经批准的环境卫生设施工程，未经原批准机关同意，任何单位和个人不得改变位置和设计，不得以任何借口阻挠施工。
并列禁止记录核对
-/
def check_06e405dce61d_13 : Rule :=
  ⟨"经批准的环境卫生设施工程，未经原批准机关同意，任何单位和个人", ["不得改变位置和设计", "不得以任何借口阻挠施工"]⟩
theorem rule_06e405dce61d_13 (e : Evidence) :
    (review check_06e405dce61d_13 e = .noneOccurred ↔
      check_06e405dce61d_13.prohibitions ≠ [] ∧ e.scope check_06e405dce61d_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_06e405dce61d_13.prohibitions, e.occurred s = .no) ∧
    (review check_06e405dce61d_13 e = .prohibitedSeen ↔
      check_06e405dce61d_13.prohibitions ≠ [] ∧ e.scope check_06e405dce61d_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_06e405dce61d_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_06e405dce61d_13 e
example : tests check_06e405dce61d_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第十四条（节选）　客运出租汽车经营权不得租赁。
单项禁止记录核对
-/
def check_b84f5c8a54a7_14 : Rule :=
  ⟨"客运出租汽车经营权", ["不得租赁"]⟩
theorem rule_b84f5c8a54a7_14 (e : Evidence) :
    (review check_b84f5c8a54a7_14 e = .noneOccurred ↔
      check_b84f5c8a54a7_14.prohibitions ≠ [] ∧ e.scope check_b84f5c8a54a7_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b84f5c8a54a7_14.prohibitions, e.occurred s = .no) ∧
    (review check_b84f5c8a54a7_14 e = .prohibitedSeen ↔
      check_b84f5c8a54a7_14.prohibitions ≠ [] ∧ e.scope check_b84f5c8a54a7_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b84f5c8a54a7_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_b84f5c8a54a7_14 e
example : tests check_b84f5c8a54a7_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四十五条（节选）　业主大会决定解聘物业服务人的，被解聘的物业服务人不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，强行提供物业服务，不得以事实服务为由向业主收取物业费。
并列禁止记录核对
-/
def check_59f22f234ef8_45 : Rule :=
  ⟨"业主大会决定解聘物业服务人的，被解聘的物业服务人", ["不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，强行提供物业服务", "不得以事实服务为由向业主收取物业费"]⟩
theorem rule_59f22f234ef8_45 (e : Evidence) :
    (review check_59f22f234ef8_45 e = .noneOccurred ↔
      check_59f22f234ef8_45.prohibitions ≠ [] ∧ e.scope check_59f22f234ef8_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_59f22f234ef8_45.prohibitions, e.occurred s = .no) ∧
    (review check_59f22f234ef8_45 e = .prohibitedSeen ↔
      check_59f22f234ef8_45.prohibitions ≠ [] ∧ e.scope check_59f22f234ef8_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_59f22f234ef8_45.prohibitions, e.occurred s = .yes) :=
  outcomes check_59f22f234ef8_45 e
example : tests check_59f22f234ef8_45 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第九条（节选）　用人单位在订立、履行劳动合同过程中，不得向职工收取抵押金、保证金等费用，不得扣留居民身份证、毕业证等证件，不得因职工不缴纳抵押金、保证金等费用而拒绝订立或者解除劳动合同。
并列禁止记录核对
-/
def check_429bfc4bafa0_9 : Rule :=
  ⟨"用人单位在订立、履行劳动合同过程中，", ["不得向职工收取抵押金、保证金等费用", "不得扣留居民身份证、毕业证等证件", "不得因职工不缴纳抵押金、保证金等费用而拒绝订立或者解除劳动合同"]⟩
theorem rule_429bfc4bafa0_9 (e : Evidence) :
    (review check_429bfc4bafa0_9 e = .noneOccurred ↔
      check_429bfc4bafa0_9.prohibitions ≠ [] ∧ e.scope check_429bfc4bafa0_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_429bfc4bafa0_9.prohibitions, e.occurred s = .no) ∧
    (review check_429bfc4bafa0_9 e = .prohibitedSeen ↔
      check_429bfc4bafa0_9.prohibitions ≠ [] ∧ e.scope check_429bfc4bafa0_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_429bfc4bafa0_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_429bfc4bafa0_9 e
example : tests check_429bfc4bafa0_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
