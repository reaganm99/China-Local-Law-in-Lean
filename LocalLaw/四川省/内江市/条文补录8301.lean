import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第一条（节选）　为了促进城市园林绿化事业的发展，改善生态环境，美化生活环境，增进人民身心健康，根据《中华人民共和国城乡规划法》《城市绿化条例》《四川省城市园林绿化条例》等法律、法规，结合内江市实际，制定本条例。
制定目的与混合依据核对
-/
def check_01d02694f337_1 : Rule :=
  ⟨"促进城市园林绿化事业的发展，改善生态环境，美化生活环境，增进人民身心健康", ["中华人民共和国城乡规划法", "城市绿化条例", "四川省城市园林绿化条例"], some "等法律、法规", "结合内江市实际"⟩
theorem rule_01d02694f337_1 (e : Point → Fact) :
    review check_01d02694f337_1 e = .consistent ↔
    e (.aim check_01d02694f337_1.purpose) = .yes ∧ e (.localFacts check_01d02694f337_1.locality) = .yes ∧
    (∀ s ∈ check_01d02694f337_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_01d02694f337_1.general, e (.general s) = .yes) :=
  consistent_iff check_01d02694f337_1 e
example : tests check_01d02694f337_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进公民文明行为，提升公民文明素养和社会文明程度，根据有关法律法规，结合内江市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7f85c67e7fd1_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，促进公民文明行为，提升公民文明素养和社会文明程度", [], some "有关法律法规", "结合内江市实际"⟩
theorem rule_7f85c67e7fd1_1 (e : Point → Fact) :
    review check_7f85c67e7fd1_1 e = .consistent ↔
    e (.aim check_7f85c67e7fd1_1.purpose) = .yes ∧ e (.localFacts check_7f85c67e7fd1_1.locality) = .yes ∧
    (∀ s ∈ check_7f85c67e7fd1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7f85c67e7fd1_1.general, e (.general s) = .yes) :=
  consistent_iff check_7f85c67e7fd1_1 e
example : tests check_7f85c67e7fd1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第一条（节选）　为了有效治理违法建设，维护城乡规划管理秩序，营造和谐人居环境，根据《中华人民共和国城乡规划法》《四川省城乡规划条例》《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》等法律法规，结合内江市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ba3efecb2ba9_1 : Rule :=
  ⟨"有效治理违法建设，维护城乡规划管理秩序，营造和谐人居环境", ["中华人民共和国城乡规划法", "四川省城乡规划条例", "四川省人民代表大会常务委员会关于制止和查处违法建设的决定"], some "等法律法规", "结合内江市实际"⟩
theorem rule_ba3efecb2ba9_1 (e : Point → Fact) :
    review check_ba3efecb2ba9_1 e = .consistent ↔
    e (.aim check_ba3efecb2ba9_1.purpose) = .yes ∧ e (.localFacts check_ba3efecb2ba9_1.locality) = .yes ∧
    (∀ s ∈ check_ba3efecb2ba9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ba3efecb2ba9_1.general, e (.general s) = .yes) :=
  consistent_iff check_ba3efecb2ba9_1 e
example : tests check_ba3efecb2ba9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
