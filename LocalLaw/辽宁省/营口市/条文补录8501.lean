import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第二条（节选）　在本市行政区域和管辖海域内从事气象灾害防御活动，适用本条例。
直接适用与事项核对
-/
def check_ecbdbed0905e_2 : Rule :=
  ⟨none, "在本市行政区域和管辖海域内从事气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_ecbdbed0905e_2 (e : Evidence) :
    review check_ecbdbed0905e_2 e = expected check_ecbdbed0905e_2 ↔ applies check_ecbdbed0905e_2 e :=
  conclusion_iff check_ecbdbed0905e_2 e
example : tests check_ecbdbed0905e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第二条（节选）　本条例适用于辽河老街历史文化街区的保护管理工作。
直接适用与事项核对
-/
def check_02d0249ae2b0_2 : Rule :=
  ⟨none, "辽河老街历史文化街区的保护管理工作", .direct, "本条例", false⟩
theorem rule_02d0249ae2b0_2 (e : Evidence) :
    review check_02d0249ae2b0_2 e = expected check_02d0249ae2b0_2 ↔ applies check_02d0249ae2b0_2 e :=
  conclusion_iff check_02d0249ae2b0_2 e
example : tests check_02d0249ae2b0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
