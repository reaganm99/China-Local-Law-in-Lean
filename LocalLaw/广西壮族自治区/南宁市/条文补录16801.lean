import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二条（节选）　本市地方性法规的制定、修改、废止和解释，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1cf7b48db569_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止和解释", .direct, "本条例", false⟩
theorem rule_1cf7b48db569_2 (e : Evidence) :
    review check_1cf7b48db569_2 e = expected check_1cf7b48db569_2 ↔ applies check_1cf7b48db569_2 e :=
  conclusion_iff check_1cf7b48db569_2 e
example : tests check_1cf7b48db569_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二条（节选）　在古镇保护范围内从事古镇保护、管理和利用等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_7983f969d207_2 : Rule :=
  ⟨none, "在古镇保护范围内从事古镇保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_7983f969d207_2 (e : Evidence) :
    review check_7983f969d207_2 e = expected check_7983f969d207_2 ↔ applies check_7983f969d207_2 e :=
  conclusion_iff check_7983f969d207_2 e
example : tests check_7983f969d207_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第二条（节选）　本市行政区域内的城镇燃气发展规划与应急保障、燃气经营与服务、燃气使用、燃气设施保护、燃气安全事故预防与处理及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_03e98c852a3e_2 : Rule :=
  ⟨some "本市行政区域内", "的城镇燃气发展规划与应急保障、燃气经营与服务、燃气使用、燃气设施保护、燃气安全事故预防与处理及相关管理活动", .direct, "本条例", false⟩
theorem rule_03e98c852a3e_2 (e : Evidence) :
    review check_03e98c852a3e_2 e = expected check_03e98c852a3e_2 ↔ applies check_03e98c852a3e_2 e :=
  conclusion_iff check_03e98c852a3e_2 e
example : tests check_03e98c852a3e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二条（节选）　在西津国家湿地公园保护范围内（以下简称保护范围）从事湿地保护、利用、管理以及生产生活等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c5f3aacb4d97_2 : Rule :=
  ⟨none, "在西津国家湿地公园保护范围内（以下简称保护范围）从事湿地保护、利用、管理以及生产生活等活动", .direct, "本条例", false⟩
theorem rule_c5f3aacb4d97_2 (e : Evidence) :
    review check_c5f3aacb4d97_2 e = expected check_c5f3aacb4d97_2 ↔ applies check_c5f3aacb4d97_2 e :=
  conclusion_iff check_c5f3aacb4d97_2 e
example : tests check_c5f3aacb4d97_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
