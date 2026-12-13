import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第十条（节选）　科普工作的内容：（一）弘扬科学精神，倡导实事求是、探索求知、崇尚真理、勇于创新的精神；（二）普及科学思想，介绍科学对人类社会发展的引导和促进作用，树立科学的世界观、人生观、价值观和科学技术是第一生产力的思想；（三）介绍当代科学技术的新思想、新理论、新方法和新成果以及当前国内外科学技术发展动向、前景、问题和对策等方面的知识；（四）推广先进适用的新技术、新工艺和新材料；（五）普及日常生活中的科学知识，倡导科学、文明、健康的生活方式；（六）宣传科学方法，介绍运用唯物辩证法和现代科技手段解决经济、社会和技术问题的办法和途径；（七）其他有关科普工作的内容。
列举事项的分项归属
-/
def check_8911e70accc4_10 : Rule :=
  ⟨"科普工作的内容：", .candidate, ["弘扬科学精神，倡导实事求是、探索求知、崇尚真理、勇于创新的精神", "普及科学思想，介绍科学对人类社会发展的引导和促进作用，树立科学的世界观、人生观、价值观和科学技术是第一生产力的思想", "介绍当代科学技术的新思想、新理论、新方法和新成果以及当前国内外科学技术发展动向、前景、问题和对策等方面的知识", "推广先进适用的新技术、新工艺和新材料", "普及日常生活中的科学知识，倡导科学、文明、健康的生活方式", "宣传科学方法，介绍运用唯物辩证法和现代科技手段解决经济、社会和技术问题的办法和途径", "其他有关科普工作的内容"]⟩
theorem rule_8911e70accc4_10 (e : Evidence) :
    confirmed check_8911e70accc4_10 e = true ↔ e.sameCase = true ∧ e.common check_8911e70accc4_10.head = .yes ∧
      (∃ s ∈ check_8911e70accc4_10.items, matched check_8911e70accc4_10 e s = true) ∧
      (requiresAll check_8911e70accc4_10.mode = true → ∀ s ∈ check_8911e70accc4_10.items, accounted check_8911e70accc4_10 e s = true) :=
  confirmed_iff check_8911e70accc4_10 e
set_option maxRecDepth 4096 in
example : tests check_8911e70accc4_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
