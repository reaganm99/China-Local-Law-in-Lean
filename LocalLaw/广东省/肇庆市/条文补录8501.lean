import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域的生活垃圾分类投放、收集、运输、处理及监督管理等活动。
直接适用与事项核对
-/
def check_6b16d6615c3e_2 : Rule :=
  ⟨none, "本市实行城市化管理区域的生活垃圾分类投放、收集、运输、处理及监督管理等活动", .direct, "本条例", false⟩
theorem rule_6b16d6615c3e_2 (e : Evidence) :
    review check_6b16d6615c3e_2 e = expected check_6b16d6615c3e_2 ↔ applies check_6b16d6615c3e_2 e :=
  conclusion_iff check_6b16d6615c3e_2 e
example : tests check_6b16d6615c3e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第四十三条（节选）　肇庆高新技术开发区、肇庆新区、粤桂合作特别试验区（肇庆）等开发区、工业园区的文明行为促进工作，适用本条例。
直接适用与事项核对
-/
def check_72aa8655c830_43 : Rule :=
  ⟨none, "肇庆高新技术开发区、肇庆新区、粤桂合作特别试验区（肇庆）等开发区、工业园区的文明行为促进工作", .direct, "本条例", false⟩
theorem rule_72aa8655c830_43 (e : Evidence) :
    review check_72aa8655c830_43 e = expected check_72aa8655c830_43 ↔ applies check_72aa8655c830_43 e :=
  conclusion_iff check_72aa8655c830_43 e
example : tests check_72aa8655c830_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四十八条（节选）　肇庆高新区的暴雨灾害防御工作参照本条例执行。
参照执行与事项核对
-/
def check_05738ec084b0_48 : Rule :=
  ⟨none, "肇庆高新区的暴雨灾害防御工作", .byReference, "本条例执行", false⟩
theorem rule_05738ec084b0_48 (e : Evidence) :
    review check_05738ec084b0_48 e = expected check_05738ec084b0_48 ↔ applies check_05738ec084b0_48 e :=
  conclusion_iff check_05738ec084b0_48 e
example : tests check_05738ec084b0_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第五十二条（节选）　肇庆高新区的燃气管理工作参照本条例执行。
参照执行与事项核对
-/
def check_bffdb70d1a41_52 : Rule :=
  ⟨none, "肇庆高新区的燃气管理工作", .byReference, "本条例执行", false⟩
theorem rule_bffdb70d1a41_52 (e : Evidence) :
    review check_bffdb70d1a41_52 e = expected check_bffdb70d1a41_52 ↔ applies check_bffdb70d1a41_52 e :=
  conclusion_iff check_bffdb70d1a41_52 e
example : tests check_bffdb70d1a41_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
