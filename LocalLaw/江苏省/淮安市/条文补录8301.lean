import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第一条（节选）　为了保护好、传承好、利用好大运河宝贵遗产，全面落实国家大运河文化保护传承利用规划纲要精神，充分挖掘和展示大运河淮扬文化的地域特色，促进国家大运河文化带建设，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江苏省人民代表大会常务委员会关于促进大运河文化带建设的决定》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6d9eb4f7537e_1 : Rule :=
  ⟨"保护好、传承好、利用好大运河宝贵遗产，全面落实国家大运河文化保护传承利用规划纲要精神，充分挖掘和展示大运河淮扬文化的地域特色，促进国家大运河文化带建设", ["中华人民共和国文物保护法", "中华人民共和国非物质文化遗产法", "江苏省人民代表大会常务委员会关于促进大运河文化带建设的决定"], some "等法律、法规", "结合本市实际"⟩
theorem rule_6d9eb4f7537e_1 (e : Point → Fact) :
    review check_6d9eb4f7537e_1 e = .consistent ↔
    e (.aim check_6d9eb4f7537e_1.purpose) = .yes ∧ e (.localFacts check_6d9eb4f7537e_1.locality) = .yes ∧
    (∀ s ∈ check_6d9eb4f7537e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6d9eb4f7537e_1.general, e (.general s) = .yes) :=
  consistent_iff check_6d9eb4f7537e_1 e
example : tests check_6d9eb4f7537e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬周恩来精神，树立文明观念，倡导和规范文明行为，治理不文明行为，提升社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_da58e444018b_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬周恩来精神，树立文明观念，倡导和规范文明行为，治理不文明行为，提升社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_da58e444018b_1 (e : Point → Fact) :
    review check_da58e444018b_1 e = .consistent ↔
    e (.aim check_da58e444018b_1.purpose) = .yes ∧ e (.localFacts check_da58e444018b_1.locality) = .yes ∧
    (∀ s ∈ check_da58e444018b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_da58e444018b_1.general, e (.general s) = .yes) :=
  consistent_iff check_da58e444018b_1 e
example : tests check_da58e444018b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
