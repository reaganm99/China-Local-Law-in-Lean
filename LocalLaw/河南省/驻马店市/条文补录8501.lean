import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域以外的农村生活垃圾的清扫、分类、投放、收集、运输、处理及监督管理等活动。
直接适用与事项核对
-/
def check_31768060d934_2 : Rule :=
  ⟨none, "本市实行城市化管理区域以外的农村生活垃圾的清扫、分类、投放、收集、运输、处理及监督管理等活动", .direct, "本条例", false⟩
theorem rule_31768060d934_2 (e : Evidence) :
    review check_31768060d934_2 e = expected check_31768060d934_2 ↔ applies check_31768060d934_2 e :=
  conclusion_iff check_31768060d934_2 e
example : tests check_31768060d934_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第二条（节选）　本条例适用于本市行政区域城市规划区内绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_7b62e7946981_2 : Rule :=
  ⟨none, "本市行政区域城市规划区内绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_7b62e7946981_2 (e : Evidence) :
    review check_7b62e7946981_2 e = expected check_7b62e7946981_2 ↔ applies check_7b62e7946981_2 e :=
  conclusion_iff check_7b62e7946981_2 e
example : tests check_7b62e7946981_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第二条（节选）　本市行政区域内燃气发展规划与建设、经营服务与使用、安全管理等活动，适用本条例。
直接适用与事项核对
-/
def check_7a125f218c58_2 : Rule :=
  ⟨some "本市行政区域内", "燃气发展规划与建设、经营服务与使用、安全管理等活动", .direct, "本条例", false⟩
theorem rule_7a125f218c58_2 (e : Evidence) :
    review check_7a125f218c58_2 e = expected check_7a125f218c58_2 ↔ applies check_7a125f218c58_2 e :=
  conclusion_iff check_7a125f218c58_2 e
example : tests check_7a125f218c58_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯，不适用本条例。
排除适用与事项核对
-/
def check_a070b3695fb3_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_a070b3695fb3_2 (e : Evidence) :
    review check_a070b3695fb3_2 e = expected check_a070b3695fb3_2 ↔ applies check_a070b3695fb3_2 e :=
  conclusion_iff check_a070b3695fb3_2 e
example : tests check_a070b3695fb3_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
