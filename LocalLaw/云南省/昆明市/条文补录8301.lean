import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第一条（节选）　为了规范昆明市人民代表大会代表议案的提出和处理工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_d6e0292b4402_1 : Rule :=
  ⟨"规范昆明市人民代表大会代表议案的提出和处理工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "等法律", "结合本市实际"⟩
theorem rule_d6e0292b4402_1 (e : Point → Fact) :
    review check_d6e0292b4402_1 e = .consistent ↔
    e (.aim check_d6e0292b4402_1.purpose) = .yes ∧ e (.localFacts check_d6e0292b4402_1.locality) = .yes ∧
    (∀ s ∈ check_d6e0292b4402_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d6e0292b4402_1.general, e (.general s) = .yes) :=
  consistent_iff check_d6e0292b4402_1 e
example : tests check_d6e0292b4402_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第一条（节选）　为了加强公园建设和管理，保护和改善生态环境，丰富人文景观，为公众创造良好的休闲娱乐场所，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e033b96895f6_1 : Rule :=
  ⟨"加强公园建设和管理，保护和改善生态环境，丰富人文景观，为公众创造良好的休闲娱乐场所", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e033b96895f6_1 (e : Point → Fact) :
    review check_e033b96895f6_1 e = .consistent ↔
    e (.aim check_e033b96895f6_1.purpose) = .yes ∧ e (.localFacts check_e033b96895f6_1.locality) = .yes ∧
    (∀ s ∈ check_e033b96895f6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e033b96895f6_1.general, e (.general s) = .yes) :=
  consistent_iff check_e033b96895f6_1 e
example : tests check_e033b96895f6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第一条（节选）　为了规范养犬行为，保障公民身体健康和人身安全，保护环境卫生，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_989a2c6474d8_1 : Rule :=
  ⟨"规范养犬行为，保障公民身体健康和人身安全，保护环境卫生", [], some "国家有关法律、法规", "结合本市实际"⟩
theorem rule_989a2c6474d8_1 (e : Point → Fact) :
    review check_989a2c6474d8_1 e = .consistent ↔
    e (.aim check_989a2c6474d8_1.purpose) = .yes ∧ e (.localFacts check_989a2c6474d8_1.locality) = .yes ∧
    (∀ s ∈ check_989a2c6474d8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_989a2c6474d8_1.general, e (.general s) = .yes) :=
  consistent_iff check_989a2c6474d8_1 e
example : tests check_989a2c6474d8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第一条（节选）　为了加强发展规划管理，完善发展规划体系，规范发展规划编制行为，保障发展规划实施，发挥发展规划在经济社会发展中的指导和调控作用，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_849a9b82c6da_1 : Rule :=
  ⟨"加强发展规划管理，完善发展规划体系，规范发展规划编制行为，保障发展规划实施，发挥发展规划在经济社会发展中的指导和调控作用", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_849a9b82c6da_1 (e : Point → Fact) :
    review check_849a9b82c6da_1 e = .consistent ↔
    e (.aim check_849a9b82c6da_1.purpose) = .yes ∧ e (.localFacts check_849a9b82c6da_1.locality) = .yes ∧
    (∀ s ∈ check_849a9b82c6da_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_849a9b82c6da_1.general, e (.general s) = .yes) :=
  consistent_iff check_849a9b82c6da_1 e
example : tests check_849a9b82c6da_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第一条（节选）　为了规范工资支付行为，维护劳动者获得劳动报酬的权利，构建和谐劳动关系，促进社会稳定和经济发展，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3aa9a383fe68_1 : Rule :=
  ⟨"规范工资支付行为，维护劳动者获得劳动报酬的权利，构建和谐劳动关系，促进社会稳定和经济发展", ["中华人民共和国劳动法", "中华人民共和国劳动合同法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_3aa9a383fe68_1 (e : Point → Fact) :
    review check_3aa9a383fe68_1 e = .consistent ↔
    e (.aim check_3aa9a383fe68_1.purpose) = .yes ∧ e (.localFacts check_3aa9a383fe68_1.locality) = .yes ∧
    (∀ s ∈ check_3aa9a383fe68_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3aa9a383fe68_1.general, e (.general s) = .yes) :=
  consistent_iff check_3aa9a383fe68_1 e
example : tests check_3aa9a383fe68_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第一条（节选）　为了主动服务和融入国家发展战略，促进区域性国际中心城市建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fde551179e24_1 : Rule :=
  ⟨"主动服务和融入国家发展战略，促进区域性国际中心城市建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_fde551179e24_1 (e : Point → Fact) :
    review check_fde551179e24_1 e = .consistent ↔
    e (.aim check_fde551179e24_1.purpose) = .yes ∧ e (.localFacts check_fde551179e24_1.locality) = .yes ∧
    (∀ s ∈ check_fde551179e24_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fde551179e24_1.general, e (.general s) = .yes) :=
  consistent_iff check_fde551179e24_1 e
example : tests check_fde551179e24_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和引导文明行为，提高公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7299504fe63b_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范和引导文明行为，提高公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7299504fe63b_1 (e : Point → Fact) :
    review check_7299504fe63b_1 e = .consistent ↔
    e (.aim check_7299504fe63b_1.purpose) = .yes ∧ e (.localFacts check_7299504fe63b_1.locality) = .yes ∧
    (∀ s ∈ check_7299504fe63b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7299504fe63b_1.general, e (.general s) = .yes) :=
  consistent_iff check_7299504fe63b_1 e
example : tests check_7299504fe63b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《昆明市文明观赏红嘴鸥规定》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069
原文节选
第一条（节选）　为了规范文明观赏红嘴鸥的行为，加强对红嘴鸥的保护，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》《云南省陆生野生动物保护条例》等法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_a078c1ea6991_1 : Rule :=
  ⟨"规范文明观赏红嘴鸥的行为，加强对红嘴鸥的保护，促进人与自然和谐共生", ["中华人民共和国野生动物保护法", "云南省陆生野生动物保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_a078c1ea6991_1 (e : Point → Fact) :
    review check_a078c1ea6991_1 e = .consistent ↔
    e (.aim check_a078c1ea6991_1.purpose) = .yes ∧ e (.localFacts check_a078c1ea6991_1.locality) = .yes ∧
    (∀ s ∈ check_a078c1ea6991_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a078c1ea6991_1.general, e (.general s) = .yes) :=
  consistent_iff check_a078c1ea6991_1 e
example : tests check_a078c1ea6991_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第一条（节选）　为了加强档案管理，有效地保护和利用档案，更好地为经济建设和社会发展服务，根据《中华人民共和国档案法》、《云南省档案条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_89fe06818301_1 : Rule :=
  ⟨"加强档案管理，有效地保护和利用档案，更好地为经济建设和社会发展服务", ["中华人民共和国档案法", "云南省档案条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_89fe06818301_1 (e : Point → Fact) :
    review check_89fe06818301_1 e = .consistent ↔
    e (.aim check_89fe06818301_1.purpose) = .yes ∧ e (.localFacts check_89fe06818301_1.locality) = .yes ∧
    (∀ s ∈ check_89fe06818301_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_89fe06818301_1.general, e (.general s) = .yes) :=
  consistent_iff check_89fe06818301_1 e
example : tests check_89fe06818301_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第一条（节选）　为了促进民办教育事业的健康发展，根据《中华人民共和国民办教育促进法》、《中华人民共和国民办教育促进法实施条例》、《云南省民办教育条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_21dfa473474e_1 : Rule :=
  ⟨"促进民办教育事业的健康发展", ["中华人民共和国民办教育促进法", "中华人民共和国民办教育促进法实施条例", "云南省民办教育条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_21dfa473474e_1 (e : Point → Fact) :
    review check_21dfa473474e_1 e = .consistent ↔
    e (.aim check_21dfa473474e_1.purpose) = .yes ∧ e (.localFacts check_21dfa473474e_1.locality) = .yes ∧
    (∀ s ∈ check_21dfa473474e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_21dfa473474e_1.general, e (.general s) = .yes) :=
  consistent_iff check_21dfa473474e_1 e
example : tests check_21dfa473474e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
