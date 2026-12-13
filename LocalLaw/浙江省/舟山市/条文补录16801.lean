import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第二条（节选）　本条例适用于国家海洋行政主管部门批准设立的浙江嵊泗马鞍列岛海洋特别保护区、浙江普陀中街山列岛海洋特别保护区（以下统称保护区）的规划、建设、保护、利用和监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_8ea69aa23dd1_2 : Rule :=
  ⟨none, "国家海洋行政主管部门批准设立的浙江嵊泗马鞍列岛海洋特别保护区、浙江普陀中街山列岛海洋特别保护区（以下统称保护区）的规划、建设、保护、利用和监督管理等活动", .direct, "本条例", false⟩
theorem rule_8ea69aa23dd1_2 (e : Evidence) :
    review check_8ea69aa23dd1_2 e = expected check_8ea69aa23dd1_2 ↔ applies check_8ea69aa23dd1_2 e :=
  conclusion_iff check_8ea69aa23dd1_2 e
example : tests check_8ea69aa23dd1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
