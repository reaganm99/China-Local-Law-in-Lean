import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第五十一条（节选）　1911年以后修建的具有重要历史纪念意义的建筑物、构筑物的保护和利用，参照本条例执行。
参照执行与事项核对
-/
def check_d2cb3a6c9dc7_51 : Rule :=
  ⟨none, "1911年以后修建的具有重要历史纪念意义的建筑物、构筑物的保护和利用", .byReference, "本条例执行", false⟩
theorem rule_d2cb3a6c9dc7_51 (e : Evidence) :
    review check_d2cb3a6c9dc7_51 e = expected check_d2cb3a6c9dc7_51 ↔ applies check_d2cb3a6c9dc7_51 e :=
  conclusion_iff check_d2cb3a6c9dc7_51 e
example : tests check_d2cb3a6c9dc7_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第二条（节选）　陆水流域的水资源管理、水污染防治、水生态保护与修复及监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_4f9ed77475b2_2 : Rule :=
  ⟨none, "陆水流域的水资源管理、水污染防治、水生态保护与修复及监督管理等活动", .direct, "本条例", false⟩
theorem rule_4f9ed77475b2_2 (e : Evidence) :
    review check_4f9ed77475b2_2 e = expected check_4f9ed77475b2_2 ↔ applies check_4f9ed77475b2_2 e :=
  conclusion_iff check_4f9ed77475b2_2 e
example : tests check_4f9ed77475b2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
