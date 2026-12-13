import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第二条（节选）　本市行政区域内机动车和非机动车停车设施规划、建设、使用和停车行为管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_03b784ddc9c4_2 : Rule :=
  ⟨some "本市行政区域内", "机动车和非机动车停车设施规划、建设、使用和停车行为管理", .direct, "本条例", false⟩
theorem rule_03b784ddc9c4_2 (e : Evidence) :
    review check_03b784ddc9c4_2 e = expected check_03b784ddc9c4_2 ↔ applies check_03b784ddc9c4_2 e :=
  conclusion_iff check_03b784ddc9c4_2 e
example : tests check_03b784ddc9c4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
