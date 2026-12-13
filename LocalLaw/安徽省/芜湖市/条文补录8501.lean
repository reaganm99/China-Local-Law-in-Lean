import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第二条（节选）　本条例适用于本市城市管理区域内的城市管理活动。
直接适用与事项核对
-/
def check_f4b7ae0af577_2 : Rule :=
  ⟨none, "本市城市管理区域内的城市管理活动", .direct, "本条例", false⟩
theorem rule_f4b7ae0af577_2 (e : Evidence) :
    review check_f4b7ae0af577_2 e = expected check_f4b7ae0af577_2 ↔ applies check_f4b7ae0af577_2 e :=
  conclusion_iff check_f4b7ae0af577_2 e
example : tests check_f4b7ae0af577_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三条（节选）　以铁或者其他金属为主要原料，兼收芜湖铁画锻制技艺制作的现代工艺美术品，适用本条例的有关规定。
直接适用与事项核对
-/
def check_6c5f913967a1_3 : Rule :=
  ⟨none, "以铁或者其他金属为主要原料，兼收芜湖铁画锻制技艺制作的现代工艺美术品", .direct, "本条例的有关规定", true⟩
theorem rule_6c5f913967a1_3 (e : Evidence) :
    review check_6c5f913967a1_3 e = expected check_6c5f913967a1_3 ↔ applies check_6c5f913967a1_3 e :=
  conclusion_iff check_6c5f913967a1_3 e
example : tests check_6c5f913967a1_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
