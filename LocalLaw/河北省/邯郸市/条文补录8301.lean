import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第一条（节选）　为了规范城市更新活动，促进城市结构优化、功能完善、文脉赓续、品质提升，打造创新、宜居、美丽、韧性、文明、智慧城市，推动城市高质量、内涵式发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6e7ba13f4f1d_1 : Rule :=
  ⟨"规范城市更新活动，促进城市结构优化、功能完善、文脉赓续、品质提升，打造创新、宜居、美丽、韧性、文明、智慧城市，推动城市高质量、内涵式发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6e7ba13f4f1d_1 (e : Point → Fact) :
    review check_6e7ba13f4f1d_1 e = .consistent ↔
    e (.aim check_6e7ba13f4f1d_1.purpose) = .yes ∧ e (.localFacts check_6e7ba13f4f1d_1.locality) = .yes ∧
    (∀ s ∈ check_6e7ba13f4f1d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6e7ba13f4f1d_1.general, e (.general s) = .yes) :=
  consistent_iff check_6e7ba13f4f1d_1 e
example : tests check_6e7ba13f4f1d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第一条（节选）　为加强对文物的保护管理，搞好邯郸历史文化名城建设，根据国家和省有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_57bc783eebab_1 : Rule :=
  ⟨"加强对文物的保护管理，搞好邯郸历史文化名城建设", [], some "国家和省有关法律、法规", "结合本市实际"⟩
theorem rule_57bc783eebab_1 (e : Point → Fact) :
    review check_57bc783eebab_1 e = .consistent ↔
    e (.aim check_57bc783eebab_1.purpose) = .yes ∧ e (.localFacts check_57bc783eebab_1.locality) = .yes ∧
    (∀ s ∈ check_57bc783eebab_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_57bc783eebab_1.general, e (.general s) = .yes) :=
  consistent_iff check_57bc783eebab_1 e
example : tests check_57bc783eebab_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第一条（节选）　为了保护土地资源和生态环境，降低建筑能耗，提高能源和资源利用效率，根据《中华人民共和国节约能源法》、《民用建筑节能条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7c5832d1aa36_1 : Rule :=
  ⟨"保护土地资源和生态环境，降低建筑能耗，提高能源和资源利用效率", ["中华人民共和国节约能源法", "民用建筑节能条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_7c5832d1aa36_1 (e : Point → Fact) :
    review check_7c5832d1aa36_1 e = .consistent ↔
    e (.aim check_7c5832d1aa36_1.purpose) = .yes ∧ e (.localFacts check_7c5832d1aa36_1.locality) = .yes ∧
    (∀ s ∈ check_7c5832d1aa36_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7c5832d1aa36_1.general, e (.general s) = .yes) :=
  consistent_iff check_7c5832d1aa36_1 e
example : tests check_7c5832d1aa36_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第一条（节选）　为了加强烈士纪念设施保护，更好地开展烈士褒扬工作，根据《中华人民共和国英雄烈士保护法》《烈士褒扬条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_25cd46befd3f_1 : Rule :=
  ⟨"加强烈士纪念设施保护，更好地开展烈士褒扬工作", ["中华人民共和国英雄烈士保护法", "烈士褒扬条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_25cd46befd3f_1 (e : Point → Fact) :
    review check_25cd46befd3f_1 e = .consistent ↔
    e (.aim check_25cd46befd3f_1.purpose) = .yes ∧ e (.localFacts check_25cd46befd3f_1.locality) = .yes ∧
    (∀ s ∈ check_25cd46befd3f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_25cd46befd3f_1.general, e (.general s) = .yes) :=
  consistent_iff check_25cd46befd3f_1 e
example : tests check_25cd46befd3f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
