import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第十七条（节选）　本条例规定的重要水生动物的受精卵，其进出口适用本条例有关规定。
文内指定范围与直接适用
-/
def check_5620425e5eb3_17 : Rule :=
  ⟨none, "本条例规定的重要水生动物的受精卵，其进出口", .direct, "本条例有关规定", true⟩
theorem rule_5620425e5eb3_17 (e : Evidence) :
    review check_5620425e5eb3_17 e = expected check_5620425e5eb3_17 ↔ applies check_5620425e5eb3_17 e :=
  conclusion_iff check_5620425e5eb3_17 e
example : tests check_5620425e5eb3_17 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
