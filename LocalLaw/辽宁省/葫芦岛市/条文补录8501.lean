import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区以及城市建成区以外其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_91534527b6ac_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区以及城市建成区以外其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_91534527b6ac_2 (e : Evidence) :
    review check_91534527b6ac_2 e = expected check_91534527b6ac_2 ↔ applies check_91534527b6ac_2 e :=
  conclusion_iff check_91534527b6ac_2 e
example : tests check_91534527b6ac_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第二条（节选）　本市电动自行车的生产、销售、维修、登记、通行、停放、充电以及消防安全等相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_0e10219e9434_2 : Rule :=
  ⟨none, "本市电动自行车的生产、销售、维修、登记、通行、停放、充电以及消防安全等相关管理活动", .direct, "本条例", false⟩
theorem rule_0e10219e9434_2 (e : Evidence) :
    review check_0e10219e9434_2 e = expected check_0e10219e9434_2 ↔ applies check_0e10219e9434_2 e :=
  conclusion_iff check_0e10219e9434_2 e
example : tests check_0e10219e9434_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
