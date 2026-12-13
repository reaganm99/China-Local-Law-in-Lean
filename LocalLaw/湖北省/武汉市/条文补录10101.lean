import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第八条（节选）　经依法批准的城乡规划，是进行城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_052e8e0f0cf3_8 : Rule :=
  ⟨"经依法批准的城乡规划，是进行城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_052e8e0f0cf3_8 (e : Evidence) :
    (review check_052e8e0f0cf3_8 e = .noneOccurred ↔
      check_052e8e0f0cf3_8.prohibitions ≠ [] ∧ e.scope check_052e8e0f0cf3_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_052e8e0f0cf3_8.prohibitions, e.occurred s = .no) ∧
    (review check_052e8e0f0cf3_8 e = .prohibitedSeen ↔
      check_052e8e0f0cf3_8.prohibitions ≠ [] ∧ e.scope check_052e8e0f0cf3_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_052e8e0f0cf3_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_052e8e0f0cf3_8 e
example : tests check_052e8e0f0cf3_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二十三条（节选）　中小企业依法取得的生产经营用地和营业用房及其设施，除法律、法规规定外，任何单位和个人不得随意征收、征用、拆除或者侵占。
单项禁止记录核对
-/
def check_c73a0e131120_23 : Rule :=
  ⟨"中小企业依法取得的生产经营用地和营业用房及其设施，除法律、法规规定外，任何单位和个人", ["不得随意征收、征用、拆除或者侵占"]⟩
theorem rule_c73a0e131120_23 (e : Evidence) :
    (review check_c73a0e131120_23 e = .noneOccurred ↔
      check_c73a0e131120_23.prohibitions ≠ [] ∧ e.scope check_c73a0e131120_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c73a0e131120_23.prohibitions, e.occurred s = .no) ∧
    (review check_c73a0e131120_23 e = .prohibitedSeen ↔
      check_c73a0e131120_23.prohibitions ≠ [] ∧ e.scope check_c73a0e131120_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c73a0e131120_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_c73a0e131120_23 e
example : tests check_c73a0e131120_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十六条（节选）　工会主席、副主席任期未满时，未经本级工会委员会和上级工会同意，不得随意调动其工作。
单项禁止记录核对
-/
def check_045fd4103b9f_16 : Rule :=
  ⟨"工会主席、副主席任期未满时，未经本级工会委员会和上级工会同意，", ["不得随意调动其工作"]⟩
theorem rule_045fd4103b9f_16 (e : Evidence) :
    (review check_045fd4103b9f_16 e = .noneOccurred ↔
      check_045fd4103b9f_16.prohibitions ≠ [] ∧ e.scope check_045fd4103b9f_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_045fd4103b9f_16.prohibitions, e.occurred s = .no) ∧
    (review check_045fd4103b9f_16 e = .prohibitedSeen ↔
      check_045fd4103b9f_16.prohibitions ≠ [] ∧ e.scope check_045fd4103b9f_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_045fd4103b9f_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_045fd4103b9f_16 e
example : tests check_045fd4103b9f_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第十三条（节选）　任何人不得在排队等候的队伍中、人群密集区域吸烟，不得乱弹烟灰、乱扔烟头。
并列禁止记录核对
-/
def check_a55396d5dbd2_13 : Rule :=
  ⟨"任何人", ["不得在排队等候的队伍中、人群密集区域吸烟", "不得乱弹烟灰、乱扔烟头"]⟩
theorem rule_a55396d5dbd2_13 (e : Evidence) :
    (review check_a55396d5dbd2_13 e = .noneOccurred ↔
      check_a55396d5dbd2_13.prohibitions ≠ [] ∧ e.scope check_a55396d5dbd2_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a55396d5dbd2_13.prohibitions, e.occurred s = .no) ∧
    (review check_a55396d5dbd2_13 e = .prohibitedSeen ↔
      check_a55396d5dbd2_13.prohibitions ≠ [] ∧ e.scope check_a55396d5dbd2_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a55396d5dbd2_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_a55396d5dbd2_13 e
example : tests check_a55396d5dbd2_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十条（节选）　属于国家所有的应归档的材料，任何单位和个人不得据为己有，不得丢失、自行销毁或拒绝归档。
并列禁止记录核对
-/
def check_2b7db9dc2ddb_10 : Rule :=
  ⟨"属于国家所有的应归档的材料，任何单位和个人", ["不得据为己有", "不得丢失、自行销毁或拒绝归档"]⟩
theorem rule_2b7db9dc2ddb_10 (e : Evidence) :
    (review check_2b7db9dc2ddb_10 e = .noneOccurred ↔
      check_2b7db9dc2ddb_10.prohibitions ≠ [] ∧ e.scope check_2b7db9dc2ddb_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2b7db9dc2ddb_10.prohibitions, e.occurred s = .no) ∧
    (review check_2b7db9dc2ddb_10 e = .prohibitedSeen ↔
      check_2b7db9dc2ddb_10.prohibitions ≠ [] ∧ e.scope check_2b7db9dc2ddb_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2b7db9dc2ddb_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_2b7db9dc2ddb_10 e
example : tests check_2b7db9dc2ddb_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三条（节选）　森林、林木、林地的所有者和使用者的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_5119c85ef7da_3 : Rule :=
  ⟨"森林、林木、林地的所有者和使用者的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_5119c85ef7da_3 (e : Evidence) :
    (review check_5119c85ef7da_3 e = .noneOccurred ↔
      check_5119c85ef7da_3.prohibitions ≠ [] ∧ e.scope check_5119c85ef7da_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5119c85ef7da_3.prohibitions, e.occurred s = .no) ∧
    (review check_5119c85ef7da_3 e = .prohibitedSeen ↔
      check_5119c85ef7da_3.prohibitions ≠ [] ∧ e.scope check_5119c85ef7da_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5119c85ef7da_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_5119c85ef7da_3 e
example : tests check_5119c85ef7da_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五十一条（节选）　业主不得以原物业服务企业已退出本物业管理区域为由，拒绝支付相应的物业服务费。
单项禁止记录核对
-/
def check_e20e554c4e88_51 : Rule :=
  ⟨"业主", ["不得以原物业服务企业已退出本物业管理区域为由，拒绝支付相应的物业服务费"]⟩
theorem rule_e20e554c4e88_51 (e : Evidence) :
    (review check_e20e554c4e88_51 e = .noneOccurred ↔
      check_e20e554c4e88_51.prohibitions ≠ [] ∧ e.scope check_e20e554c4e88_51.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e20e554c4e88_51.prohibitions, e.occurred s = .no) ∧
    (review check_e20e554c4e88_51 e = .prohibitedSeen ↔
      check_e20e554c4e88_51.prohibitions ≠ [] ∧ e.scope check_e20e554c4e88_51.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e20e554c4e88_51.prohibitions, e.occurred s = .yes) :=
  outcomes check_e20e554c4e88_51 e
example : tests check_e20e554c4e88_51 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第三十八条（节选）　任何单位和个人不得非法限制精神障碍者的人身自由，不得歧视、侮辱、虐待、遗弃精神障碍者。
并列禁止记录核对
-/
def check_61745e5b11f8_38 : Rule :=
  ⟨"任何单位和个人", ["不得非法限制精神障碍者的人身自由", "不得歧视、侮辱、虐待、遗弃精神障碍者"]⟩
theorem rule_61745e5b11f8_38 (e : Evidence) :
    (review check_61745e5b11f8_38 e = .noneOccurred ↔
      check_61745e5b11f8_38.prohibitions ≠ [] ∧ e.scope check_61745e5b11f8_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_61745e5b11f8_38.prohibitions, e.occurred s = .no) ∧
    (review check_61745e5b11f8_38 e = .prohibitedSeen ↔
      check_61745e5b11f8_38.prohibitions ≠ [] ∧ e.scope check_61745e5b11f8_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_61745e5b11f8_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_61745e5b11f8_38 e
example : tests check_61745e5b11f8_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
