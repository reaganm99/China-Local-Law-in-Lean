import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_6a70113aa015_67 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_6a70113aa015_67 (e : Evidence) :
    review check_6a70113aa015_67 e = expected check_6a70113aa015_67 ↔ applies check_6a70113aa015_67 e :=
  conclusion_iff check_6a70113aa015_67 e
example : tests check_6a70113aa015_67 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第二条（节选）　吐鲁番市行政区域内城乡环境卫生管理及相关活动适用本条例。
直接适用与事项核对
-/
def check_e4f296a0cd49_2 : Rule :=
  ⟨none, "吐鲁番市行政区域内城乡环境卫生管理及相关活动", .direct, "本条例", false⟩
theorem rule_e4f296a0cd49_2 (e : Evidence) :
    review check_e4f296a0cd49_2 e = expected check_e4f296a0cd49_2 ↔ applies check_e4f296a0cd49_2 e :=
  conclusion_iff check_e4f296a0cd49_2 e
example : tests check_e4f296a0cd49_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
原文节选
第十条（节选）　农村居民集中居住区域的电动车停放充电消防安全管理，参照本规定执行。
参照执行与事项核对
-/
def check_0e5ddd85cdab_10 : Rule :=
  ⟨none, "农村居民集中居住区域的电动车停放充电消防安全管理", .byReference, "本规定执行", false⟩
theorem rule_0e5ddd85cdab_10 (e : Evidence) :
    review check_0e5ddd85cdab_10 e = expected check_0e5ddd85cdab_10 ↔ applies check_0e5ddd85cdab_10 e :=
  conclusion_iff check_0e5ddd85cdab_10 e
example : tests check_0e5ddd85cdab_10 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第二条（节选）　本条例适用于吐鲁番市行政区域内大风灾害防御工作。
直接适用与事项核对
-/
def check_afc1b4cfc2f7_2 : Rule :=
  ⟨none, "吐鲁番市行政区域内大风灾害防御工作", .direct, "本条例", false⟩
theorem rule_afc1b4cfc2f7_2 (e : Evidence) :
    review check_afc1b4cfc2f7_2 e = expected check_afc1b4cfc2f7_2 ↔ applies check_afc1b4cfc2f7_2 e :=
  conclusion_iff check_afc1b4cfc2f7_2 e
example : tests check_afc1b4cfc2f7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第二条（节选）　本规定适用于吐鲁番市行政区域内百里风区公路极端天气的监测预警、应急处置、与哈密市协同应对及相关保障活动。
直接适用与事项核对
-/
def check_7881e297d18d_2 : Rule :=
  ⟨none, "吐鲁番市行政区域内百里风区公路极端天气的监测预警、应急处置、与哈密市协同应对及相关保障活动", .direct, "本规定", false⟩
theorem rule_7881e297d18d_2 (e : Evidence) :
    review check_7881e297d18d_2 e = expected check_7881e297d18d_2 ↔ applies check_7881e297d18d_2 e :=
  conclusion_iff check_7881e297d18d_2 e
example : tests check_7881e297d18d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
