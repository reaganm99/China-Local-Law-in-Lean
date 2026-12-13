import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三条（节选）　代表和代表团对本自治区行政区域内各方面工作的建议、批评和意见的提出，有关机关和组织对代表建议、批评和意见的办理，以及对代表建议、批评和意见办理工作进行检查督促，适用本条例。
文内指定范围与直接适用
-/
def check_0dc394c97bb9_3 : Rule :=
  ⟨none, "代表和代表团对本自治区行政区域内各方面工作的建议、批评和意见的提出，有关机关和组织对代表建议、批评和意见的办理，以及对代表建议、批评和意见办理工作进行检查督促", .direct, "本条例", false⟩
theorem rule_0dc394c97bb9_3 (e : Evidence) :
    review check_0dc394c97bb9_3 e = expected check_0dc394c97bb9_3 ↔ applies check_0dc394c97bb9_3 e :=
  conclusion_iff check_0dc394c97bb9_3 e
example : tests check_0dc394c97bb9_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第七十五条（节选）　法律、法规授权的具有管理公共事务职能的组织，适用本条例关于行政机关的规定。
文内指定范围与直接适用
-/
def check_07de1756cc35_75 : Rule :=
  ⟨none, "法律、法规授权的具有管理公共事务职能的组织", .direct, "本条例关于行政机关的规定", false⟩
theorem rule_07de1756cc35_75 (e : Evidence) :
    review check_07de1756cc35_75 e = expected check_07de1756cc35_75 ↔ applies check_07de1756cc35_75 e :=
  conclusion_iff check_07de1756cc35_75 e
example : tests check_07de1756cc35_75 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92c19cf34662
原文节选
第二条（节选）　自治区人民政府和设区的市人民政府制定的规章对违反行政管理秩序的行为设定罚款限额，适用本规定。
文内指定范围与直接适用
-/
def check_94065afd3386_2 : Rule :=
  ⟨none, "自治区人民政府和设区的市人民政府制定的规章对违反行政管理秩序的行为设定罚款限额", .direct, "本规定", false⟩
theorem rule_94065afd3386_2 (e : Evidence) :
    review check_94065afd3386_2 e = expected check_94065afd3386_2 ↔ applies check_94065afd3386_2 e :=
  conclusion_iff check_94065afd3386_2 e
example : tests check_94065afd3386_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
