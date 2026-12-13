import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第二条（节选）　阴山岩画的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_fdd9be111385_2 : Rule :=
  ⟨none, "阴山岩画的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_fdd9be111385_2 (e : Evidence) :
    review check_fdd9be111385_2 e = expected check_fdd9be111385_2 ↔ applies check_fdd9be111385_2 e :=
  conclusion_iff check_fdd9be111385_2 e
example : tests check_fdd9be111385_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
