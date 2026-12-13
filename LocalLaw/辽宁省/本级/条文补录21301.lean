import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第四十八条（节选）　全部使用财政资金的事业单位、团体组织的办公建筑，适用本条例关于国家机关办公建筑的规定。
文内指定范围与直接适用
-/
def check_bed2fa4b6c06_48 : Rule :=
  ⟨none, "全部使用财政资金的事业单位、团体组织的办公建筑", .direct, "本条例关于国家机关办公建筑的规定", false⟩
theorem rule_bed2fa4b6c06_48 (e : Evidence) :
    review check_bed2fa4b6c06_48 e = expected check_bed2fa4b6c06_48 ↔ applies check_bed2fa4b6c06_48 e :=
  conclusion_iff check_bed2fa4b6c06_48 e
example : tests check_bed2fa4b6c06_48 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
