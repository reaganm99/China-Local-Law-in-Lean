import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，推进绿美汕尾生态建设，改善农村人居环境，建设生态宜居、产业兴旺的绿美乡村，根据《中华人民共和国乡村振兴促进法》、《中华人民共和国森林法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2e46446fe4ad_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，推进绿美汕尾生态建设，改善农村人居环境，建设生态宜居、产业兴旺的绿美乡村", ["中华人民共和国乡村振兴促进法", "中华人民共和国森林法"], some "等法律法规", "结合本市实际"⟩
theorem rule_2e46446fe4ad_1 (e : Point → Fact) :
    review check_2e46446fe4ad_1 e = .consistent ↔
    e (.aim check_2e46446fe4ad_1.purpose) = .yes ∧ e (.localFacts check_2e46446fe4ad_1.locality) = .yes ∧
    (∀ s ∈ check_2e46446fe4ad_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2e46446fe4ad_1.general, e (.general s) = .yes) :=
  consistent_iff check_2e46446fe4ad_1 e
example : tests check_2e46446fe4ad_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第一条（节选）　为了加强企业信用建设，创新企业监管机制，优化营商环境，推动高质量发展，根据《广东省社会信用条例》和有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_80f3ed62bca2_1 : Rule :=
  ⟨"加强企业信用建设，创新企业监管机制，优化营商环境，推动高质量发展", ["广东省社会信用条例"], some "和有关法律法规", "结合本市实际"⟩
theorem rule_80f3ed62bca2_1 (e : Point → Fact) :
    review check_80f3ed62bca2_1 e = .consistent ↔
    e (.aim check_80f3ed62bca2_1.purpose) = .yes ∧ e (.localFacts check_80f3ed62bca2_1.locality) = .yes ∧
    (∀ s ∈ check_80f3ed62bca2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_80f3ed62bca2_1.general, e (.general s) = .yes) :=
  consistent_iff check_80f3ed62bca2_1 e
example : tests check_80f3ed62bca2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第一条（节选）　为了加强山体保护，维护自然景观，打造宜居环境，促进可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国矿产资源法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d1635d5953e7_1 : Rule :=
  ⟨"加强山体保护，维护自然景观，打造宜居环境，促进可持续发展", ["中华人民共和国生态环境法典", "中华人民共和国森林法", "中华人民共和国矿产资源法"], some "等法律法规", "结合本市实际"⟩
theorem rule_d1635d5953e7_1 (e : Point → Fact) :
    review check_d1635d5953e7_1 e = .consistent ↔
    e (.aim check_d1635d5953e7_1.purpose) = .yes ∧ e (.localFacts check_d1635d5953e7_1.locality) = .yes ∧
    (∀ s ∈ check_d1635d5953e7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d1635d5953e7_1.general, e (.general s) = .yes) :=
  consistent_iff check_d1635d5953e7_1 e
example : tests check_d1635d5953e7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第一条（节选）　为了促进文化旅游深度融合，充分发掘红色文化、民俗文化、海洋资源、绿色生态优势，推动文化旅游产业高质量发展，建设文化旅游强市，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fb670b6773b9_1 : Rule :=
  ⟨"促进文化旅游深度融合，充分发掘红色文化、民俗文化、海洋资源、绿色生态优势，推动文化旅游产业高质量发展，建设文化旅游强市", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_fb670b6773b9_1 (e : Point → Fact) :
    review check_fb670b6773b9_1 e = .consistent ↔
    e (.aim check_fb670b6773b9_1.purpose) = .yes ∧ e (.localFacts check_fb670b6773b9_1.locality) = .yes ∧
    (∀ s ∈ check_fb670b6773b9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fb670b6773b9_1.general, e (.general s) = .yes) :=
  consistent_iff check_fb670b6773b9_1 e
example : tests check_fb670b6773b9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质和城乡文明水平，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_91b5f1221b2f_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质和城乡文明水平", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_91b5f1221b2f_1 (e : Point → Fact) :
    review check_91b5f1221b2f_1 e = .consistent ↔
    e (.aim check_91b5f1221b2f_1.purpose) = .yes ∧ e (.localFacts check_91b5f1221b2f_1.locality) = .yes ∧
    (∀ s ∈ check_91b5f1221b2f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_91b5f1221b2f_1.general, e (.general s) = .yes) :=
  consistent_iff check_91b5f1221b2f_1 e
example : tests check_91b5f1221b2f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第一条（节选）　为了加强红色资源保护，弘扬海陆丰革命精神，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_af3e5da15d36_1 : Rule :=
  ⟨"加强红色资源保护，弘扬海陆丰革命精神，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法"], some "等法律法规", "结合本市实际"⟩
theorem rule_af3e5da15d36_1 (e : Point → Fact) :
    review check_af3e5da15d36_1 e = .consistent ↔
    e (.aim check_af3e5da15d36_1.purpose) = .yes ∧ e (.localFacts check_af3e5da15d36_1.locality) = .yes ∧
    (∀ s ∈ check_af3e5da15d36_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_af3e5da15d36_1.general, e (.general s) = .yes) :=
  consistent_iff check_af3e5da15d36_1 e
example : tests check_af3e5da15d36_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
