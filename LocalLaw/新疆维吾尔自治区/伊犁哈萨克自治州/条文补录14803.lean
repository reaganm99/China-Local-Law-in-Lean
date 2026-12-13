import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第三条（节选）　在自治州从事野生果林资源保护管理、科学研究、驯化培育、开发利用等活动适用本条例。
直接适用与事项核对
-/
def check_11aac358acc0_3 : Rule :=
  ⟨none, "在自治州从事野生果林资源保护管理、科学研究、驯化培育、开发利用等活动", .direct, "本条例", false⟩
theorem rule_11aac358acc0_3 (e : Evidence) :
    review check_11aac358acc0_3 e = expected check_11aac358acc0_3 ↔ applies check_11aac358acc0_3 e :=
  conclusion_iff check_11aac358acc0_3 e
example : tests check_11aac358acc0_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
