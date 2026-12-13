import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第一条（节选）　为了关爱保护农村留守儿童，保障农村留守儿童的合法权益，根据《中华人民共和国民法典》《中华人民共和国未成年人保护法》《中华人民共和国家庭教育促进法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7e40c4a6a930_1 : Rule :=
  ⟨"关爱保护农村留守儿童，保障农村留守儿童的合法权益", ["中华人民共和国民法典", "中华人民共和国未成年人保护法", "中华人民共和国家庭教育促进法"], some "等法律法规", "结合本市实际"⟩
theorem rule_7e40c4a6a930_1 (e : Point → Fact) :
    review check_7e40c4a6a930_1 e = .consistent ↔
    e (.aim check_7e40c4a6a930_1.purpose) = .yes ∧ e (.localFacts check_7e40c4a6a930_1.locality) = .yes ∧
    (∀ s ∈ check_7e40c4a6a930_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7e40c4a6a930_1.general, e (.general s) = .yes) :=
  consistent_iff check_7e40c4a6a930_1 e
example : tests check_7e40c4a6a930_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第一条（节选）　为促进本市壮族天琴艺术传承发展，弘扬中华民族优秀传统文化，践行社会主义核心价值观，铸牢中华民族共同体意识，推动壮族天琴艺术创造性转化、创新性发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5f4d92354701_1 : Rule :=
  ⟨"促进本市壮族天琴艺术传承发展，弘扬中华民族优秀传统文化，践行社会主义核心价值观，铸牢中华民族共同体意识，推动壮族天琴艺术创造性转化、创新性发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5f4d92354701_1 (e : Point → Fact) :
    review check_5f4d92354701_1 e = .consistent ↔
    e (.aim check_5f4d92354701_1.purpose) = .yes ∧ e (.localFacts check_5f4d92354701_1.locality) = .yes ∧
    (∀ s ∈ check_5f4d92354701_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5f4d92354701_1.general, e (.general s) = .yes) :=
  consistent_iff check_5f4d92354701_1 e
example : tests check_5f4d92354701_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
