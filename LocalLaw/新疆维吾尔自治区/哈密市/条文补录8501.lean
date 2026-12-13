import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_0e16491dc8bb_65 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_0e16491dc8bb_65 (e : Evidence) :
    review check_0e16491dc8bb_65 e = expected check_0e16491dc8bb_65 ↔ applies check_0e16491dc8bb_65 e :=
  conclusion_iff check_0e16491dc8bb_65 e
example : tests check_0e16491dc8bb_65 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第二条（节选）　本规定适用于哈密市行政区域内百里风区公路极端天气的监测预警、应急处置、与吐鲁番市协同应对及相关保障活动。
直接适用与事项核对
-/
def check_e9ba955037ec_2 : Rule :=
  ⟨none, "哈密市行政区域内百里风区公路极端天气的监测预警、应急处置、与吐鲁番市协同应对及相关保障活动", .direct, "本规定", false⟩
theorem rule_e9ba955037ec_2 (e : Evidence) :
    review check_e9ba955037ec_2 e = expected check_e9ba955037ec_2 ↔ applies check_e9ba955037ec_2 e :=
  conclusion_iff check_e9ba955037ec_2 e
example : tests check_e9ba955037ec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第二条（节选）　在哈密河国家湿地公园内从事保护、利用、修复及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_593cb5228a2f_2 : Rule :=
  ⟨none, "在哈密河国家湿地公园内从事保护、利用、修复及相关管理活动", .direct, "本条例", false⟩
theorem rule_593cb5228a2f_2 (e : Evidence) :
    review check_593cb5228a2f_2 e = expected check_593cb5228a2f_2 ↔ applies check_593cb5228a2f_2 e :=
  conclusion_iff check_593cb5228a2f_2 e
example : tests check_593cb5228a2f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
