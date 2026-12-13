import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第二条（节选）　本条例适用于自治州行政区域内农田防护林的规划、建设、保护和管理。
独立分句的直接适用与事项核对
-/
def check_7174ab8b42b3_2 : Rule :=
  ⟨some "自治州行政区域内", "农田防护林的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_7174ab8b42b3_2 (e : Evidence) :
    review check_7174ab8b42b3_2 e = expected check_7174ab8b42b3_2 ↔ applies check_7174ab8b42b3_2 e :=
  conclusion_iff check_7174ab8b42b3_2 e
example : tests check_7174ab8b42b3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
原文节选
第一条（节选）　本规定适用于自治州行政区域内城市和建制镇居民住宅区消防安全管理。
独立分句的直接适用与事项核对
-/
def check_e8c41892c174_1 : Rule :=
  ⟨some "自治州行政区域内", "城市和建制镇居民住宅区消防安全管理", .direct, "本规定", false⟩
theorem rule_e8c41892c174_1 (e : Evidence) :
    review check_e8c41892c174_1 e = expected check_e8c41892c174_1 ↔ applies check_e8c41892c174_1 e :=
  conclusion_iff check_e8c41892c174_1 e
example : tests check_e8c41892c174_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
原文节选
第十条（节选）　农村居民集中居住区域的消防安全管理，参照本规定执行。
独立分句的参照执行与事项核对
-/
def check_e8c41892c174_10 : Rule :=
  ⟨none, "农村居民集中居住区域的消防安全管理", .byReference, "本规定执行", false⟩
theorem rule_e8c41892c174_10 (e : Evidence) :
    review check_e8c41892c174_10 e = expected check_e8c41892c174_10 ↔ applies check_e8c41892c174_10 e :=
  conclusion_iff check_e8c41892c174_10 e
example : tests check_e8c41892c174_10 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第二条（节选）　在自治州区域内从事巴音布鲁克羊遗传资源保护、产业发展等活动及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_07393a494025_2 : Rule :=
  ⟨some "在自治州区域内", "从事巴音布鲁克羊遗传资源保护、产业发展等活动及其监督管理", .direct, "本条例", false⟩
theorem rule_07393a494025_2 (e : Evidence) :
    review check_07393a494025_2 e = expected check_07393a494025_2 ↔ applies check_07393a494025_2 e :=
  conclusion_iff check_07393a494025_2 e
example : tests check_07393a494025_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二条（节选）　自治州行政区域内燃气规划建设、经营服务、使用、设施保护、事故预防处置及相关管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c0fb7ef6d5ce_2 : Rule :=
  ⟨some "自治州行政区域内", "燃气规划建设、经营服务、使用、设施保护、事故预防处置及相关管理等活动", .direct, "本条例", false⟩
theorem rule_c0fb7ef6d5ce_2 (e : Evidence) :
    review check_c0fb7ef6d5ce_2 e = expected check_c0fb7ef6d5ce_2 ↔ applies check_c0fb7ef6d5ce_2 e :=
  conclusion_iff check_c0fb7ef6d5ce_2 e
example : tests check_c0fb7ef6d5ce_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
