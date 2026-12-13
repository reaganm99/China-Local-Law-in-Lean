import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第二条（节选）　本条例适用于青弋江灌区内水利工程的建设、管理、保护、供水用水等活动。
直接适用与事项核对
-/
def check_0ce4f9a2b610_2 : Rule :=
  ⟨none, "青弋江灌区内水利工程的建设、管理、保护、供水用水等活动", .direct, "本条例", false⟩
theorem rule_0ce4f9a2b610_2 (e : Evidence) :
    review check_0ce4f9a2b610_2 e = expected check_0ce4f9a2b610_2 ↔ applies check_0ce4f9a2b610_2 e :=
  conclusion_iff check_0ce4f9a2b610_2 e
example : tests check_0ce4f9a2b610_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
