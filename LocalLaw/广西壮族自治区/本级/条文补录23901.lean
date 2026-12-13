import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二条（节选）　本条例适用于本自治区行政区域内家庭暴力的预防、处置和受害人救助等相关活动。
本地文件明列的适用事项或地域
-/
def check_4857007dc93b_2 : Rule :=
  ⟨some "本自治区行政区域内", "家庭暴力的预防、处置和受害人救助等相关活动", .direct, "本条例", false⟩
theorem rule_4857007dc93b_2 (e : Evidence) :
    review check_4857007dc93b_2 e = expected check_4857007dc93b_2 ↔ applies check_4857007dc93b_2 e :=
  conclusion_iff check_4857007dc93b_2 e
example : tests check_4857007dc93b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十七条（节选）　自治区、自治县和有少数民族聚居的乡、民族乡、镇的人民代表大会，对于聚居在境内的其他少数民族和汉族代表的选举，适用本实施细则第十六条的规定。
本地文件明列的适用事项或地域
-/
def check_d618a471594d_17 : Rule :=
  ⟨none, "自治区、自治县和有少数民族聚居的乡、民族乡、镇的人民代表大会，对于聚居在境内的其他少数民族和汉族代表的选举", .direct, "本实施细则第十六条的规定", false⟩
theorem rule_d618a471594d_17 (e : Evidence) :
    review check_d618a471594d_17 e = expected check_d618a471594d_17 ↔ applies check_d618a471594d_17 e :=
  conclusion_iff check_d618a471594d_17 e
example : tests check_d618a471594d_17 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二条（节选）　本办法适用于本自治区行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动。
本地文件明列的适用事项或地域
-/
def check_1f21668d2bba_2 : Rule :=
  ⟨some "本自治区行政区域内", "突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动", .direct, "本办法", false⟩
theorem rule_1f21668d2bba_2 (e : Evidence) :
    review check_1f21668d2bba_2 e = expected check_1f21668d2bba_2 ↔ applies check_1f21668d2bba_2 e :=
  conclusion_iff check_1f21668d2bba_2 e
example : tests check_1f21668d2bba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十五条（节选）　本条例第十五条第一款、第十六条、第二十一条的规定，适用于快递企业。
本地文件明列的适用事项或地域
-/
def check_395b168e7eb3_35 : Rule :=
  ⟨none, "快递企业", .direct, "本条例第十五条第一款、第十六条、第二十一条的规定", false⟩
theorem rule_395b168e7eb3_35 (e : Evidence) :
    review check_395b168e7eb3_35 e = expected check_395b168e7eb3_35 ↔ applies check_395b168e7eb3_35 e :=
  conclusion_iff check_395b168e7eb3_35 e
example : tests check_395b168e7eb3_35 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二条（节选）　本条例适用于经国家批准设立的海峡两岸（广西玉林）农业合作试验区（以下简称农业合作试验区）。
本地文件明列的适用事项或地域
-/
def check_f121466f2ac8_2 : Rule :=
  ⟨none, "经国家批准设立的海峡两岸（广西玉林）农业合作试验区（以下简称农业合作试验区）", .direct, "本条例", false⟩
theorem rule_f121466f2ac8_2 (e : Evidence) :
    review check_f121466f2ac8_2 e = expected check_f121466f2ac8_2 ↔ applies check_f121466f2ac8_2 e :=
  conclusion_iff check_f121466f2ac8_2 e
example : tests check_f121466f2ac8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
