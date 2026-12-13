import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第二条（节选）　在本市行政区域内生产、经营、运输、燃放烟花爆竹的安全管理工作适用本条例。
独立分句的直接适用与事项核对
-/
def check_cadff61806c5_2 : Rule :=
  ⟨some "在本市行政区域内", "生产、经营、运输、燃放烟花爆竹的安全管理工作", .direct, "本条例", false⟩
theorem rule_cadff61806c5_2 (e : Evidence) :
    review check_cadff61806c5_2 e = expected check_cadff61806c5_2 ↔ applies check_cadff61806c5_2 e :=
  conclusion_iff check_cadff61806c5_2 e
example : tests check_cadff61806c5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
