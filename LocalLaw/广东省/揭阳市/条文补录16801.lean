import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第二条（节选）　本条例适用于本市城市建成区以及其他实行城市化管理区域机动车停车场的规划、建设、使用和管理活动。
独立分句的直接适用与事项核对
-/
def check_218ae6f58736_2 : Rule :=
  ⟨none, "本市城市建成区以及其他实行城市化管理区域机动车停车场的规划、建设、使用和管理活动", .direct, "本条例", false⟩
theorem rule_218ae6f58736_2 (e : Evidence) :
    review check_218ae6f58736_2 e = expected check_218ae6f58736_2 ↔ applies check_218ae6f58736_2 e :=
  conclusion_iff check_218ae6f58736_2 e
example : tests check_218ae6f58736_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第二条（节选）　本条例适用于本市地方性法规的制定、修改和废止。
独立分句的直接适用与事项核对
-/
def check_7c8889f3aa24_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改和废止", .direct, "本条例", false⟩
theorem rule_7c8889f3aa24_2 (e : Evidence) :
    review check_7c8889f3aa24_2 e = expected check_7c8889f3aa24_2 ↔ applies check_7c8889f3aa24_2 e :=
  conclusion_iff check_7c8889f3aa24_2 e
example : tests check_7c8889f3aa24_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
