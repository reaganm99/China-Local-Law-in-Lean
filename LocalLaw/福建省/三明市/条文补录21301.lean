import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第二条（节选）　东牙溪和薯沙溪水库饮用水水源（以下简称“水库水源”）的保护和管理适用本条例。
文内指定范围与直接适用
-/
def check_c728bf1fa98c_2 : Rule :=
  ⟨none, "东牙溪和薯沙溪水库饮用水水源（以下简称“水库水源”）的保护和管理", .direct, "本条例", false⟩
theorem rule_c728bf1fa98c_2 (e : Evidence) :
    review check_c728bf1fa98c_2 e = expected check_c728bf1fa98c_2 ↔ applies check_c728bf1fa98c_2 e :=
  conclusion_iff check_c728bf1fa98c_2 e
example : tests check_c728bf1fa98c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
