import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第五十五条（节选）　依法批准设立的其他教育机构的安全管理工作，参照本条例执行。
参照执行与事项核对
-/
def check_a5c6ea98f137_55 : Rule :=
  ⟨none, "依法批准设立的其他教育机构的安全管理工作", .byReference, "本条例执行", false⟩
theorem rule_a5c6ea98f137_55 (e : Evidence) :
    review check_a5c6ea98f137_55 e = expected check_a5c6ea98f137_55 ↔ applies check_a5c6ea98f137_55 e :=
  conclusion_iff check_a5c6ea98f137_55 e
example : tests check_a5c6ea98f137_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第二条（节选）　列入常务委员会会议议程的地方性法规案需要举行立法听证的，适用本规则。
直接适用与事项核对
-/
def check_a407cbedce81_2 : Rule :=
  ⟨none, "列入常务委员会会议议程的地方性法规案需要举行立法听证的", .direct, "本规则", false⟩
theorem rule_a407cbedce81_2 (e : Evidence) :
    review check_a407cbedce81_2 e = expected check_a407cbedce81_2 ↔ applies check_a407cbedce81_2 e :=
  conclusion_iff check_a407cbedce81_2 e
example : tests check_a407cbedce81_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第二十四条（节选）　兰州市和民族自治地方的人民代表大会及其常务委员会举行立法听证会的可以参照本规则执行。
可选参照与事项核对
-/
def check_a407cbedce81_24 : Rule :=
  ⟨none, "兰州市和民族自治地方的人民代表大会及其常务委员会举行立法听证会的", .optional, "本规则执行", false⟩
theorem rule_a407cbedce81_24 (e : Evidence) :
    review check_a407cbedce81_24 e = expected check_a407cbedce81_24 ↔ applies check_a407cbedce81_24 e :=
  conclusion_iff check_a407cbedce81_24 e
example : tests check_a407cbedce81_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三条（节选）　省人民代表大会会议的准备、召开以及会议期间的相关工作，适用本规则。
直接适用与事项核对
-/
def check_12b985e4e692_3 : Rule :=
  ⟨none, "省人民代表大会会议的准备、召开以及会议期间的相关工作", .direct, "本规则", false⟩
theorem rule_12b985e4e692_3 (e : Evidence) :
    review check_12b985e4e692_3 e = expected check_12b985e4e692_3 ↔ applies check_12b985e4e692_3 e :=
  conclusion_iff check_12b985e4e692_3 e
example : tests check_12b985e4e692_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二条（节选）　兰州白银国家自主创新示范区的规划、建设、服务、管理，适用本条例。
直接适用与事项核对
-/
def check_32685eeb93e6_2 : Rule :=
  ⟨none, "兰州白银国家自主创新示范区的规划、建设、服务、管理", .direct, "本条例", false⟩
theorem rule_32685eeb93e6_2 (e : Evidence) :
    review check_32685eeb93e6_2 e = expected check_32685eeb93e6_2 ↔ applies check_32685eeb93e6_2 e :=
  conclusion_iff check_32685eeb93e6_2 e
example : tests check_32685eeb93e6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十九条（节选）　香港、澳门特别行政区居民在我省的眷属参照本办法执行。
参照执行与事项核对
-/
def check_0bada2df6129_29 : Rule :=
  ⟨none, "香港、澳门特别行政区居民在我省的眷属", .byReference, "本办法执行", false⟩
theorem rule_0bada2df6129_29 (e : Evidence) :
    review check_0bada2df6129_29 e = expected check_0bada2df6129_29 ↔ applies check_0bada2df6129_29 e :=
  conclusion_iff check_0bada2df6129_29 e
example : tests check_0bada2df6129_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第三十五条（节选）　抢险救灾及其他临时性房屋建筑和农民自建低层住宅的建筑活动，不适用本条例。
排除适用与事项核对
-/
def check_e2086a87a87f_35 : Rule :=
  ⟨none, "抢险救灾及其他临时性房屋建筑和农民自建低层住宅的建筑活动", .exclude, "本条例", false⟩
theorem rule_e2086a87a87f_35 (e : Evidence) :
    review check_e2086a87a87f_35 e = expected check_e2086a87a87f_35 ↔ applies check_e2086a87a87f_35 e :=
  conclusion_iff check_e2086a87a87f_35 e
example : tests check_e2086a87a87f_35 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第四条（节选）　本条例适用于本省境内的机关、企业、事业组织，各级科协、社会团体和公民。
直接适用与事项核对
-/
def check_084502eb7457_4 : Rule :=
  ⟨none, "本省境内的机关、企业、事业组织，各级科协、社会团体和公民", .direct, "本条例", false⟩
theorem rule_084502eb7457_4 (e : Evidence) :
    review check_084502eb7457_4 e = expected check_084502eb7457_4 ↔ applies check_084502eb7457_4 e :=
  conclusion_iff check_084502eb7457_4 e
example : tests check_084502eb7457_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第六十三条（节选）　乡（镇）人民代表大会对预算、预算调整、决算的审查监督参照本条例执行。
参照执行与事项核对
-/
def check_82d8b8c1f167_63 : Rule :=
  ⟨none, "乡（镇）人民代表大会对预算、预算调整、决算的审查监督", .byReference, "本条例执行", false⟩
theorem rule_82d8b8c1f167_63 (e : Evidence) :
    review check_82d8b8c1f167_63 e = expected check_82d8b8c1f167_63 ↔ applies check_82d8b8c1f167_63 e :=
  conclusion_iff check_82d8b8c1f167_63 e
example : tests check_82d8b8c1f167_63 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第二条（节选）　麦积山风景名胜区的规划、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_d24f97614274_2 : Rule :=
  ⟨none, "麦积山风景名胜区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_d24f97614274_2 (e : Evidence) :
    review check_d24f97614274_2 e = expected check_d24f97614274_2 ↔ applies check_d24f97614274_2 e :=
  conclusion_iff check_d24f97614274_2 e
example : tests check_d24f97614274_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
