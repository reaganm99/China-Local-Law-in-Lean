import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第二十九条（节选）　与电动三轮车、低速电动四轮车同一规格的燃油及油电、气电混合的车辆适用本条例。
直接适用与事项核对
-/
def check_9eb4f95aee79_29 : Rule :=
  ⟨none, "与电动三轮车、低速电动四轮车同一规格的燃油及油电、气电混合的车辆", .direct, "本条例", false⟩
theorem rule_9eb4f95aee79_29 (e : Evidence) :
    review check_9eb4f95aee79_29 e = expected check_9eb4f95aee79_29 ↔ applies check_9eb4f95aee79_29 e :=
  conclusion_iff check_9eb4f95aee79_29 e
example : tests check_9eb4f95aee79_29 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
