import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第二条（节选）　本市城市建成区和其他实行城市化管理地区的市容和环境卫生管理适用本条例。
直接适用与事项核对
-/
def check_3e34c64940f9_2 : Rule :=
  ⟨none, "本市城市建成区和其他实行城市化管理地区的市容和环境卫生管理", .direct, "本条例", false⟩
theorem rule_3e34c64940f9_2 (e : Evidence) :
    review check_3e34c64940f9_2 e = expected check_3e34c64940f9_2 ↔ applies check_3e34c64940f9_2 e :=
  conclusion_iff check_3e34c64940f9_2 e
example : tests check_3e34c64940f9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二条（节选）　本市行政区域内促进民营经济发展工作，适用本条例。
直接适用与事项核对
-/
def check_ff4d8589746a_2 : Rule :=
  ⟨some "本市行政区域内", "促进民营经济发展工作", .direct, "本条例", false⟩
theorem rule_ff4d8589746a_2 (e : Evidence) :
    review check_ff4d8589746a_2 e = expected check_ff4d8589746a_2 ↔ applies check_ff4d8589746a_2 e :=
  conclusion_iff check_ff4d8589746a_2 e
example : tests check_ff4d8589746a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
