import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十六条（节选）　施工图设计文件联合审查费用纳入政府财政预算，除因建设单位自身原因导致施工图设计文件需要重新审查的外，不得向建设单位收取审查费用。
单项禁止记录核对
-/
def check_75335300d542_26 : Rule :=
  ⟨"施工图设计文件联合审查费用纳入政府财政预算，除因建设单位自身原因导致施工图设计文件需要重新审查的外，", ["不得向建设单位收取审查费用"]⟩
theorem rule_75335300d542_26 (e : Evidence) :
    (review check_75335300d542_26 e = .noneOccurred ↔
      check_75335300d542_26.prohibitions ≠ [] ∧ e.scope check_75335300d542_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_75335300d542_26.prohibitions, e.occurred s = .no) ∧
    (review check_75335300d542_26 e = .prohibitedSeen ↔
      check_75335300d542_26.prohibitions ≠ [] ∧ e.scope check_75335300d542_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_75335300d542_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_75335300d542_26 e
example : tests check_75335300d542_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第二十三条（节选）　经依法批准的历史文化名城、街区、名镇、名村保护规划，不得擅自修改。
单项禁止记录核对
-/
def check_40b7dda35bc5_23 : Rule :=
  ⟨"经依法批准的历史文化名城、街区、名镇、名村保护规划，", ["不得擅自修改"]⟩
theorem rule_40b7dda35bc5_23 (e : Evidence) :
    (review check_40b7dda35bc5_23 e = .noneOccurred ↔
      check_40b7dda35bc5_23.prohibitions ≠ [] ∧ e.scope check_40b7dda35bc5_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_40b7dda35bc5_23.prohibitions, e.occurred s = .no) ∧
    (review check_40b7dda35bc5_23 e = .prohibitedSeen ↔
      check_40b7dda35bc5_23.prohibitions ≠ [] ∧ e.scope check_40b7dda35bc5_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_40b7dda35bc5_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_40b7dda35bc5_23 e
example : tests check_40b7dda35bc5_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第二十三条（节选）　用人单位、人力资源服务机构和互联网招聘平台不得发布含有性别歧视内容的招聘信息。
单项禁止记录核对
-/
def check_a5c2b52a8d2a_23 : Rule :=
  ⟨"用人单位、人力资源服务机构和互联网招聘平台", ["不得发布含有性别歧视内容的招聘信息"]⟩
theorem rule_a5c2b52a8d2a_23 (e : Evidence) :
    (review check_a5c2b52a8d2a_23 e = .noneOccurred ↔
      check_a5c2b52a8d2a_23.prohibitions ≠ [] ∧ e.scope check_a5c2b52a8d2a_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a5c2b52a8d2a_23.prohibitions, e.occurred s = .no) ∧
    (review check_a5c2b52a8d2a_23 e = .prohibitedSeen ↔
      check_a5c2b52a8d2a_23.prohibitions ≠ [] ∧ e.scope check_a5c2b52a8d2a_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a5c2b52a8d2a_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_a5c2b52a8d2a_23 e
example : tests check_a5c2b52a8d2a_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第八条（节选）　地方各级归国华侨联合会的财产，受法律保护，任何单位或者个人不得侵犯。
单项禁止记录核对
-/
def check_964c4b0f9b44_8 : Rule :=
  ⟨"地方各级归国华侨联合会的财产，受法律保护，任何单位或者个人", ["不得侵犯"]⟩
theorem rule_964c4b0f9b44_8 (e : Evidence) :
    (review check_964c4b0f9b44_8 e = .noneOccurred ↔
      check_964c4b0f9b44_8.prohibitions ≠ [] ∧ e.scope check_964c4b0f9b44_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_964c4b0f9b44_8.prohibitions, e.occurred s = .no) ∧
    (review check_964c4b0f9b44_8 e = .prohibitedSeen ↔
      check_964c4b0f9b44_8.prohibitions ≠ [] ∧ e.scope check_964c4b0f9b44_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_964c4b0f9b44_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_964c4b0f9b44_8 e
example : tests check_964c4b0f9b44_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第十七条（节选）　广播电视播出机构、报纸期刊出版单位、互联网新闻信息服务提供者等大众传播媒介不得以新闻报道形式变相发布广告。
单项禁止记录核对
-/
def check_f88a3c505d39_17 : Rule :=
  ⟨"广播电视播出机构、报纸期刊出版单位、互联网新闻信息服务提供者等大众传播媒介", ["不得以新闻报道形式变相发布广告"]⟩
theorem rule_f88a3c505d39_17 (e : Evidence) :
    (review check_f88a3c505d39_17 e = .noneOccurred ↔
      check_f88a3c505d39_17.prohibitions ≠ [] ∧ e.scope check_f88a3c505d39_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f88a3c505d39_17.prohibitions, e.occurred s = .no) ∧
    (review check_f88a3c505d39_17 e = .prohibitedSeen ↔
      check_f88a3c505d39_17.prohibitions ≠ [] ∧ e.scope check_f88a3c505d39_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f88a3c505d39_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_f88a3c505d39_17 e
example : tests check_f88a3c505d39_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第三十五条（节选）　学校、幼儿园周边的一定范围内不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所，不得设置烟、酒、彩票销售网点。
并列禁止记录核对
-/
def check_ccccba7c81f0_35 : Rule :=
  ⟨"学校、幼儿园周边的一定范围内", ["不得设置营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所", "不得设置烟、酒、彩票销售网点"]⟩
theorem rule_ccccba7c81f0_35 (e : Evidence) :
    (review check_ccccba7c81f0_35 e = .noneOccurred ↔
      check_ccccba7c81f0_35.prohibitions ≠ [] ∧ e.scope check_ccccba7c81f0_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ccccba7c81f0_35.prohibitions, e.occurred s = .no) ∧
    (review check_ccccba7c81f0_35 e = .prohibitedSeen ↔
      check_ccccba7c81f0_35.prohibitions ≠ [] ∧ e.scope check_ccccba7c81f0_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ccccba7c81f0_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_ccccba7c81f0_35 e
example : tests check_ccccba7c81f0_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第三十三条（节选）　民间融资不得通过报刊、电台、电视台、网络等公众传播媒体或者讲座、报告会、传单、手机短信等方式，向不特定对象宣传推介。
单项禁止记录核对
-/
def check_4dca232a2ed6_33 : Rule :=
  ⟨"民间融资", ["不得通过报刊、电台、电视台、网络等公众传播媒体或者讲座、报告会、传单、手机短信等方式，向不特定对象宣传推介"]⟩
theorem rule_4dca232a2ed6_33 (e : Evidence) :
    (review check_4dca232a2ed6_33 e = .noneOccurred ↔
      check_4dca232a2ed6_33.prohibitions ≠ [] ∧ e.scope check_4dca232a2ed6_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4dca232a2ed6_33.prohibitions, e.occurred s = .no) ∧
    (review check_4dca232a2ed6_33 e = .prohibitedSeen ↔
      check_4dca232a2ed6_33.prohibitions ≠ [] ∧ e.scope check_4dca232a2ed6_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4dca232a2ed6_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_4dca232a2ed6_33 e
example : tests check_4dca232a2ed6_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
