import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第一条（节选）　为了规范政务服务行为，推进政务服务标准化、规范化、便利化，提高行政效能，建设服务型政府，优化营商环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1b4553b9c3f5_1 : Rule :=
  ⟨"规范政务服务行为，推进政务服务标准化、规范化、便利化，提高行政效能，建设服务型政府，优化营商环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_1b4553b9c3f5_1 (e : Point → Fact) :
    review check_1b4553b9c3f5_1 e = .consistent ↔
    e (.aim check_1b4553b9c3f5_1.purpose) = .yes ∧ e (.localFacts check_1b4553b9c3f5_1.locality) = .yes ∧
    (∀ s ∈ check_1b4553b9c3f5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1b4553b9c3f5_1.general, e (.general s) = .yes) :=
  consistent_iff check_1b4553b9c3f5_1 e
example : tests check_1b4553b9c3f5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导公民树立文明观念，养成文明行为习惯，提升社会文明程度，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_75bcef496782_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导公民树立文明观念，养成文明行为习惯，提升社会文明程度", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_75bcef496782_1 (e : Point → Fact) :
    review check_75bcef496782_1 e = .consistent ↔
    e (.aim check_75bcef496782_1.purpose) = .yes ∧ e (.localFacts check_75bcef496782_1.locality) = .yes ∧
    (∀ s ∈ check_75bcef496782_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_75bcef496782_1.general, e (.general s) = .yes) :=
  consistent_iff check_75bcef496782_1 e
example : tests check_75bcef496782_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第一条（节选）　为了促进民宿高质量发展，推动文旅产业繁荣兴盛，助力乡村全面振兴，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ab519164291f_1 : Rule :=
  ⟨"促进民宿高质量发展，推动文旅产业繁荣兴盛，助力乡村全面振兴", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ab519164291f_1 (e : Point → Fact) :
    review check_ab519164291f_1 e = .consistent ↔
    e (.aim check_ab519164291f_1.purpose) = .yes ∧ e (.localFacts check_ab519164291f_1.locality) = .yes ∧
    (∀ s ∈ check_ab519164291f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab519164291f_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab519164291f_1 e
example : tests check_ab519164291f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第一条（节选）　为了加强河道采砂管理，保护河道生态环境，规范河道采砂行为，保障河势稳定和防洪、通航安全，根据《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2438e3e147ed_1 : Rule :=
  ⟨"加强河道采砂管理，保护河道生态环境，规范河道采砂行为，保障河势稳定和防洪、通航安全", ["中华人民共和国水法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_2438e3e147ed_1 (e : Point → Fact) :
    review check_2438e3e147ed_1 e = .consistent ↔
    e (.aim check_2438e3e147ed_1.purpose) = .yes ∧ e (.localFacts check_2438e3e147ed_1.locality) = .yes ∧
    (∀ s ∈ check_2438e3e147ed_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2438e3e147ed_1.general, e (.general s) = .yes) :=
  consistent_iff check_2438e3e147ed_1 e
example : tests check_2438e3e147ed_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第一条（节选）　为了加强红色资源的保护，传承红色基因，弘扬大别山精神，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9d14e8868137_1 : Rule :=
  ⟨"加强红色资源的保护，传承红色基因，弘扬大别山精神，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_9d14e8868137_1 (e : Point → Fact) :
    review check_9d14e8868137_1 e = .consistent ↔
    e (.aim check_9d14e8868137_1.purpose) = .yes ∧ e (.localFacts check_9d14e8868137_1.locality) = .yes ∧
    (∀ s ∈ check_9d14e8868137_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9d14e8868137_1.general, e (.general s) = .yes) :=
  consistent_iff check_9d14e8868137_1 e
example : tests check_9d14e8868137_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
