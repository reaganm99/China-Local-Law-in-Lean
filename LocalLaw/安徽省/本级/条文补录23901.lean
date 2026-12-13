import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（安徽）自由贸易试验区（以下简称自贸试验区），包括合肥片区、芜湖片区和蚌埠片区（以下简称片区）。
本地文件明列的适用事项或地域
-/
def check_9698b9dfea35_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（安徽）自由贸易试验区（以下简称自贸试验区），包括合肥片区、芜湖片区和蚌埠片区（以下简称片区）", .direct, "本条例", false⟩
theorem rule_9698b9dfea35_2 (e : Evidence) :
    review check_9698b9dfea35_2 e = expected check_9698b9dfea35_2 ↔ applies check_9698b9dfea35_2 e :=
  conclusion_iff check_9698b9dfea35_2 e
example : tests check_9698b9dfea35_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
