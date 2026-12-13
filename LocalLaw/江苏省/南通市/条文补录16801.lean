import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第二条（节选）　本市行政区域内合法建成并投入使用的房屋的安全管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e2a012d66b7d_2 : Rule :=
  ⟨some "本市行政区域内", "合法建成并投入使用的房屋的安全管理", .direct, "本条例", false⟩
theorem rule_e2a012d66b7d_2 (e : Evidence) :
    review check_e2a012d66b7d_2 e = expected check_e2a012d66b7d_2 ↔ applies check_e2a012d66b7d_2 e :=
  conclusion_iff check_e2a012d66b7d_2 e
example : tests check_e2a012d66b7d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第二条（节选）　濠河风景名胜区（以下简称风景区）的规划、建设、保护、利用和管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a3db6795d574_2 : Rule :=
  ⟨none, "濠河风景名胜区（以下简称风景区）的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_a3db6795d574_2 (e : Evidence) :
    review check_a3db6795d574_2 e = expected check_a3db6795d574_2 ↔ applies check_a3db6795d574_2 e :=
  conclusion_iff check_a3db6795d574_2 e
example : tests check_a3db6795d574_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第二条（节选）　江苏南通狼山国家森林公园（以下简称森林公园）的规划、建设、保护、培育、利用和管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8ff9306daebf_2 : Rule :=
  ⟨none, "江苏南通狼山国家森林公园（以下简称森林公园）的规划、建设、保护、培育、利用和管理", .direct, "本条例", false⟩
theorem rule_8ff9306daebf_2 (e : Evidence) :
    review check_8ff9306daebf_2 e = expected check_8ff9306daebf_2 ↔ applies check_8ff9306daebf_2 e :=
  conclusion_iff check_8ff9306daebf_2 e
example : tests check_8ff9306daebf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
