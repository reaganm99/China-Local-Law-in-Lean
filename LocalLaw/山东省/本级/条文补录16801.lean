import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二条（节选）　省人民代表大会各专门委员会和省人民代表大会常务委员会工作机构举行立法听证会，听取有关方面对拟提请或者提请省人民代表大会常务委员会会议审议的地方性法规案的意见，适用本规定。
独立分句的直接适用与事项核对
-/
def check_a853768c455c_2 : Rule :=
  ⟨none, "省人民代表大会各专门委员会和省人民代表大会常务委员会工作机构举行立法听证会，听取有关方面对拟提请或者提请省人民代表大会常务委员会会议审议的地方性法规案的意见", .direct, "本规定", false⟩
theorem rule_a853768c455c_2 (e : Evidence) :
    review check_a853768c455c_2 e = expected check_a853768c455c_2 ↔ applies check_a853768c455c_2 e :=
  conclusion_iff check_a853768c455c_2 e
example : tests check_a853768c455c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第二十一条（节选）　本实施细则不适用于出国探亲。
独立分句的排除适用与事项核对
-/
def check_fab5dfd5c1aa_21 : Rule :=
  ⟨none, "出国探亲", .exclude, "本实施细则", false⟩
theorem rule_fab5dfd5c1aa_21 (e : Evidence) :
    review check_fab5dfd5c1aa_21 e = expected check_fab5dfd5c1aa_21 ↔ applies check_fab5dfd5c1aa_21 e :=
  conclusion_iff check_fab5dfd5c1aa_21 e
example : tests check_fab5dfd5c1aa_21 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二条（节选）　本省行政区域内固体废物污染的防治及其监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_0655d78b77ae_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染的防治及其监督管理", .direct, "本条例", false⟩
theorem rule_0655d78b77ae_2 (e : Evidence) :
    review check_0655d78b77ae_2 e = expected check_0655d78b77ae_2 ↔ applies check_0655d78b77ae_2 e :=
  conclusion_iff check_0655d78b77ae_2 e
example : tests check_0655d78b77ae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改和废止地方性法规，省人民代表大会常务委员会批准本省设区的市的地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_0a3ad8d73c99_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改和废止地方性法规，省人民代表大会常务委员会批准本省设区的市的地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_0a3ad8d73c99_2 (e : Evidence) :
    review check_0a3ad8d73c99_2 e = expected check_0a3ad8d73c99_2 ↔ applies check_0a3ad8d73c99_2 e :=
  conclusion_iff check_0a3ad8d73c99_2 e
example : tests check_0a3ad8d73c99_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第二条（节选）　自然人、法人和其他组织在本省行政区域内从事技术开发、技术转让、技术咨询、技术服务、技术经纪等技术交易活动（以下统称技术交易活动），适用本条例。
独立分句的直接适用与事项核对
-/
def check_65ecae6791f3_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本省行政区域内从事技术开发、技术转让、技术咨询、技术服务、技术经纪等技术交易活动（以下统称技术交易活动）", .direct, "本条例", false⟩
theorem rule_65ecae6791f3_2 (e : Evidence) :
    review check_65ecae6791f3_2 e = expected check_65ecae6791f3_2 ↔ applies check_65ecae6791f3_2 e :=
  conclusion_iff check_65ecae6791f3_2 e
example : tests check_65ecae6791f3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第二条（节选）　本省行政区域内机动车排气污染的防治，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8020718a9deb_2 : Rule :=
  ⟨some "本省行政区域内", "机动车排气污染的防治", .direct, "本条例", false⟩
theorem rule_8020718a9deb_2 (e : Evidence) :
    review check_8020718a9deb_2 e = expected check_8020718a9deb_2 ↔ applies check_8020718a9deb_2 e :=
  conclusion_iff check_8020718a9deb_2 e
example : tests check_8020718a9deb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第二条（节选）　本条例适用于本省海域内停泊、航行和作业的各类船舶的边防治安管理。
独立分句的直接适用与事项核对
-/
def check_a3551adf0959_2 : Rule :=
  ⟨none, "本省海域内停泊、航行和作业的各类船舶的边防治安管理", .direct, "本条例", false⟩
theorem rule_a3551adf0959_2 (e : Evidence) :
    review check_a3551adf0959_2 e = expected check_a3551adf0959_2 ↔ applies check_a3551adf0959_2 e :=
  conclusion_iff check_a3551adf0959_2 e
example : tests check_a3551adf0959_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二条（节选）　在本省管辖海域和国家划定由本省负责的海上搜寻救助责任区域内，从事海上搜寻救助以及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b778c354ebb3_2 : Rule :=
  ⟨none, "在本省管辖海域和国家划定由本省负责的海上搜寻救助责任区域内，从事海上搜寻救助以及相关活动", .direct, "本条例", false⟩
theorem rule_b778c354ebb3_2 (e : Evidence) :
    review check_b778c354ebb3_2 e = expected check_b778c354ebb3_2 ↔ applies check_b778c354ebb3_2 e :=
  conclusion_iff check_b778c354ebb3_2 e
example : tests check_b778c354ebb3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第二条（节选）　本省行政区域内生物多样性的保护、利用、管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_94236d90bf1d_2 : Rule :=
  ⟨some "本省行政区域内", "生物多样性的保护、利用、管理等活动", .direct, "本条例", false⟩
theorem rule_94236d90bf1d_2 (e : Evidence) :
    review check_94236d90bf1d_2 e = expected check_94236d90bf1d_2 ↔ applies check_94236d90bf1d_2 e :=
  conclusion_iff check_94236d90bf1d_2 e
example : tests check_94236d90bf1d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第二条（节选）　在长岛海洋生态文明综合试验区（以下简称长岛试验区）内从事规划建设、生态修复与培育、污染防治以及其他与海洋生态保护有关的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_14f0b1457cd0_2 : Rule :=
  ⟨none, "在长岛海洋生态文明综合试验区（以下简称长岛试验区）内从事规划建设、生态修复与培育、污染防治以及其他与海洋生态保护有关的活动", .direct, "本条例", false⟩
theorem rule_14f0b1457cd0_2 (e : Evidence) :
    review check_14f0b1457cd0_2 e = expected check_14f0b1457cd0_2 ↔ applies check_14f0b1457cd0_2 e :=
  conclusion_iff check_14f0b1457cd0_2 e
example : tests check_14f0b1457cd0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二条（节选）　本条例适用于青岛前湾保税港区（以下简称保税港区）的管理、开发、建设和经营活动。
独立分句的直接适用与事项核对
-/
def check_39e54b726faf_2 : Rule :=
  ⟨none, "青岛前湾保税港区（以下简称保税港区）的管理、开发、建设和经营活动", .direct, "本条例", false⟩
theorem rule_39e54b726faf_2 (e : Evidence) :
    review check_39e54b726faf_2 e = expected check_39e54b726faf_2 ↔ applies check_39e54b726faf_2 e :=
  conclusion_iff check_39e54b726faf_2 e
example : tests check_39e54b726faf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二条（节选）　本条例适用于国务院批准的青岛西海岸新区（以下简称西海岸新区）陆域和海域范围。
独立分句的直接适用与事项核对
-/
def check_6408202c07ad_2 : Rule :=
  ⟨none, "国务院批准的青岛西海岸新区（以下简称西海岸新区）陆域和海域范围", .direct, "本条例", false⟩
theorem rule_6408202c07ad_2 (e : Evidence) :
    review check_6408202c07ad_2 e = expected check_6408202c07ad_2 ↔ applies check_6408202c07ad_2 e :=
  conclusion_iff check_6408202c07ad_2 e
example : tests check_6408202c07ad_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
