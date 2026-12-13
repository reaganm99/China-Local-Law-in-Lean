import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第五十九条（节选）　天然气、液化石油气的生产和进口，城市天然气门站以外的天然气管道输送，燃气的槽车（船舶）运输和码头装卸，燃气作为发电、工业生产原料、切割气的使用，沼气、秸秆气的生产和使用，不适用本条例。
文内指定范围与排除适用
-/
def check_dfc427545f59_59 : Rule :=
  ⟨none, "天然气、液化石油气的生产和进口，城市天然气门站以外的天然气管道输送，燃气的槽车（船舶）运输和码头装卸，燃气作为发电、工业生产原料、切割气的使用，沼气、秸秆气的生产和使用", .exclude, "本条例", false⟩
theorem rule_dfc427545f59_59 (e : Evidence) :
    review check_dfc427545f59_59 e = expected check_dfc427545f59_59 ↔ applies check_dfc427545f59_59 e :=
  conclusion_iff check_dfc427545f59_59 e
example : tests check_dfc427545f59_59 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
