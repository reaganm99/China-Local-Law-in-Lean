import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（湖南）自由贸易试验区（以下简称自贸试验区），包括长沙片区、岳阳片区、郴州片区（以下简称片区）以及国务院批准的自贸试验区扩展区。
本地文件明列的适用事项或地域
-/
def check_d2f6b02d9abf_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（湖南）自由贸易试验区（以下简称自贸试验区），包括长沙片区、岳阳片区、郴州片区（以下简称片区）以及国务院批准的自贸试验区扩展区", .direct, "本条例", false⟩
theorem rule_d2f6b02d9abf_2 (e : Evidence) :
    review check_d2f6b02d9abf_2 e = expected check_d2f6b02d9abf_2 ↔ applies check_d2f6b02d9abf_2 e :=
  conclusion_iff check_d2f6b02d9abf_2 e
example : tests check_d2f6b02d9abf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第十四条（节选）　自治县和有少数民族聚居的乡、民族乡、镇的人民代表大会，对于聚居在境内的其他少数民族和汉族代表的选举，适用本细则第十三条的规定。
本地文件明列的适用事项或地域
-/
def check_27397d0c188a_14 : Rule :=
  ⟨none, "自治县和有少数民族聚居的乡、民族乡、镇的人民代表大会，对于聚居在境内的其他少数民族和汉族代表的选举", .direct, "本细则第十三条的规定", false⟩
theorem rule_27397d0c188a_14 (e : Evidence) :
    review check_27397d0c188a_14 e = expected check_27397d0c188a_14 ↔ applies check_27397d0c188a_14 e :=
  conclusion_iff check_27397d0c188a_14 e
example : tests check_27397d0c188a_14 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第五十三条（节选）　邮政企业按照国家规定办理特殊服务业务适用本条例关于邮政普遍服务业务的规定。
本地文件明列的适用事项或地域
-/
def check_02f218506635_53 : Rule :=
  ⟨none, "邮政企业按照国家规定办理特殊服务业务", .direct, "本条例关于邮政普遍服务业务的规定", false⟩
theorem rule_02f218506635_53 (e : Evidence) :
    review check_02f218506635_53 e = expected check_02f218506635_53 ↔ applies check_02f218506635_53 e :=
  conclusion_iff check_02f218506635_53 e
example : tests check_02f218506635_53 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
