import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第二条（节选）　本市城市（含建制镇）规划区内市政设施的规划、建设、养护、维修及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_c13323a40263_2 : Rule :=
  ⟨none, "本市城市（含建制镇）规划区内市政设施的规划、建设、养护、维修及相关管理活动", .direct, "本条例", false⟩
theorem rule_c13323a40263_2 (e : Evidence) :
    review check_c13323a40263_2 e = expected check_c13323a40263_2 ↔ applies check_c13323a40263_2 e :=
  conclusion_iff check_c13323a40263_2 e
example : tests check_c13323a40263_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
