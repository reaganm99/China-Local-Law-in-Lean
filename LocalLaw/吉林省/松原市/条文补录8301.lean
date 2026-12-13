import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第一条（节选）　为加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3a41ff4b21d5_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_3a41ff4b21d5_1 (e : Point → Fact) :
    review check_3a41ff4b21d5_1 e = .consistent ↔
    e (.aim check_3a41ff4b21d5_1.purpose) = .yes ∧ e (.localFacts check_3a41ff4b21d5_1.locality) = .yes ∧
    (∀ s ∈ check_3a41ff4b21d5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a41ff4b21d5_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a41ff4b21d5_1 e
example : tests check_3a41ff4b21d5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第一条（节选）　为了加强城市绿化管理，保护和改善生活环境、生态环境，增进人民身心健康，建设现代化宜居城市,促进城市绿化事业健康发展，根据《中华人民共和国城乡规划法》《城市绿化条例》及《吉林省绿化条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_30543a89d603_1 : Rule :=
  ⟨"加强城市绿化管理，保护和改善生活环境、生态环境，增进人民身心健康，建设现代化宜居城市,促进城市绿化事业健康发展", ["中华人民共和国城乡规划法", "城市绿化条例", "吉林省绿化条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_30543a89d603_1 (e : Point → Fact) :
    review check_30543a89d603_1 e = .consistent ↔
    e (.aim check_30543a89d603_1.purpose) = .yes ∧ e (.localFacts check_30543a89d603_1.locality) = .yes ∧
    (∀ s ∈ check_30543a89d603_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30543a89d603_1.general, e (.general s) = .yes) :=
  consistent_iff check_30543a89d603_1 e
example : tests check_30543a89d603_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，引导和规范文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6158e2e1cca6_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和规范文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6158e2e1cca6_1 (e : Point → Fact) :
    review check_6158e2e1cca6_1 e = .consistent ↔
    e (.aim check_6158e2e1cca6_1.purpose) = .yes ∧ e (.localFacts check_6158e2e1cca6_1.locality) = .yes ∧
    (∀ s ∈ check_6158e2e1cca6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6158e2e1cca6_1.general, e (.general s) = .yes) :=
  consistent_iff check_6158e2e1cca6_1 e
example : tests check_6158e2e1cca6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第一条（节选）　为了动员全社会开展爱国卫生工作，加强公共卫生法治建设，推动新时代松原爱国卫生工作高质量发展，保障人民健康，根据《吉林省爱国卫生工作条例》，结合本市实际，制定本条例。
制定目的与具名依据核对
-/
def check_a3af22f897c6_1 : Rule :=
  ⟨"动员全社会开展爱国卫生工作，加强公共卫生法治建设，推动新时代松原爱国卫生工作高质量发展，保障人民健康", ["吉林省爱国卫生工作条例"], none, "结合本市实际"⟩
theorem rule_a3af22f897c6_1 (e : Point → Fact) :
    review check_a3af22f897c6_1 e = .consistent ↔
    e (.aim check_a3af22f897c6_1.purpose) = .yes ∧ e (.localFacts check_a3af22f897c6_1.locality) = .yes ∧
    (∀ s ∈ check_a3af22f897c6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a3af22f897c6_1.general, e (.general s) = .yes) :=
  consistent_iff check_a3af22f897c6_1 e
example : tests check_a3af22f897c6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

end LocalLaw.Supplement
