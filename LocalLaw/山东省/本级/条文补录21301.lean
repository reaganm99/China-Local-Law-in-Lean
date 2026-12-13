import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山东省地方政府规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128908b9d4728
原文节选
第二条（节选）　地方政府规章对违反行政管理秩序的行为设定罚款限额，适用本规定。
文内指定范围与直接适用
-/
def check_a53c3bfb2ccf_2 : Rule :=
  ⟨none, "地方政府规章对违反行政管理秩序的行为设定罚款限额", .direct, "本规定", false⟩
theorem rule_a53c3bfb2ccf_2 (e : Evidence) :
    review check_a53c3bfb2ccf_2 e = expected check_a53c3bfb2ccf_2 ↔ applies check_a53c3bfb2ccf_2 e :=
  conclusion_iff check_a53c3bfb2ccf_2 e
example : tests check_a53c3bfb2ccf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第六十三条（节选）　油料、食用植物油的安全保障工作参照适用本条例。
文内指定范围与参照适用
-/
def check_3d89f5a2f877_63 : Rule :=
  ⟨none, "油料、食用植物油的安全保障工作", .byReference, "本条例", false⟩
theorem rule_3d89f5a2f877_63 (e : Evidence) :
    review check_3d89f5a2f877_63 e = expected check_3d89f5a2f877_63 ↔ applies check_3d89f5a2f877_63 e :=
  conclusion_iff check_3d89f5a2f877_63 e
example : tests check_3d89f5a2f877_63 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
