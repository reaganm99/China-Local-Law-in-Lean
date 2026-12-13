import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第二条（节选）　本条例适用于养马岛岛屿及其周边海域生态环境保护、开发利用和相关管理等活动。
直接适用与事项核对
-/
def check_9f80de44b6b3_2 : Rule :=
  ⟨none, "养马岛岛屿及其周边海域生态环境保护、开发利用和相关管理等活动", .direct, "本条例", false⟩
theorem rule_9f80de44b6b3_2 (e : Evidence) :
    review check_9f80de44b6b3_2 e = expected check_9f80de44b6b3_2 ↔ applies check_9f80de44b6b3_2 e :=
  conclusion_iff check_9f80de44b6b3_2 e
example : tests check_9f80de44b6b3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第二条（节选）　在烟台海域内从事航行、停泊、作业、搜救以及其他与海上交通安全有关的活动，适用本条例。
直接适用与事项核对
-/
def check_f8f28f0c95a6_2 : Rule :=
  ⟨none, "在烟台海域内从事航行、停泊、作业、搜救以及其他与海上交通安全有关的活动", .direct, "本条例", false⟩
theorem rule_f8f28f0c95a6_2 (e : Evidence) :
    review check_f8f28f0c95a6_2 e = expected check_f8f28f0c95a6_2 ↔ applies check_f8f28f0c95a6_2 e :=
  conclusion_iff check_f8f28f0c95a6_2 e
example : tests check_f8f28f0c95a6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第二条（节选）　本条例适用于芝罘岛及其周边海域生态环境保护、开发利用以及相关管理等活动。
直接适用与事项核对
-/
def check_80597f13aeed_2 : Rule :=
  ⟨none, "芝罘岛及其周边海域生态环境保护、开发利用以及相关管理等活动", .direct, "本条例", false⟩
theorem rule_80597f13aeed_2 (e : Evidence) :
    review check_80597f13aeed_2 e = expected check_80597f13aeed_2 ↔ applies check_80597f13aeed_2 e :=
  conclusion_iff check_80597f13aeed_2 e
example : tests check_80597f13aeed_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
