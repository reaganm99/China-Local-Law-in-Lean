import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第一条（节选）　为了进一步推动政府及其有关部门增强服务意识，切实转变工作作风，提高服务质量，推进政务服务标准化、规范化、便利化，优化营商环境，激发市场活力和社会创造力，促进桂林世界级旅游城市建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_52a04dfa5f88_1 : Rule :=
  ⟨"进一步推动政府及其有关部门增强服务意识，切实转变工作作风，提高服务质量，推进政务服务标准化、规范化、便利化，优化营商环境，激发市场活力和社会创造力，促进桂林世界级旅游城市建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_52a04dfa5f88_1 (e : Point → Fact) :
    review check_52a04dfa5f88_1 e = .consistent ↔
    e (.aim check_52a04dfa5f88_1.purpose) = .yes ∧ e (.localFacts check_52a04dfa5f88_1.locality) = .yes ∧
    (∀ s ∈ check_52a04dfa5f88_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_52a04dfa5f88_1.general, e (.general s) = .yes) :=
  consistent_iff check_52a04dfa5f88_1 e
example : tests check_52a04dfa5f88_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第一条（节选）　为了规范和加强本市旅游市场秩序监督管理，保障旅游者和旅游经营者的合法权益，提高旅游服务水平，促进旅游业高质量发展，打造世界级旅游城市，根据《中华人民共和国旅游法》、《广西壮族自治区旅游条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_21f5f5333ce7_1 : Rule :=
  ⟨"规范和加强本市旅游市场秩序监督管理，保障旅游者和旅游经营者的合法权益，提高旅游服务水平，促进旅游业高质量发展，打造世界级旅游城市", ["中华人民共和国旅游法", "广西壮族自治区旅游条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_21f5f5333ce7_1 (e : Point → Fact) :
    review check_21f5f5333ce7_1 e = .consistent ↔
    e (.aim check_21f5f5333ce7_1.purpose) = .yes ∧ e (.localFacts check_21f5f5333ce7_1.locality) = .yes ∧
    (∀ s ∈ check_21f5f5333ce7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_21f5f5333ce7_1.general, e (.general s) = .yes) :=
  consistent_iff check_21f5f5333ce7_1 e
example : tests check_21f5f5333ce7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第一条（节选）　为了规范桂林米粉生产经营活动，传承弘扬桂林米粉文化，打造桂林米粉经典美食品牌，构建具有持续竞争优势的桂林米粉产业体系，促进桂林米粉产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5b2b4ccb410b_1 : Rule :=
  ⟨"规范桂林米粉生产经营活动，传承弘扬桂林米粉文化，打造桂林米粉经典美食品牌，构建具有持续竞争优势的桂林米粉产业体系，促进桂林米粉产业高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5b2b4ccb410b_1 (e : Point → Fact) :
    review check_5b2b4ccb410b_1 e = .consistent ↔
    e (.aim check_5b2b4ccb410b_1.purpose) = .yes ∧ e (.localFacts check_5b2b4ccb410b_1.locality) = .yes ∧
    (∀ s ∈ check_5b2b4ccb410b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5b2b4ccb410b_1.general, e (.general s) = .yes) :=
  consistent_iff check_5b2b4ccb410b_1 e
example : tests check_5b2b4ccb410b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第一条（节选）　为了加强红军长征湘江战役红色资源的保护管理，弘扬长征精神，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观，汇聚起建设桂林世界级旅游城市的强大精神力量，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_dc4a1faa0598_1 : Rule :=
  ⟨"加强红军长征湘江战役红色资源的保护管理，弘扬长征精神，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观，汇聚起建设桂林世界级旅游城市的强大精神力量", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_dc4a1faa0598_1 (e : Point → Fact) :
    review check_dc4a1faa0598_1 e = .consistent ↔
    e (.aim check_dc4a1faa0598_1.purpose) = .yes ∧ e (.localFacts check_dc4a1faa0598_1.locality) = .yes ∧
    (∀ s ∈ check_dc4a1faa0598_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dc4a1faa0598_1.general, e (.general s) = .yes) :=
  consistent_iff check_dc4a1faa0598_1 e
example : tests check_dc4a1faa0598_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文节选
第一条（节选）　为了加强城乡规划管理，及时查处违法建设，营造良好人居环境，根据《中华人民共和国城乡规划法》《广西壮族自治区实施〈中华人民共和国城乡规划法〉办法》《广西壮族自治区乡村规划建设管理条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7dd1fb7a5705_1 : Rule :=
  ⟨"加强城乡规划管理，及时查处违法建设，营造良好人居环境", ["中华人民共和国城乡规划法", "广西壮族自治区实施〈中华人民共和国城乡规划法〉办法", "广西壮族自治区乡村规划建设管理条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_7dd1fb7a5705_1 (e : Point → Fact) :
    review check_7dd1fb7a5705_1 e = .consistent ↔
    e (.aim check_7dd1fb7a5705_1.purpose) = .yes ∧ e (.localFacts check_7dd1fb7a5705_1.locality) = .yes ∧
    (∀ s ∈ check_7dd1fb7a5705_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7dd1fb7a5705_1.general, e (.general s) = .yes) :=
  consistent_iff check_7dd1fb7a5705_1 e
example : tests check_7dd1fb7a5705_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
