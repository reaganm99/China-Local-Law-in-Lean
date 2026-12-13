import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第六十八条（节选）　业主自行管理的住宅物业的管理活动可以参照本条例执行。
可选参照与事项核对
-/
def check_a557d4ea7abe_68 : Rule :=
  ⟨none, "业主自行管理的住宅物业的管理活动", .optional, "本条例执行", false⟩
theorem rule_a557d4ea7abe_68 (e : Evidence) :
    review check_a557d4ea7abe_68 e = expected check_a557d4ea7abe_68 ↔ applies check_a557d4ea7abe_68 e :=
  conclusion_iff check_a557d4ea7abe_68 e
example : tests check_a557d4ea7abe_68 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第二条（节选）　吉安武功山景区的规划与管理、保护与利用、协同与合作等活动，适用本条例。
直接适用与事项核对
-/
def check_1c5f80e3536d_2 : Rule :=
  ⟨none, "吉安武功山景区的规划与管理、保护与利用、协同与合作等活动", .direct, "本条例", false⟩
theorem rule_1c5f80e3536d_2 (e : Evidence) :
    review check_1c5f80e3536d_2 e = expected check_1c5f80e3536d_2 ↔ applies check_1c5f80e3536d_2 e :=
  conclusion_iff check_1c5f80e3536d_2 e
example : tests check_1c5f80e3536d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
