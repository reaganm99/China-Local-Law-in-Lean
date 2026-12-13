import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第二条（节选）　本市行政区域内燃气的规划与建设、经营服务与使用、设施保护与事故处置以及相关的监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4034f05c8b82_2 : Rule :=
  ⟨some "本市行政区域内", "燃气的规划与建设、经营服务与使用、设施保护与事故处置以及相关的监督管理活动", .direct, "本条例", false⟩
theorem rule_4034f05c8b82_2 (e : Evidence) :
    review check_4034f05c8b82_2 e = expected check_4034f05c8b82_2 ↔ applies check_4034f05c8b82_2 e :=
  conclusion_iff check_4034f05c8b82_2 e
example : tests check_4034f05c8b82_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第二条（节选）　本市行政区域内对吸毒成瘾人员的社区戒毒和对解除强制隔离戒毒人员的社区康复（以下简称社区戒毒康复）,适用本条例。
独立分句的直接适用与事项核对
-/
def check_53e35a4c877b_2 : Rule :=
  ⟨some "本市行政区域内", "对吸毒成瘾人员的社区戒毒和对解除强制隔离戒毒人员的社区康复（以下简称社区戒毒康复）,", .direct, "本条例", false⟩
theorem rule_53e35a4c877b_2 (e : Evidence) :
    review check_53e35a4c877b_2 e = expected check_53e35a4c877b_2 ↔ applies check_53e35a4c877b_2 e :=
  conclusion_iff check_53e35a4c877b_2 e
example : tests check_53e35a4c877b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
