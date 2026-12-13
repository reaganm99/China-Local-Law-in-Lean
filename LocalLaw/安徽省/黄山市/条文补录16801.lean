import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第二条（节选）　本条例适用于太平湖风景名胜区（以下简称太平湖风景区）的规划、保护、建设、利用和管理。
独立分句的直接适用与事项核对
-/
def check_11481a4da9fc_2 : Rule :=
  ⟨none, "太平湖风景名胜区（以下简称太平湖风景区）的规划、保护、建设、利用和管理", .direct, "本条例", false⟩
theorem rule_11481a4da9fc_2 (e : Evidence) :
    review check_11481a4da9fc_2 e = expected check_11481a4da9fc_2 ↔ applies check_11481a4da9fc_2 e :=
  conclusion_iff check_11481a4da9fc_2 e
example : tests check_11481a4da9fc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
