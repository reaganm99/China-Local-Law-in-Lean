import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第二条（节选）　本市地方性法规的制定、修改、废止和解释等立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a006f5967c82_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止和解释等立法活动", .direct, "本条例", false⟩
theorem rule_a006f5967c82_2 (e : Evidence) :
    review check_a006f5967c82_2 e = expected check_a006f5967c82_2 ↔ applies check_a006f5967c82_2 e :=
  conclusion_iff check_a006f5967c82_2 e
example : tests check_a006f5967c82_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第二条（节选）　本市行政区域内工业固体废物的管理，适用本规定。
独立分句的直接适用与事项核对
-/
def check_422cbb0e73f5_2 : Rule :=
  ⟨some "本市行政区域内", "工业固体废物的管理", .direct, "本规定", false⟩
theorem rule_422cbb0e73f5_2 (e : Evidence) :
    review check_422cbb0e73f5_2 e = expected check_422cbb0e73f5_2 ↔ applies check_422cbb0e73f5_2 e :=
  conclusion_iff check_422cbb0e73f5_2 e
example : tests check_422cbb0e73f5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第二条（节选）　金山焦山北固山南山风景名胜区（以下简称三山南山风景区）的规划、保护、建设、利用和管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_16454eef4f5d_2 : Rule :=
  ⟨none, "金山焦山北固山南山风景名胜区（以下简称三山南山风景区）的规划、保护、建设、利用和管理", .direct, "本条例", false⟩
theorem rule_16454eef4f5d_2 (e : Evidence) :
    review check_16454eef4f5d_2 e = expected check_16454eef4f5d_2 ↔ applies check_16454eef4f5d_2 e :=
  conclusion_iff check_16454eef4f5d_2 e
example : tests check_16454eef4f5d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
