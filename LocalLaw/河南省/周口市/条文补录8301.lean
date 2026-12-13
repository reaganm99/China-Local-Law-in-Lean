import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创建整洁、优美、宜居的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_36b59f62c8a6_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理，创建整洁、优美、宜居的城市环境", ["城市市容和环境卫生管理条例"], some "和有关法律、法规的规定", "结合本市实际"⟩
theorem rule_36b59f62c8a6_1 (e : Point → Fact) :
    review check_36b59f62c8a6_1 e = .consistent ↔
    e (.aim check_36b59f62c8a6_1.purpose) = .yes ∧ e (.localFacts check_36b59f62c8a6_1.locality) = .yes ∧
    (∀ s ∈ check_36b59f62c8a6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_36b59f62c8a6_1.general, e (.general s) = .yes) :=
  consistent_iff check_36b59f62c8a6_1 e
example : tests check_36b59f62c8a6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善生态环境，建设宜居城市，增进人民身心健康，根据《中华人民共和国城乡规划法》《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c638dae2c9b7_1 : Rule :=
  ⟨"促进城市绿化事业发展，保护和改善生态环境，建设宜居城市，增进人民身心健康", ["中华人民共和国城乡规划法", "城市绿化条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_c638dae2c9b7_1 (e : Point → Fact) :
    review check_c638dae2c9b7_1 e = .consistent ↔
    e (.aim check_c638dae2c9b7_1.purpose) = .yes ∧ e (.localFacts check_c638dae2c9b7_1.locality) = .yes ∧
    (∀ s ∈ check_c638dae2c9b7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c638dae2c9b7_1.general, e (.general s) = .yes) :=
  consistent_iff check_c638dae2c9b7_1 e
example : tests check_c638dae2c9b7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导、促进和规范文明行为，提高社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_eb4b1286092b_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导、促进和规范文明行为，提高社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_eb4b1286092b_1 (e : Point → Fact) :
    review check_eb4b1286092b_1 e = .consistent ↔
    e (.aim check_eb4b1286092b_1.purpose) = .yes ∧ e (.localFacts check_eb4b1286092b_1.locality) = .yes ∧
    (∀ s ∈ check_eb4b1286092b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eb4b1286092b_1.general, e (.general s) = .yes) :=
  consistent_iff check_eb4b1286092b_1 e
example : tests check_eb4b1286092b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
