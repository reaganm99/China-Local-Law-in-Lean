import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第一条（节选）　为了促进企业信用建设，创新企业监管机制，营造良好营商环境，保障经济高质量发展，根据《浙江省公共信用信息管理条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e1917e0f8ae2_1 : Rule :=
  ⟨"促进企业信用建设，创新企业监管机制，营造良好营商环境，保障经济高质量发展", ["浙江省公共信用信息管理条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_e1917e0f8ae2_1 (e : Point → Fact) :
    review check_e1917e0f8ae2_1 e = .consistent ↔
    e (.aim check_e1917e0f8ae2_1.purpose) = .yes ∧ e (.localFacts check_e1917e0f8ae2_1.locality) = .yes ∧
    (∀ s ∈ check_e1917e0f8ae2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e1917e0f8ae2_1.general, e (.general s) = .yes) :=
  consistent_iff check_e1917e0f8ae2_1 e
example : tests check_e1917e0f8ae2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护社会秩序和市容环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_de02767fde9a_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护社会秩序和市容环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_de02767fde9a_1 (e : Point → Fact) :
    review check_de02767fde9a_1 e = .consistent ↔
    e (.aim check_de02767fde9a_1.purpose) = .yes ∧ e (.localFacts check_de02767fde9a_1.locality) = .yes ∧
    (∀ s ∈ check_de02767fde9a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_de02767fde9a_1.general, e (.general s) = .yes) :=
  consistent_iff check_de02767fde9a_1 e
example : tests check_de02767fde9a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第一条（节选）　为了规范城市更新活动，提高城市规划、建设、治理水平，打造宜居、韧性、创新、智慧、绿色、人文城市，推动城市高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4464008d9449_1 : Rule :=
  ⟨"规范城市更新活动，提高城市规划、建设、治理水平，打造宜居、韧性、创新、智慧、绿色、人文城市，推动城市高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4464008d9449_1 (e : Point → Fact) :
    review check_4464008d9449_1 e = .consistent ↔
    e (.aim check_4464008d9449_1.purpose) = .yes ∧ e (.localFacts check_4464008d9449_1.locality) = .yes ∧
    (∀ s ∈ check_4464008d9449_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4464008d9449_1.general, e (.general s) = .yes) :=
  consistent_iff check_4464008d9449_1 e
example : tests check_4464008d9449_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第一条（节选）　为了深化小微企业普惠金融服务改革，优化金融服务环境，支持小微企业高质量可持续发展，服务实体经济，推动乡村振兴，助力共同富裕，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bc11b548a2a2_1 : Rule :=
  ⟨"深化小微企业普惠金融服务改革，优化金融服务环境，支持小微企业高质量可持续发展，服务实体经济，推动乡村振兴，助力共同富裕", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_bc11b548a2a2_1 (e : Point → Fact) :
    review check_bc11b548a2a2_1 e = .consistent ↔
    e (.aim check_bc11b548a2a2_1.purpose) = .yes ∧ e (.localFacts check_bc11b548a2a2_1.locality) = .yes ∧
    (∀ s ∈ check_bc11b548a2a2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc11b548a2a2_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc11b548a2a2_1 e
example : tests check_bc11b548a2a2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第一条（节选）　为了引导和规范公民行为，提升公民文明素质和社会文明水平，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_25db63ff0069_1 : Rule :=
  ⟨"引导和规范公民行为，提升公民文明素质和社会文明水平，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_25db63ff0069_1 (e : Point → Fact) :
    review check_25db63ff0069_1 e = .consistent ↔
    e (.aim check_25db63ff0069_1.purpose) = .yes ∧ e (.localFacts check_25db63ff0069_1.locality) = .yes ∧
    (∀ s ∈ check_25db63ff0069_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_25db63ff0069_1.general, e (.general s) = .yes) :=
  consistent_iff check_25db63ff0069_1 e
example : tests check_25db63ff0069_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第一条（节选）　为了加强浙东唐诗之路文化资源保护和利用，传承和弘扬中华优秀传统文化，推进建设诗路文化带，助力打造新时代文化高地，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ac19a48ff19b_1 : Rule :=
  ⟨"加强浙东唐诗之路文化资源保护和利用，传承和弘扬中华优秀传统文化，推进建设诗路文化带，助力打造新时代文化高地", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ac19a48ff19b_1 (e : Point → Fact) :
    review check_ac19a48ff19b_1 e = .consistent ↔
    e (.aim check_ac19a48ff19b_1.purpose) = .yes ∧ e (.localFacts check_ac19a48ff19b_1.locality) = .yes ∧
    (∀ s ∈ check_ac19a48ff19b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ac19a48ff19b_1.general, e (.general s) = .yes) :=
  consistent_iff check_ac19a48ff19b_1 e
example : tests check_ac19a48ff19b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第一条（节选）　为了促进职业院校与企业的合作，深化产教融合、科教融汇，培养高素质技术技能人才，增强职业教育服务经济和社会发展能力，根据《中华人民共和国职业教育法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1893699d781c_1 : Rule :=
  ⟨"促进职业院校与企业的合作，深化产教融合、科教融汇，培养高素质技术技能人才，增强职业教育服务经济和社会发展能力", ["中华人民共和国职业教育法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_1893699d781c_1 (e : Point → Fact) :
    review check_1893699d781c_1 e = .consistent ↔
    e (.aim check_1893699d781c_1.purpose) = .yes ∧ e (.localFacts check_1893699d781c_1.locality) = .yes ∧
    (∀ s ∈ check_1893699d781c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1893699d781c_1.general, e (.general s) = .yes) :=
  consistent_iff check_1893699d781c_1 e
example : tests check_1893699d781c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
