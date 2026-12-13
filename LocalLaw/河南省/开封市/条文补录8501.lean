import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第二条（节选）　本条例适用于开封古城的规划、保护和利用等活动。
直接适用与事项核对
-/
def check_fdace2a45291_2 : Rule :=
  ⟨none, "开封古城的规划、保护和利用等活动", .direct, "本条例", false⟩
theorem rule_fdace2a45291_2 (e : Evidence) :
    review check_fdace2a45291_2 e = expected check_fdace2a45291_2 ↔ applies check_fdace2a45291_2 e :=
  conclusion_iff check_fdace2a45291_2 e
example : tests check_fdace2a45291_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第四十七条（节选）　各县、祥符区可以参照本条例执行。
可选参照与事项核对
-/
def check_222aa06450e5_47 : Rule :=
  ⟨none, "各县、祥符区", .optional, "本条例执行", false⟩
theorem rule_222aa06450e5_47 (e : Evidence) :
    review check_222aa06450e5_47 e = expected check_222aa06450e5_47 ↔ applies check_222aa06450e5_47 e :=
  conclusion_iff check_222aa06450e5_47 e
example : tests check_222aa06450e5_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二条（节选）　本条例适用于本市实行城市化管理的区域。
直接适用与事项核对
-/
def check_9c5f62fb3172_2 : Rule :=
  ⟨none, "本市实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_9c5f62fb3172_2 (e : Evidence) :
    review check_9c5f62fb3172_2 e = expected check_9c5f62fb3172_2 ↔ applies check_9c5f62fb3172_2 e :=
  conclusion_iff check_9c5f62fb3172_2 e
example : tests check_9c5f62fb3172_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第二条（节选）　本条例适用于本市城市规划区内种植和养护树木花草等城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_025ff1eca78b_2 : Rule :=
  ⟨some "本市城市规划区内", "种植和养护树木花草等城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_025ff1eca78b_2 (e : Evidence) :
    review check_025ff1eca78b_2 e = expected check_025ff1eca78b_2 ↔ applies check_025ff1eca78b_2 e :=
  conclusion_iff check_025ff1eca78b_2 e
example : tests check_025ff1eca78b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第二条（节选）　本市市区城市饮用水水源的保护适用本条例。
直接适用与事项核对
-/
def check_bf13622f74fc_2 : Rule :=
  ⟨none, "本市市区城市饮用水水源的保护", .direct, "本条例", false⟩
theorem rule_bf13622f74fc_2 (e : Evidence) :
    review check_bf13622f74fc_2 e = expected check_bf13622f74fc_2 ↔ applies check_bf13622f74fc_2 e :=
  conclusion_iff check_bf13622f74fc_2 e
example : tests check_bf13622f74fc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
