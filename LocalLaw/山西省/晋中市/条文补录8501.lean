import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第二条（节选）　非公共场所且仅供单一家庭安装使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_8d97717d95e4_2 : Rule :=
  ⟨none, "非公共场所且仅供单一家庭安装使用的电梯", .exclude, "本条例", false⟩
theorem rule_8d97717d95e4_2 (e : Evidence) :
    review check_8d97717d95e4_2 e = expected check_8d97717d95e4_2 ↔ applies check_8d97717d95e4_2 e :=
  conclusion_iff check_8d97717d95e4_2 e
example : tests check_8d97717d95e4_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第二条（节选）　本市建成区及县（市、区）人民政府确定范围内餐厨废弃物的产生、收集、运输、处理及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_ec05bfbecb8b_2 : Rule :=
  ⟨none, "本市建成区及县（市、区）人民政府确定范围内餐厨废弃物的产生、收集、运输、处理及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_ec05bfbecb8b_2 (e : Evidence) :
    review check_ec05bfbecb8b_2 e = expected check_ec05bfbecb8b_2 ↔ applies check_ec05bfbecb8b_2 e :=
  conclusion_iff check_ec05bfbecb8b_2 e
example : tests check_ec05bfbecb8b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
