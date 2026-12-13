import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第二条（节选）　本市地方性法规的制定、修改、废止、解释及其相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d069e9d7b926_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止、解释及其相关活动", .direct, "本条例", false⟩
theorem rule_d069e9d7b926_2 (e : Evidence) :
    review check_d069e9d7b926_2 e = expected check_d069e9d7b926_2 ↔ applies check_d069e9d7b926_2 e :=
  conclusion_iff check_d069e9d7b926_2 e
example : tests check_d069e9d7b926_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文节选
第二条（节选）　本市海陵区、高港区、姜堰区范围内烟花爆竹燃放管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_2141999e58a5_2 : Rule :=
  ⟨none, "本市海陵区、高港区、姜堰区范围内烟花爆竹燃放管理", .direct, "本条例", false⟩
theorem rule_2141999e58a5_2 (e : Evidence) :
    review check_2141999e58a5_2 e = expected check_2141999e58a5_2 ↔ applies check_2141999e58a5_2 e :=
  conclusion_iff check_2141999e58a5_2 e
example : tests check_2141999e58a5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第四十六条（节选）　农村宅基地自建房屋的危险房屋防治管理、房屋安全应急管理、房屋白蚁防治管理参照本条例的相关规定执行。
独立分句的参照执行与事项核对
-/
def check_37e02e8eeca7_46 : Rule :=
  ⟨none, "农村宅基地自建房屋的危险房屋防治管理、房屋安全应急管理、房屋白蚁防治管理", .byReference, "本条例的相关规定执行", true⟩
theorem rule_37e02e8eeca7_46 (e : Evidence) :
    review check_37e02e8eeca7_46 e = expected check_37e02e8eeca7_46 ↔ applies check_37e02e8eeca7_46 e :=
  conclusion_iff check_37e02e8eeca7_46 e
example : tests check_37e02e8eeca7_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
