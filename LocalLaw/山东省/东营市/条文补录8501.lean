import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_797c8ad1598d_71 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_797c8ad1598d_71 (e : Evidence) :
    review check_797c8ad1598d_71 e = expected check_797c8ad1598d_71 ↔ applies check_797c8ad1598d_71 e :=
  conclusion_iff check_797c8ad1598d_71 e
example : tests check_797c8ad1598d_71 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二条（节选）　在东营海域内从事航行、停泊、作业、搜救以及其他与海上交通安全相关的活动，适用本条例。
直接适用与事项核对
-/
def check_2e3bed6c48d0_2 : Rule :=
  ⟨none, "在东营海域内从事航行、停泊、作业、搜救以及其他与海上交通安全相关的活动", .direct, "本条例", false⟩
theorem rule_2e3bed6c48d0_2 (e : Evidence) :
    review check_2e3bed6c48d0_2 e = expected check_2e3bed6c48d0_2 ↔ applies check_2e3bed6c48d0_2 e :=
  conclusion_iff check_2e3bed6c48d0_2 e
example : tests check_2e3bed6c48d0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第二条（节选）　本市行政区域和管辖海域内湿地的规划、保护、利用、修复及其监督管理等相关活动，适用本条例。
直接适用与事项核对
-/
def check_68bcc2768834_2 : Rule :=
  ⟨none, "本市行政区域和管辖海域内湿地的规划、保护、利用、修复及其监督管理等相关活动", .direct, "本条例", false⟩
theorem rule_68bcc2768834_2 (e : Evidence) :
    review check_68bcc2768834_2 e = expected check_68bcc2768834_2 ↔ applies check_68bcc2768834_2 e :=
  conclusion_iff check_68bcc2768834_2 e
example : tests check_68bcc2768834_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
