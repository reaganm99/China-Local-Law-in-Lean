import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第二条（节选）　本规定适用于本市、县（含县级市，下同）人民政府制定的城市总体规划内中心城区的城市绿化规划、建设、保护和管理。
独立分句的直接适用与事项核对
-/
def check_b64c880e607e_2 : Rule :=
  ⟨none, "本市、县（含县级市，下同）人民政府制定的城市总体规划内中心城区的城市绿化规划、建设、保护和管理", .direct, "本规定", false⟩
theorem rule_b64c880e607e_2 (e : Evidence) :
    review check_b64c880e607e_2 e = expected check_b64c880e607e_2 ↔ applies check_b64c880e607e_2 e :=
  conclusion_iff check_b64c880e607e_2 e
example : tests check_b64c880e607e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
