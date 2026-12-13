import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第二条（节选）　在自治区人民代表大会闭会期间，常委会在权限范围内对本自治区国家机关工作人员的决定任免、任免、批准任免、撤职、接受或者批准辞职、推选或者决定代理人选、通过人选等人事任免，适用本办法。
直接适用与事项核对
-/
def check_5b669e38535e_2 : Rule :=
  ⟨none, "在自治区人民代表大会闭会期间，常委会在权限范围内对本自治区国家机关工作人员的决定任免、任免、批准任免、撤职、接受或者批准辞职、推选或者决定代理人选、通过人选等人事任免", .direct, "本办法", false⟩
theorem rule_5b669e38535e_2 (e : Evidence) :
    review check_5b669e38535e_2 e = expected check_5b669e38535e_2 ↔ applies check_5b669e38535e_2 e :=
  conclusion_iff check_5b669e38535e_2 e
example : tests check_5b669e38535e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二条（节选）　本条例适用于本自治区行政区域内的企业。
直接适用与事项核对
-/
def check_b25e711425e5_2 : Rule :=
  ⟨some "本自治区行政区域内", "的企业", .direct, "本条例", false⟩
theorem rule_b25e711425e5_2 (e : Evidence) :
    review check_b25e711425e5_2 e = expected check_b25e711425e5_2 ↔ applies check_b25e711425e5_2 e :=
  conclusion_iff check_b25e711425e5_2 e
example : tests check_b25e711425e5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第十三条（节选）　港澳同胞、台湾同胞、华侨和外国人因举报国家机关和国家工作人员违纪、违法行为而被打击报复的，适用本条例。
直接适用与事项核对
-/
def check_971a5fdc17ba_13 : Rule :=
  ⟨none, "港澳同胞、台湾同胞、华侨和外国人因举报国家机关和国家工作人员违纪、违法行为而被打击报复的", .direct, "本条例", false⟩
theorem rule_971a5fdc17ba_13 (e : Evidence) :
    review check_971a5fdc17ba_13 e = expected check_971a5fdc17ba_13 ↔ applies check_971a5fdc17ba_13 e :=
  conclusion_iff check_971a5fdc17ba_13 e
example : tests check_971a5fdc17ba_13 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第十四条（节选）　公民举报集体经济组织及其工作人员或者其他公民的违纪、违法行为的，对举报人的保护适用本条例。
直接适用与事项核对
-/
def check_971a5fdc17ba_14 : Rule :=
  ⟨none, "公民举报集体经济组织及其工作人员或者其他公民的违纪、违法行为的，对举报人的保护", .direct, "本条例", false⟩
theorem rule_971a5fdc17ba_14 (e : Evidence) :
    review check_971a5fdc17ba_14 e = expected check_971a5fdc17ba_14 ↔ applies check_971a5fdc17ba_14 e :=
  conclusion_iff check_971a5fdc17ba_14 e
example : tests check_971a5fdc17ba_14 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二条（节选）　在北海银滩保护范围内从事岸线、沙滩、海域、林木保护以及开发建设、旅游观光、生产经营等活动，适用本条例。
直接适用与事项核对
-/
def check_a758dd9a3a8e_2 : Rule :=
  ⟨none, "在北海银滩保护范围内从事岸线、沙滩、海域、林木保护以及开发建设、旅游观光、生产经营等活动", .direct, "本条例", false⟩
theorem rule_a758dd9a3a8e_2 (e : Evidence) :
    review check_a758dd9a3a8e_2 e = expected check_a758dd9a3a8e_2 ↔ applies check_a758dd9a3a8e_2 e :=
  conclusion_iff check_a758dd9a3a8e_2 e
example : tests check_a758dd9a3a8e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第二条（节选）　本自治区各级人民代表大会常务委员会讨论、决定本行政区域内的重大事项适用本规定。
直接适用与事项核对
-/
def check_d16c39584e59_2 : Rule :=
  ⟨none, "本自治区各级人民代表大会常务委员会讨论、决定本行政区域内的重大事项", .direct, "本规定", false⟩
theorem rule_d16c39584e59_2 (e : Evidence) :
    review check_d16c39584e59_2 e = expected check_d16c39584e59_2 ↔ applies check_d16c39584e59_2 e :=
  conclusion_iff check_d16c39584e59_2 e
example : tests check_d16c39584e59_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第四十三条（节选）　因农村集体土地承包经营合同引起的土地使用权争议、行政区域边界争议，不适用本条例。
排除适用与事项核对
-/
def check_edea94233596_43 : Rule :=
  ⟨none, "因农村集体土地承包经营合同引起的土地使用权争议、行政区域边界争议", .exclude, "本条例", false⟩
theorem rule_edea94233596_43 (e : Evidence) :
    review check_edea94233596_43 e = expected check_edea94233596_43 ↔ applies check_edea94233596_43 e :=
  conclusion_iff check_edea94233596_43 e
example : tests check_edea94233596_43 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第二条（节选）　在本自治区行政区域内进行工程建设、矿产资源开发、地质遗迹的保护和利用，以及地质灾害的防治等与地质环境有关的活动，适用本条例。
直接适用与事项核对
-/
def check_092116ffa523_2 : Rule :=
  ⟨some "在本自治区行政区域内", "进行工程建设、矿产资源开发、地质遗迹的保护和利用，以及地质灾害的防治等与地质环境有关的活动", .direct, "本条例", false⟩
theorem rule_092116ffa523_2 (e : Evidence) :
    review check_092116ffa523_2 e = expected check_092116ffa523_2 ↔ applies check_092116ffa523_2 e :=
  conclusion_iff check_092116ffa523_2 e
example : tests check_092116ffa523_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二条（节选）　台湾同胞在本自治区行政区域内投资适用本办法。
直接适用与事项核对
-/
def check_60290c8d1d1c_2 : Rule :=
  ⟨none, "台湾同胞在本自治区行政区域内投资", .direct, "本办法", false⟩
theorem rule_60290c8d1d1c_2 (e : Evidence) :
    review check_60290c8d1d1c_2 e = expected check_60290c8d1d1c_2 ↔ applies check_60290c8d1d1c_2 e :=
  conclusion_iff check_60290c8d1d1c_2 e
example : tests check_60290c8d1d1c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二条（节选）　本条例适用于本自治区政府非税收入的征收管理、资金管理、票据管理及监督检查。
直接适用与事项核对
-/
def check_875437753adb_2 : Rule :=
  ⟨none, "本自治区政府非税收入的征收管理、资金管理、票据管理及监督检查", .direct, "本条例", false⟩
theorem rule_875437753adb_2 (e : Evidence) :
    review check_875437753adb_2 e = expected check_875437753adb_2 ↔ applies check_875437753adb_2 e :=
  conclusion_iff check_875437753adb_2 e
example : tests check_875437753adb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二条（节选）　在本自治区行政区域内的和在本自治区行政区域内组织到自治区外的游览、度假、休闲等形式的旅游活动，以及从事旅游促进、旅游资源保护开发、旅游经营服务、旅游监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_568236a136d9_2 : Rule :=
  ⟨some "在本自治区行政区域内", "的和在本自治区行政区域内组织到自治区外的游览、度假、休闲等形式的旅游活动，以及从事旅游促进、旅游资源保护开发、旅游经营服务、旅游监督管理等活动", .direct, "本条例", false⟩
theorem rule_568236a136d9_2 (e : Evidence) :
    review check_568236a136d9_2 e = expected check_568236a136d9_2 ↔ applies check_568236a136d9_2 e :=
  conclusion_iff check_568236a136d9_2 e
example : tests check_568236a136d9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二条（节选）　在本自治区管辖区域内从事无居民海岛的保护、使用及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_33235bf33820_2 : Rule :=
  ⟨none, "在本自治区管辖区域内从事无居民海岛的保护、使用及相关管理活动", .direct, "本条例", false⟩
theorem rule_33235bf33820_2 (e : Evidence) :
    review check_33235bf33820_2 e = expected check_33235bf33820_2 ↔ applies check_33235bf33820_2 e :=
  conclusion_iff check_33235bf33820_2 e
example : tests check_33235bf33820_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第二条（节选）　骑楼街区及其骑楼建筑的保护、管理与利用适用本条例。
直接适用与事项核对
-/
def check_224adb9e9170_2 : Rule :=
  ⟨none, "骑楼街区及其骑楼建筑的保护、管理与利用", .direct, "本条例", false⟩
theorem rule_224adb9e9170_2 (e : Evidence) :
    review check_224adb9e9170_2 e = expected check_224adb9e9170_2 ↔ applies check_224adb9e9170_2 e :=
  conclusion_iff check_224adb9e9170_2 e
example : tests check_224adb9e9170_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第二条（节选）　本条例适用于户籍在本自治区的公民和本自治区行政区域内的所有机关、团体、企业、事业单位。
直接适用与事项核对
-/
def check_50dd268ac7a5_2 : Rule :=
  ⟨none, "户籍在本自治区的公民和本自治区行政区域内的所有机关、团体、企业、事业单位", .direct, "本条例", false⟩
theorem rule_50dd268ac7a5_2 (e : Evidence) :
    review check_50dd268ac7a5_2 e = expected check_50dd268ac7a5_2 ↔ applies check_50dd268ac7a5_2 e :=
  conclusion_iff check_50dd268ac7a5_2 e
example : tests check_50dd268ac7a5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二条（节选）　在本自治区行政区域通航水域和管辖海域内从事水路运输、水路运输辅助业务经营及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_df6a4cf76645_2 : Rule :=
  ⟨none, "在本自治区行政区域通航水域和管辖海域内从事水路运输、水路运输辅助业务经营及其监督管理活动", .direct, "本条例", false⟩
theorem rule_df6a4cf76645_2 (e : Evidence) :
    review check_df6a4cf76645_2 e = expected check_df6a4cf76645_2 ↔ applies check_df6a4cf76645_2 e :=
  conclusion_iff check_df6a4cf76645_2 e
example : tests check_df6a4cf76645_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第三条（节选）　在国家划定由本自治区承担的搜寻救助责任区海域和本自治区行政区域内河水域开展搜寻救助，适用本条例。
直接适用与事项核对
-/
def check_2042e8c3318b_3 : Rule :=
  ⟨none, "在国家划定由本自治区承担的搜寻救助责任区海域和本自治区行政区域内河水域开展搜寻救助", .direct, "本条例", false⟩
theorem rule_2042e8c3318b_3 (e : Evidence) :
    review check_2042e8c3318b_3 e = expected check_2042e8c3318b_3 ↔ applies check_2042e8c3318b_3 e :=
  conclusion_iff check_2042e8c3318b_3 e
example : tests check_2042e8c3318b_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二条（节选）　本自治区行政区域内燃气的规划、建设、经营、使用、设施保护、安全管理，燃气燃烧器具的销售、安装、维修、使用及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_b298f7706940_2 : Rule :=
  ⟨some "本自治区行政区域内", "燃气的规划、建设、经营、使用、设施保护、安全管理，燃气燃烧器具的销售、安装、维修、使用及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_b298f7706940_2 (e : Evidence) :
    review check_b298f7706940_2 e = expected check_b298f7706940_2 ↔ applies check_b298f7706940_2 e :=
  conclusion_iff check_b298f7706940_2 e
example : tests check_b298f7706940_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二条（节选）　专用电信网的建设和保护，不适用本条例。
排除适用与事项核对
-/
def check_26eca55bd551_2 : Rule :=
  ⟨none, "专用电信网的建设和保护", .exclude, "本条例", false⟩
theorem rule_26eca55bd551_2 (e : Evidence) :
    review check_26eca55bd551_2 e = expected check_26eca55bd551_2 ↔ applies check_26eca55bd551_2 e :=
  conclusion_iff check_26eca55bd551_2 e
example : tests check_26eca55bd551_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十九条（节选）　行政执法机关、司法机关办理案件中需要变卖的物品或者折价赔偿的物品的估价，参照本条例执行。
参照执行与事项核对
-/
def check_fb53560c8771_19 : Rule :=
  ⟨none, "行政执法机关、司法机关办理案件中需要变卖的物品或者折价赔偿的物品的估价", .byReference, "本条例执行", false⟩
theorem rule_fb53560c8771_19 (e : Evidence) :
    review check_fb53560c8771_19 e = expected check_fb53560c8771_19 ↔ applies check_fb53560c8771_19 e :=
  conclusion_iff check_fb53560c8771_19 e
example : tests check_fb53560c8771_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三条（节选）　高新区的设立、建设和管理，以及在本自治区行政区域内从事与高新区建设和发展有关的活动，适用本条例。
直接适用与事项核对
-/
def check_11b5f0992d8d_3 : Rule :=
  ⟨none, "高新区的设立、建设和管理，以及在本自治区行政区域内从事与高新区建设和发展有关的活动", .direct, "本条例", false⟩
theorem rule_11b5f0992d8d_3 (e : Evidence) :
    review check_11b5f0992d8d_3 e = expected check_11b5f0992d8d_3 ↔ applies check_11b5f0992d8d_3 e :=
  conclusion_iff check_11b5f0992d8d_3 e
example : tests check_11b5f0992d8d_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
