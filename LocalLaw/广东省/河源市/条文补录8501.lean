import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域以外的农村生活垃圾的清扫、分类、投放、收集、运输、处理及监督管理等活动。
直接适用与事项核对
-/
def check_c1ef0ed3419a_2 : Rule :=
  ⟨none, "本市实行城市化管理区域以外的农村生活垃圾的清扫、分类、投放、收集、运输、处理及监督管理等活动", .direct, "本条例", false⟩
theorem rule_c1ef0ed3419a_2 (e : Evidence) :
    review check_c1ef0ed3419a_2 e = expected check_c1ef0ed3419a_2 ↔ applies check_c1ef0ed3419a_2 e :=
  conclusion_iff check_c1ef0ed3419a_2 e
example : tests check_c1ef0ed3419a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七十八条（节选）　市人民代表大会及其常务委员会作出的有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_e7f25b64f67b_78 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_e7f25b64f67b_78 (e : Evidence) :
    review check_e7f25b64f67b_78 e = expected check_e7f25b64f67b_78 ↔ applies check_e7f25b64f67b_78 e :=
  conclusion_iff check_e7f25b64f67b_78 e
example : tests check_e7f25b64f67b_78 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
