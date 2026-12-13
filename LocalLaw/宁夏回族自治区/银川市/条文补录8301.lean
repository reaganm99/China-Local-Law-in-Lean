import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第一条（节选）　为了保障公民人身健康和安全、维护社会公共秩序、保护公共环境卫生、规范养犬行为，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_16373920787c_1 : Rule :=
  ⟨"保障公民人身健康和安全、维护社会公共秩序、保护公共环境卫生、规范养犬行为", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_16373920787c_1 (e : Point → Fact) :
    review check_16373920787c_1 e = .consistent ↔
    e (.aim check_16373920787c_1.purpose) = .yes ∧ e (.localFacts check_16373920787c_1.locality) = .yes ∧
    (∀ s ∈ check_16373920787c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_16373920787c_1.general, e (.general s) = .yes) :=
  consistent_iff check_16373920787c_1 e
example : tests check_16373920787c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第一条（节选）　为了促进城市绿化事业的发展，改善生态环境，美化生活环境，根据《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9a474c6cf8a8_1 : Rule :=
  ⟨"促进城市绿化事业的发展，改善生态环境，美化生活环境", ["城市绿化条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_9a474c6cf8a8_1 (e : Point → Fact) :
    review check_9a474c6cf8a8_1 e = .consistent ↔
    e (.aim check_9a474c6cf8a8_1.purpose) = .yes ∧ e (.localFacts check_9a474c6cf8a8_1.locality) = .yes ∧
    (∀ s ∈ check_9a474c6cf8a8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9a474c6cf8a8_1.general, e (.general s) = .yes) :=
  consistent_iff check_9a474c6cf8a8_1 e
example : tests check_9a474c6cf8a8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，弘扬奉献、友爱、互助、进步的志愿精神，践行社会主义核心价值观，促进志愿服务事业健康发展，根据《志愿服务条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ce6b0e3ee5d8_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益，弘扬奉献、友爱、互助、进步的志愿精神，践行社会主义核心价值观，促进志愿服务事业健康发展", ["志愿服务条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_ce6b0e3ee5d8_1 (e : Point → Fact) :
    review check_ce6b0e3ee5d8_1 e = .consistent ↔
    e (.aim check_ce6b0e3ee5d8_1.purpose) = .yes ∧ e (.localFacts check_ce6b0e3ee5d8_1.locality) = .yes ∧
    (∀ s ∈ check_ce6b0e3ee5d8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ce6b0e3ee5d8_1.general, e (.general s) = .yes) :=
  consistent_iff check_ce6b0e3ee5d8_1 e
example : tests check_ce6b0e3ee5d8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第一条（节选）　为践行社会主义核心价值观，推进物质文明、政治文明、精神文明、社会文明、生态文明协调发展，依法促进公民文明行为、倡导文明风尚，提升公民文明素养和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c8cd96b0ebe2_1 : Rule :=
  ⟨"践行社会主义核心价值观，推进物质文明、政治文明、精神文明、社会文明、生态文明协调发展，依法促进公民文明行为、倡导文明风尚，提升公民文明素养和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c8cd96b0ebe2_1 (e : Point → Fact) :
    review check_c8cd96b0ebe2_1 e = .consistent ↔
    e (.aim check_c8cd96b0ebe2_1.purpose) = .yes ∧ e (.localFacts check_c8cd96b0ebe2_1.locality) = .yes ∧
    (∀ s ∈ check_c8cd96b0ebe2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c8cd96b0ebe2_1.general, e (.general s) = .yes) :=
  consistent_iff check_c8cd96b0ebe2_1 e
example : tests check_c8cd96b0ebe2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《银川市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d
原文节选
第一条（节选）　为了鼓励和表彰对本市经济社会发展、对外交流合作等方面做出突出贡献的市外人士，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_a1a482f196f5_1 : Rule :=
  ⟨"鼓励和表彰对本市经济社会发展、对外交流合作等方面做出突出贡献的市外人士", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合本市实际"⟩
theorem rule_a1a482f196f5_1 (e : Point → Fact) :
    review check_a1a482f196f5_1 e = .consistent ↔
    e (.aim check_a1a482f196f5_1.purpose) = .yes ∧ e (.localFacts check_a1a482f196f5_1.locality) = .yes ∧
    (∀ s ∈ check_a1a482f196f5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a1a482f196f5_1.general, e (.general s) = .yes) :=
  consistent_iff check_a1a482f196f5_1 e
example : tests check_a1a482f196f5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第一条（节选）　为了加强行政执法工作，规范行政执法行为，保证法律、法规的正确实施，保护公民、法人和其他组织的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2ce60144cea6_1 : Rule :=
  ⟨"加强行政执法工作，规范行政执法行为，保证法律、法规的正确实施，保护公民、法人和其他组织的合法权益", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_2ce60144cea6_1 (e : Point → Fact) :
    review check_2ce60144cea6_1 e = .consistent ↔
    e (.aim check_2ce60144cea6_1.purpose) = .yes ∧ e (.localFacts check_2ce60144cea6_1.locality) = .yes ∧
    (∀ s ∈ check_2ce60144cea6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2ce60144cea6_1.general, e (.general s) = .yes) :=
  consistent_iff check_2ce60144cea6_1 e
example : tests check_2ce60144cea6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第一条（节选）　为了加强本市行政区域内贺兰山岩画的保护管理，根据《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_00cc04e32c86_1 : Rule :=
  ⟨"加强本市行政区域内贺兰山岩画的保护管理", ["中华人民共和国文物保护法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_00cc04e32c86_1 (e : Point → Fact) :
    review check_00cc04e32c86_1 e = .consistent ↔
    e (.aim check_00cc04e32c86_1.purpose) = .yes ∧ e (.localFacts check_00cc04e32c86_1.locality) = .yes ∧
    (∀ s ∈ check_00cc04e32c86_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_00cc04e32c86_1.general, e (.general s) = .yes) :=
  consistent_iff check_00cc04e32c86_1 e
example : tests check_00cc04e32c86_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
