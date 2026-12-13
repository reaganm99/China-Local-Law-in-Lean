import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第三条（节选）　本条例适用于镇江行政区域内镇江香醋的生产经营、文化传承、知识产权和传统工艺保护、产业发展及相关监督管理等活动。
直接适用与事项核对
-/
def check_f257aa95d353_3 : Rule :=
  ⟨none, "镇江行政区域内镇江香醋的生产经营、文化传承、知识产权和传统工艺保护、产业发展及相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_f257aa95d353_3 (e : Evidence) :
    review check_f257aa95d353_3 e = expected check_f257aa95d353_3 ↔ applies check_f257aa95d353_3 e :=
  conclusion_iff check_f257aa95d353_3 e
example : tests check_f257aa95d353_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第三十三条（节选）　镇江陈醋保护适用本条例。
直接适用与事项核对
-/
def check_f257aa95d353_33 : Rule :=
  ⟨none, "镇江陈醋保护", .direct, "本条例", false⟩
theorem rule_f257aa95d353_33 (e : Evidence) :
    review check_f257aa95d353_33 e = expected check_f257aa95d353_33 ↔ applies check_f257aa95d353_33 e :=
  conclusion_iff check_f257aa95d353_33 e
example : tests check_f257aa95d353_33 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
