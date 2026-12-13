import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_433b3eab09f7_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "国家有关法律、法规", "结合本市实际"⟩
theorem rule_433b3eab09f7_1 (e : Point → Fact) :
    review check_433b3eab09f7_1 e = .consistent ↔
    e (.aim check_433b3eab09f7_1.purpose) = .yes ∧ e (.localFacts check_433b3eab09f7_1.locality) = .yes ∧
    (∀ s ∈ check_433b3eab09f7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_433b3eab09f7_1.general, e (.general s) = .yes) :=
  consistent_iff check_433b3eab09f7_1 e
example : tests check_433b3eab09f7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第一条（节选）　为了规范地方立法活动，保障地方立法权行使，提高地方立法质量，发挥地方立法作用，推进法治汉中建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《陕西省地方立法条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_38e1a8e9af7a_1 : Rule :=
  ⟨"规范地方立法活动，保障地方立法权行使，提高地方立法质量，发挥地方立法作用，推进法治汉中建设", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国立法法", "陕西省地方立法条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_38e1a8e9af7a_1 (e : Point → Fact) :
    review check_38e1a8e9af7a_1 e = .consistent ↔
    e (.aim check_38e1a8e9af7a_1.purpose) = .yes ∧ e (.localFacts check_38e1a8e9af7a_1.locality) = .yes ∧
    (∀ s ∈ check_38e1a8e9af7a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_38e1a8e9af7a_1.general, e (.general s) = .yes) :=
  consistent_iff check_38e1a8e9af7a_1 e
example : tests check_38e1a8e9af7a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第一条（节选）　为了弘扬社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明水平，建设文明汉中，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a28afd057b94_1 : Rule :=
  ⟨"弘扬社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明水平，建设文明汉中", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a28afd057b94_1 (e : Point → Fact) :
    review check_a28afd057b94_1 e = .consistent ↔
    e (.aim check_a28afd057b94_1.purpose) = .yes ∧ e (.localFacts check_a28afd057b94_1.locality) = .yes ∧
    (∀ s ∈ check_a28afd057b94_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a28afd057b94_1.general, e (.general s) = .yes) :=
  consistent_iff check_a28afd057b94_1 e
example : tests check_a28afd057b94_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第一条（节选）　为了加强机动车停车场管理，促进城市交通井然有序，满足公众停车需求，助推文明城市建设，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《陕西省城市公共空间管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_81c89f070323_1 : Rule :=
  ⟨"加强机动车停车场管理，促进城市交通井然有序，满足公众停车需求，助推文明城市建设", ["中华人民共和国城乡规划法", "中华人民共和国道路交通安全法", "陕西省城市公共空间管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_81c89f070323_1 (e : Point → Fact) :
    review check_81c89f070323_1 e = .consistent ↔
    e (.aim check_81c89f070323_1.purpose) = .yes ∧ e (.localFacts check_81c89f070323_1.locality) = .yes ∧
    (∀ s ∈ check_81c89f070323_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_81c89f070323_1.general, e (.general s) = .yes) :=
  consistent_iff check_81c89f070323_1 e
example : tests check_81c89f070323_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第一条（节选）　为了保护传承发展陕南民歌，弘扬中华优秀传统文化，践行社会主义核心价值观，根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》、《陕西省非物质文化遗产条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9d6f774e93e3_1 : Rule :=
  ⟨"保护传承发展陕南民歌，弘扬中华优秀传统文化，践行社会主义核心价值观", ["中华人民共和国非物质文化遗产法", "中华人民共和国公共文化服务保障法", "陕西省非物质文化遗产条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_9d6f774e93e3_1 (e : Point → Fact) :
    review check_9d6f774e93e3_1 e = .consistent ↔
    e (.aim check_9d6f774e93e3_1.purpose) = .yes ∧ e (.localFacts check_9d6f774e93e3_1.locality) = .yes ∧
    (∀ s ∈ check_9d6f774e93e3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9d6f774e93e3_1.general, e (.general s) = .yes) :=
  consistent_iff check_9d6f774e93e3_1 e
example : tests check_9d6f774e93e3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第一条（节选）　为了保护传承汉中藤编，发展壮大特色产业，带动群众增收致富，根据《中华人民共和国非物质文化遗产法》、《陕西省非物质文化遗产条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b990a0f55b61_1 : Rule :=
  ⟨"保护传承汉中藤编，发展壮大特色产业，带动群众增收致富", ["中华人民共和国非物质文化遗产法", "陕西省非物质文化遗产条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_b990a0f55b61_1 (e : Point → Fact) :
    review check_b990a0f55b61_1 e = .consistent ↔
    e (.aim check_b990a0f55b61_1.purpose) = .yes ∧ e (.localFacts check_b990a0f55b61_1.locality) = .yes ∧
    (∀ s ∈ check_b990a0f55b61_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b990a0f55b61_1.general, e (.general s) = .yes) :=
  consistent_iff check_b990a0f55b61_1 e
example : tests check_b990a0f55b61_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
