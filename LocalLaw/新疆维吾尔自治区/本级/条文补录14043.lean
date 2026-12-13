import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第一条（节选）　为了落实丝绸之路经济带核心区战略要求，加快喀什经济开发区的建设和发展，推动对外开放新格局,发挥引领、示范和辐射作用，促进南疆经济发展、社会稳定和长治久安，根据国家有关法律、行政法规，结合本地实际，制定本条例。
制定目的与概括依据核对
-/
def check_71aceb39468a_1 : Rule :=
  ⟨"落实丝绸之路经济带核心区战略要求，加快喀什经济开发区的建设和发展，推动对外开放新格局,发挥引领、示范和辐射作用，促进南疆经济发展、社会稳定和长治久安", [], some "国家有关法律、行政法规", "结合本地实际"⟩
theorem rule_71aceb39468a_1 (e : Point → Fact) :
    review check_71aceb39468a_1 e = .consistent ↔
    e (.aim check_71aceb39468a_1.purpose) = .yes ∧ e (.localFacts check_71aceb39468a_1.locality) = .yes ∧
    (∀ s ∈ check_71aceb39468a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_71aceb39468a_1.general, e (.general s) = .yes) :=
  consistent_iff check_71aceb39468a_1 e
example : tests check_71aceb39468a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第一条（节选）　为了促进信息化发展，规范信息化管理，保障信息安全，推动信息化与工业化融合，加快经济发展和社会进步，根据有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_1ac8ba9c4060_1 : Rule :=
  ⟨"促进信息化发展，规范信息化管理，保障信息安全，推动信息化与工业化融合，加快经济发展和社会进步", [], some "有关法律、法规", "结合自治区实际"⟩
theorem rule_1ac8ba9c4060_1 (e : Point → Fact) :
    review check_1ac8ba9c4060_1 e = .consistent ↔
    e (.aim check_1ac8ba9c4060_1.purpose) = .yes ∧ e (.localFacts check_1ac8ba9c4060_1.locality) = .yes ∧
    (∀ s ∈ check_1ac8ba9c4060_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ac8ba9c4060_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ac8ba9c4060_1 e
example : tests check_1ac8ba9c4060_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第一条（节选）　为了促进阿拉尔经济技术开发区的建设和发展，规范管理，发挥窗口、示范、辐射和带动作用，根据有关法律、法规，结合本地实际，制定本条例。
制定目的与概括依据核对
-/
def check_5e04ada246c0_1 : Rule :=
  ⟨"促进阿拉尔经济技术开发区的建设和发展，规范管理，发挥窗口、示范、辐射和带动作用", [], some "有关法律、法规", "结合本地实际"⟩
theorem rule_5e04ada246c0_1 (e : Point → Fact) :
    review check_5e04ada246c0_1 e = .consistent ↔
    e (.aim check_5e04ada246c0_1.purpose) = .yes ∧ e (.localFacts check_5e04ada246c0_1.locality) = .yes ∧
    (∀ s ∈ check_5e04ada246c0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5e04ada246c0_1.general, e (.general s) = .yes) :=
  consistent_iff check_5e04ada246c0_1 e
example : tests check_5e04ada246c0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
