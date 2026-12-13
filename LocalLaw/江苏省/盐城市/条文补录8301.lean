import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4fa7f10b09c5_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4fa7f10b09c5_1 (e : Point → Fact) :
    review check_4fa7f10b09c5_1 e = .consistent ↔
    e (.aim check_4fa7f10b09c5_1.purpose) = .yes ∧ e (.localFacts check_4fa7f10b09c5_1.locality) = .yes ∧
    (∀ s ∈ check_4fa7f10b09c5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4fa7f10b09c5_1.general, e (.general s) = .yes) :=
  consistent_iff check_4fa7f10b09c5_1 e
example : tests check_4fa7f10b09c5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第一条（节选）　为了积极应对人口老龄化，规范养老服务行为，保障老年人合法权益，促进养老服务事业高质量发展，根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b2f8fe3a0bd9_1 : Rule :=
  ⟨"积极应对人口老龄化，规范养老服务行为，保障老年人合法权益，促进养老服务事业高质量发展", ["中华人民共和国老年人权益保障法", "江苏省养老服务条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_b2f8fe3a0bd9_1 (e : Point → Fact) :
    review check_b2f8fe3a0bd9_1 e = .consistent ↔
    e (.aim check_b2f8fe3a0bd9_1.purpose) = .yes ∧ e (.localFacts check_b2f8fe3a0bd9_1.locality) = .yes ∧
    (∀ s ∈ check_b2f8fe3a0bd9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b2f8fe3a0bd9_1.general, e (.general s) = .yes) :=
  consistent_iff check_b2f8fe3a0bd9_1 e
example : tests check_b2f8fe3a0bd9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第一条（节选）　为了防止食品浪费，统筹保障粮食和食品安全，弘扬艰苦奋斗、勤俭节约的优良作风和传统美德，践行社会主义核心价值观，促进经济社会高质量发展，根据《中华人民共和国反食品浪费法》等法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_fed31ad9f2e7_1 : Rule :=
  ⟨"防止食品浪费，统筹保障粮食和食品安全，弘扬艰苦奋斗、勤俭节约的优良作风和传统美德，践行社会主义核心价值观，促进经济社会高质量发展", ["中华人民共和国反食品浪费法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_fed31ad9f2e7_1 (e : Point → Fact) :
    review check_fed31ad9f2e7_1 e = .consistent ↔
    e (.aim check_fed31ad9f2e7_1.purpose) = .yes ∧ e (.localFacts check_fed31ad9f2e7_1.locality) = .yes ∧
    (∀ s ∈ check_fed31ad9f2e7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fed31ad9f2e7_1.general, e (.general s) = .yes) :=
  consistent_iff check_fed31ad9f2e7_1 e
example : tests check_fed31ad9f2e7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范、引导和促进文明行为，提高公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cee220edd7db_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范、引导和促进文明行为，提高公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_cee220edd7db_1 (e : Point → Fact) :
    review check_cee220edd7db_1 e = .consistent ↔
    e (.aim check_cee220edd7db_1.purpose) = .yes ∧ e (.localFacts check_cee220edd7db_1.locality) = .yes ∧
    (∀ s ∈ check_cee220edd7db_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cee220edd7db_1.general, e (.general s) = .yes) :=
  consistent_iff check_cee220edd7db_1 e
example : tests check_cee220edd7db_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第一条（节选）　为了深入实施海洋强国战略，促进海洋经济高质量发展，因地制宜发展新质生产力，加快建设彰显国际湿地特色的海洋强市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a50627bafb6b_1 : Rule :=
  ⟨"深入实施海洋强国战略，促进海洋经济高质量发展，因地制宜发展新质生产力，加快建设彰显国际湿地特色的海洋强市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a50627bafb6b_1 (e : Point → Fact) :
    review check_a50627bafb6b_1 e = .consistent ↔
    e (.aim check_a50627bafb6b_1.purpose) = .yes ∧ e (.localFacts check_a50627bafb6b_1.locality) = .yes ∧
    (∀ s ∈ check_a50627bafb6b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a50627bafb6b_1.general, e (.general s) = .yes) :=
  consistent_iff check_a50627bafb6b_1 e
example : tests check_a50627bafb6b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第一条（节选）　为了加强对非物质文化遗产淮剧的保护，传承发展优秀传统文化，打造盐城文化标识，根据《中华人民共和国非物质文化遗产法》《江苏省非物质文化遗产保护条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d3e36e1a80fc_1 : Rule :=
  ⟨"加强对非物质文化遗产淮剧的保护，传承发展优秀传统文化，打造盐城文化标识", ["中华人民共和国非物质文化遗产法", "江苏省非物质文化遗产保护条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_d3e36e1a80fc_1 (e : Point → Fact) :
    review check_d3e36e1a80fc_1 e = .consistent ↔
    e (.aim check_d3e36e1a80fc_1.purpose) = .yes ∧ e (.localFacts check_d3e36e1a80fc_1.locality) = .yes ∧
    (∀ s ∈ check_d3e36e1a80fc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d3e36e1a80fc_1.general, e (.general s) = .yes) :=
  consistent_iff check_d3e36e1a80fc_1 e
example : tests check_d3e36e1a80fc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
