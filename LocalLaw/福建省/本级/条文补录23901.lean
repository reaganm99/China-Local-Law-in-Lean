import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第五十八条（节选）　本办法关于企业、事业单位、社会组织基层工会委员会主席、副主席、委员的权利和义务的规定，适用于企业、事业单位、社会组织内部的分厂、车间或者与之相应的内设单位的工会主席、副主席、委员。
本地文件明列的适用事项或地域
-/
def check_e6a3cf3b0c02_58 : Rule :=
  ⟨none, "企业、事业单位、社会组织内部的分厂、车间或者与之相应的内设单位的工会主席、副主席、委员", .direct, "本办法关于企业、事业单位、社会组织基层工会委员会主席、副主席、委员的权利和义务的规定", false⟩
theorem rule_e6a3cf3b0c02_58 (e : Evidence) :
    review check_e6a3cf3b0c02_58 e = expected check_e6a3cf3b0c02_58 ↔ applies check_e6a3cf3b0c02_58 e :=
  conclusion_iff check_e6a3cf3b0c02_58 e
example : tests check_e6a3cf3b0c02_58 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
