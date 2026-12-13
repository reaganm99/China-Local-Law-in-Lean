import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第四十四条（节选）　本自治区城市建成区以外的工矿区开展乡村清洁工作，参照本条例执行。
参照执行与事项核对
-/
def check_72bb4eca39cd_44 : Rule :=
  ⟨none, "本自治区城市建成区以外的工矿区开展乡村清洁工作", .byReference, "本条例执行", false⟩
theorem rule_72bb4eca39cd_44 (e : Evidence) :
    review check_72bb4eca39cd_44 e = expected check_72bb4eca39cd_44 ↔ applies check_72bb4eca39cd_44 e :=
  conclusion_iff check_72bb4eca39cd_44 e
example : tests check_72bb4eca39cd_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二条（节选）　本条例适用于平陆运河的保护与管理活动。
直接适用与事项核对
-/
def check_f953ef1d4022_2 : Rule :=
  ⟨none, "平陆运河的保护与管理活动", .direct, "本条例", false⟩
theorem rule_f953ef1d4022_2 (e : Evidence) :
    review check_f953ef1d4022_2 e = expected check_f953ef1d4022_2 ↔ applies check_f953ef1d4022_2 e :=
  conclusion_iff check_f953ef1d4022_2 e
example : tests check_f953ef1d4022_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第九十二条（节选）　自治区、设区的市人民代表大会及其常务委员会作出有关法规性质的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_0c4bde179be1_92 : Rule :=
  ⟨none, "自治区、设区的市人民代表大会及其常务委员会作出有关法规性质的决定", .direct, "本条例的有关规定", true⟩
theorem rule_0c4bde179be1_92 (e : Evidence) :
    review check_0c4bde179be1_92 e = expected check_0c4bde179be1_92 ↔ applies check_0c4bde179be1_92 e :=
  conclusion_iff check_0c4bde179be1_92 e
example : tests check_0c4bde179be1_92 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
