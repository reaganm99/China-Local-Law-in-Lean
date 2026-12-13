import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二条（节选）　本条例适用于经中华人民共和国国务院批准的鞍山高新技术产业开发区（以下简称高新区）。
本地文件明列的适用事项或地域
-/
def check_6d29969ce931_2 : Rule :=
  ⟨none, "经中华人民共和国国务院批准的鞍山高新技术产业开发区（以下简称高新区）", .direct, "本条例", false⟩
theorem rule_6d29969ce931_2 (e : Evidence) :
    review check_6d29969ce931_2 e = expected check_6d29969ce931_2 ↔ applies check_6d29969ce931_2 e :=
  conclusion_iff check_6d29969ce931_2 e
example : tests check_6d29969ce931_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
