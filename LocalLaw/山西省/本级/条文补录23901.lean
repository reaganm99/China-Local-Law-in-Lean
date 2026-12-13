import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第三十一条（节选）　本条例第二十条、第二十二条、第二十四条、第二十五条的规定，适用于快递企业。
本地文件明列的适用事项或地域
-/
def check_0a109722ec7b_31 : Rule :=
  ⟨none, "快递企业", .direct, "本条例第二十条、第二十二条、第二十四条、第二十五条的规定", false⟩
theorem rule_0a109722ec7b_31 (e : Evidence) :
    review check_0a109722ec7b_31 e = expected check_0a109722ec7b_31 ↔ applies check_0a109722ec7b_31 e :=
  conclusion_iff check_0a109722ec7b_31 e
example : tests check_0a109722ec7b_31 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
