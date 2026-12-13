import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第二条（节选）　本条例适用于本市规划区内城市公园的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_88088082a1b0_2 : Rule :=
  ⟨none, "本市规划区内城市公园的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_88088082a1b0_2 (e : Evidence) :
    review check_88088082a1b0_2 e = expected check_88088082a1b0_2 ↔ applies check_88088082a1b0_2 e :=
  conclusion_iff check_88088082a1b0_2 e
example : tests check_88088082a1b0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第二条（节选）　本条例适用于本市实行城市化管理的区域。
直接适用与事项核对
-/
def check_d944cdefc289_2 : Rule :=
  ⟨none, "本市实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_d944cdefc289_2 (e : Evidence) :
    review check_d944cdefc289_2 e = expected check_d944cdefc289_2 ↔ applies check_d944cdefc289_2 e :=
  conclusion_iff check_d944cdefc289_2 e
example : tests check_d944cdefc289_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
