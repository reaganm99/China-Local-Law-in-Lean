import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，维护社会公共秩序和市容环境卫生，保障公众健康和人身安全，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c6cc90aee13c_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护社会公共秩序和市容环境卫生，保障公众健康和人身安全", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_c6cc90aee13c_1 (e : Point → Fact) :
    review check_c6cc90aee13c_1 e = .consistent ↔
    e (.aim check_c6cc90aee13c_1.purpose) = .yes ∧ e (.localFacts check_c6cc90aee13c_1.locality) = .yes ∧
    (∀ s ∈ check_c6cc90aee13c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c6cc90aee13c_1.general, e (.general s) = .yes) :=
  consistent_iff check_c6cc90aee13c_1 e
example : tests check_c6cc90aee13c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第一条（节选）　为了贯彻实施黄河流域生态保护和高质量发展战略，加强黄河文化保护传承弘扬，推动黄河文化创造性转化和创新性发展，促进区域协同保护，以文化赋能经济社会高质量发展，根据《中华人民共和国黄河保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4f6fbe856662_1 : Rule :=
  ⟨"贯彻实施黄河流域生态保护和高质量发展战略，加强黄河文化保护传承弘扬，推动黄河文化创造性转化和创新性发展，促进区域协同保护，以文化赋能经济社会高质量发展", ["中华人民共和国黄河保护法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_4f6fbe856662_1 (e : Point → Fact) :
    review check_4f6fbe856662_1 e = .consistent ↔
    e (.aim check_4f6fbe856662_1.purpose) = .yes ∧ e (.localFacts check_4f6fbe856662_1.locality) = .yes ∧
    (∀ s ∈ check_4f6fbe856662_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4f6fbe856662_1.general, e (.general s) = .yes) :=
  consistent_iff check_4f6fbe856662_1 e
example : tests check_4f6fbe856662_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
