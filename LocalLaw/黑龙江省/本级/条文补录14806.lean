import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第三条（节选）　本条例适用于农村合作经济组织与承包者之间订立的农业、林业、牧业、副业、渔业、工业、商业、交通运输业、建筑业、服务业等承包合同。
直接适用与事项核对
-/
def check_0df572eb6a0a_3 : Rule :=
  ⟨none, "农村合作经济组织与承包者之间订立的农业、林业、牧业、副业、渔业、工业、商业、交通运输业、建筑业、服务业等承包合同", .direct, "本条例", false⟩
theorem rule_0df572eb6a0a_3 (e : Evidence) :
    review check_0df572eb6a0a_3 e = expected check_0df572eb6a0a_3 ↔ applies check_0df572eb6a0a_3 e :=
  conclusion_iff check_0df572eb6a0a_3 e
example : tests check_0df572eb6a0a_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第二条（节选）　台湾同胞在本省境内的投资适用本条例。
直接适用与事项核对
-/
def check_8c060a090c18_2 : Rule :=
  ⟨none, "台湾同胞在本省境内的投资", .direct, "本条例", false⟩
theorem rule_8c060a090c18_2 (e : Evidence) :
    review check_8c060a090c18_2 e = expected check_8c060a090c18_2 ↔ applies check_8c060a090c18_2 e :=
  conclusion_iff check_8c060a090c18_2 e
example : tests check_8c060a090c18_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二条（节选）　本条例适用于我省各级各类学校和其他教育机构中专门从事教育教学工作的教师和具备教师资格、担负教育教学工作的管理人员或者其他专业技术人员。
直接适用与事项核对
-/
def check_34ed1c097421_2 : Rule :=
  ⟨none, "我省各级各类学校和其他教育机构中专门从事教育教学工作的教师和具备教师资格、担负教育教学工作的管理人员或者其他专业技术人员", .direct, "本条例", false⟩
theorem rule_34ed1c097421_2 (e : Evidence) :
    review check_34ed1c097421_2 e = expected check_34ed1c097421_2 ↔ applies check_34ed1c097421_2 e :=
  conclusion_iff check_34ed1c097421_2 e
example : tests check_34ed1c097421_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第二条（节选）　本条例适用于本省一切从事技术交易活动的公民、法人和其他组织。
直接适用与事项核对
-/
def check_67b1e7f64844_2 : Rule :=
  ⟨none, "本省一切从事技术交易活动的公民、法人和其他组织", .direct, "本条例", false⟩
theorem rule_67b1e7f64844_2 (e : Evidence) :
    review check_67b1e7f64844_2 e = expected check_67b1e7f64844_2 ↔ applies check_67b1e7f64844_2 e :=
  conclusion_iff check_67b1e7f64844_2 e
example : tests check_67b1e7f64844_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
