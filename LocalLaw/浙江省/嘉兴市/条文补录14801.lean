import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第二条（节选）　市、县（市）中心城区和镇区内机动车停车场的规划、建设、使用和管理活动，适用本条例。
直接适用与事项核对
-/
def check_b6589fee1801_2 : Rule :=
  ⟨none, "市、县（市）中心城区和镇区内机动车停车场的规划、建设、使用和管理活动", .direct, "本条例", false⟩
theorem rule_b6589fee1801_2 (e : Evidence) :
    review check_b6589fee1801_2 e = expected check_b6589fee1801_2 ↔ applies check_b6589fee1801_2 e :=
  conclusion_iff check_b6589fee1801_2 e
example : tests check_b6589fee1801_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
