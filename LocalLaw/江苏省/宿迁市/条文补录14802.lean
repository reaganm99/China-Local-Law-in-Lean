import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第二条（节选）　市、县中心城区窨井盖的设置、维护、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_80136d626bf8_2 : Rule :=
  ⟨none, "市、县中心城区窨井盖的设置、维护、管理等活动", .direct, "本条例", false⟩
theorem rule_80136d626bf8_2 (e : Evidence) :
    review check_80136d626bf8_2 e = expected check_80136d626bf8_2 ↔ applies check_80136d626bf8_2 e :=
  conclusion_iff check_80136d626bf8_2 e
example : tests check_80136d626bf8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
