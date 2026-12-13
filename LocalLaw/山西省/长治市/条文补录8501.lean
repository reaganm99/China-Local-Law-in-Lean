import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第二条（节选）　漳泽湖保护区内规划与建设、保护与修复、监督与管理等相关活动，适用本条例。
直接适用与事项核对
-/
def check_a782ba9ca328_2 : Rule :=
  ⟨none, "漳泽湖保护区内规划与建设、保护与修复、监督与管理等相关活动", .direct, "本条例", false⟩
theorem rule_a782ba9ca328_2 (e : Evidence) :
    review check_a782ba9ca328_2 e = expected check_a782ba9ca328_2 ↔ applies check_a782ba9ca328_2 e :=
  conclusion_iff check_a782ba9ca328_2 e
example : tests check_a782ba9ca328_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第三条（节选）　本条例适用于辛安泉饮用水水源地保护区范围内的水环境、水资源保护以及相关管理活动。
直接适用与事项核对
-/
def check_2d76088cec0c_3 : Rule :=
  ⟨none, "辛安泉饮用水水源地保护区范围内的水环境、水资源保护以及相关管理活动", .direct, "本条例", false⟩
theorem rule_2d76088cec0c_3 (e : Evidence) :
    review check_2d76088cec0c_3 e = expected check_2d76088cec0c_3 ↔ applies check_2d76088cec0c_3 e :=
  conclusion_iff check_2d76088cec0c_3 e
example : tests check_2d76088cec0c_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
