import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第一条（节选）　为了促进一流旅游城市建设，打造国际知名的山地瀑乡生态旅游目的地、屯堡文化旅游目的地、避暑康养度假旅游目的地，推动旅游业高质量发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_285f6b16bec4_1 : Rule :=
  ⟨"促进一流旅游城市建设，打造国际知名的山地瀑乡生态旅游目的地、屯堡文化旅游目的地、避暑康养度假旅游目的地，推动旅游业高质量发展", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_285f6b16bec4_1 (e : Point → Fact) :
    review check_285f6b16bec4_1 e = .consistent ↔
    e (.aim check_285f6b16bec4_1.purpose) = .yes ∧ e (.localFacts check_285f6b16bec4_1.locality) = .yes ∧
    (∀ s ∈ check_285f6b16bec4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_285f6b16bec4_1.general, e (.general s) = .yes) :=
  consistent_iff check_285f6b16bec4_1 e
example : tests check_285f6b16bec4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第一条（节选）　为了珍惜水资源，节约用水，提高用水效率，创建节水型城市，促进经济社会高质量可持续发展，根据《中华人民共和国水法》和有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6a007f76af87_1 : Rule :=
  ⟨"珍惜水资源，节约用水，提高用水效率，创建节水型城市，促进经济社会高质量可持续发展", ["中华人民共和国水法"], some "和有关法律、法规的规定", "结合本市实际"⟩
theorem rule_6a007f76af87_1 (e : Point → Fact) :
    review check_6a007f76af87_1 e = .consistent ↔
    e (.aim check_6a007f76af87_1.purpose) = .yes ∧ e (.localFacts check_6a007f76af87_1.locality) = .yes ∧
    (∀ s ∈ check_6a007f76af87_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6a007f76af87_1.general, e (.general s) = .yes) :=
  consistent_iff check_6a007f76af87_1 e
example : tests check_6a007f76af87_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第一条（节选）　为了促进城镇绿化事业的发展，保护和改善自然生态环境，增加绿量，建设宜居、宜游、绿色、和谐的美丽安顺，根据《城市绿化条例》和有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f5f96acfdd47_1 : Rule :=
  ⟨"促进城镇绿化事业的发展，保护和改善自然生态环境，增加绿量，建设宜居、宜游、绿色、和谐的美丽安顺", ["城市绿化条例"], some "和有关法律、法规的规定", "结合本市实际"⟩
theorem rule_f5f96acfdd47_1 (e : Point → Fact) :
    review check_f5f96acfdd47_1 e = .consistent ↔
    e (.aim check_f5f96acfdd47_1.purpose) = .yes ∧ e (.localFacts check_f5f96acfdd47_1.locality) = .yes ∧
    (∀ s ∈ check_f5f96acfdd47_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f5f96acfdd47_1.general, e (.general s) = .yes) :=
  consistent_iff check_f5f96acfdd47_1 e
example : tests check_f5f96acfdd47_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，铸牢中华民族共同体意识，传承和弘扬中华民族优秀传统文化，提升公民文明素养，促进社会文明进步，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_edc6d03ca419_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，铸牢中华民族共同体意识，传承和弘扬中华民族优秀传统文化，提升公民文明素养，促进社会文明进步", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_edc6d03ca419_1 (e : Point → Fact) :
    review check_edc6d03ca419_1 e = .consistent ↔
    e (.aim check_edc6d03ca419_1.purpose) = .yes ∧ e (.localFacts check_edc6d03ca419_1.locality) = .yes ∧
    (∀ s ∈ check_edc6d03ca419_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_edc6d03ca419_1.general, e (.general s) = .yes) :=
  consistent_iff check_edc6d03ca419_1 e
example : tests check_edc6d03ca419_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第一条（节选）　为了规范海绵城市建设与管理，修复城市水生态，涵养水资源，提升防洪排涝能力，促进人与自然和谐发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_71817b51683f_1 : Rule :=
  ⟨"规范海绵城市建设与管理，修复城市水生态，涵养水资源，提升防洪排涝能力，促进人与自然和谐发展", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_71817b51683f_1 (e : Point → Fact) :
    review check_71817b51683f_1 e = .consistent ↔
    e (.aim check_71817b51683f_1.purpose) = .yes ∧ e (.localFacts check_71817b51683f_1.locality) = .yes ∧
    (∀ s ∈ check_71817b51683f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_71817b51683f_1.general, e (.general s) = .yes) :=
  consistent_iff check_71817b51683f_1 e
example : tests check_71817b51683f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第一条（节选）　为了加强对虹山湖公园的保护和管理，创建环境优美的山水园林城市，推进生态文明建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5948e66cd92b_1 : Rule :=
  ⟨"加强对虹山湖公园的保护和管理，创建环境优美的山水园林城市，推进生态文明建设", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_5948e66cd92b_1 (e : Point → Fact) :
    review check_5948e66cd92b_1 e = .consistent ↔
    e (.aim check_5948e66cd92b_1.purpose) = .yes ∧ e (.localFacts check_5948e66cd92b_1.locality) = .yes ∧
    (∀ s ∈ check_5948e66cd92b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5948e66cd92b_1.general, e (.general s) = .yes) :=
  consistent_iff check_5948e66cd92b_1 e
example : tests check_5948e66cd92b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
