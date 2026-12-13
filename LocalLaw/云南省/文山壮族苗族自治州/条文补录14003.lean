import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第二条（节选）　自治州内城市建成区以外的垃圾、污水、废弃物等的清理、收集、贮存、转运、处理和村容村貌的日常维护等乡村清洁管理活动适用本条例。
直接适用与事项核对
-/
def check_f9aa647760df_2 : Rule :=
  ⟨none, "自治州内城市建成区以外的垃圾、污水、废弃物等的清理、收集、贮存、转运、处理和村容村貌的日常维护等乡村清洁管理活动", .direct, "本条例", false⟩
theorem rule_f9aa647760df_2 (e : Evidence) :
    review check_f9aa647760df_2 e = expected check_f9aa647760df_2 ↔ applies check_f9aa647760df_2 e :=
  conclusion_iff check_f9aa647760df_2 e
example : tests check_f9aa647760df_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
