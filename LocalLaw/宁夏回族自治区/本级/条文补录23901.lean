import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第二条（节选）　在自治区行政区域内因严重暴力刑事案件的被害人或者其近亲属需要给予困难救助的，适用本条例。
本地文件明列的适用事项或地域
-/
def check_9a9de5683408_2 : Rule :=
  ⟨some "在自治区行政区域内", "因严重暴力刑事案件的被害人或者其近亲属需要给予困难救助的", .direct, "本条例", false⟩
theorem rule_9a9de5683408_2 (e : Evidence) :
    review check_9a9de5683408_2 e = expected check_9a9de5683408_2 ↔ applies check_9a9de5683408_2 e :=
  conclusion_iff check_9a9de5683408_2 e
example : tests check_9a9de5683408_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二条（节选）　本条例适用于自治区行政区域内已在运行、暂停使用或者已经交付但尚未通电的电力设施和正在建设的电力设施的保护。
本地文件明列的适用事项或地域
-/
def check_cde6c0e0527e_2 : Rule :=
  ⟨some "自治区行政区域内", "已在运行、暂停使用或者已经交付但尚未通电的电力设施和正在建设的电力设施的保护", .direct, "本条例", false⟩
theorem rule_cde6c0e0527e_2 (e : Evidence) :
    review check_cde6c0e0527e_2 e = expected check_cde6c0e0527e_2 ↔ applies check_cde6c0e0527e_2 e :=
  conclusion_iff check_cde6c0e0527e_2 e
example : tests check_cde6c0e0527e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第二条（节选）　自治区行政区域内突发事件的预防与应急准备、信息报告与监测预警、应急处置与救援、事后恢复与重建等应对活动，适用本条例。
本地文件明列的适用事项或地域
-/
def check_92ca26063da8_2 : Rule :=
  ⟨some "自治区行政区域内", "突发事件的预防与应急准备、信息报告与监测预警、应急处置与救援、事后恢复与重建等应对活动", .direct, "本条例", false⟩
theorem rule_92ca26063da8_2 (e : Evidence) :
    review check_92ca26063da8_2 e = expected check_92ca26063da8_2 ↔ applies check_92ca26063da8_2 e :=
  conclusion_iff check_92ca26063da8_2 e
example : tests check_92ca26063da8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第二条（节选）　县级以上人民政府财政部门对国家机关、企业事业单位、社会团体，以及其他组织和个人（以下统称被监督对象）涉及财政、财务和会计等事项实施的核查、监控和处理等活动，适用本条例。
本地文件明列的适用事项或地域
-/
def check_19302e142b0f_2 : Rule :=
  ⟨none, "县级以上人民政府财政部门对国家机关、企业事业单位、社会团体，以及其他组织和个人（以下统称被监督对象）涉及财政、财务和会计等事项实施的核查、监控和处理等活动", .direct, "本条例", false⟩
theorem rule_19302e142b0f_2 (e : Evidence) :
    review check_19302e142b0f_2 e = expected check_19302e142b0f_2 ↔ applies check_19302e142b0f_2 e :=
  conclusion_iff check_19302e142b0f_2 e
example : tests check_19302e142b0f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十八条（节选）　本条例第十六条第一款、第十七条第一款、第三款、第十九条、第二十条、第二十一条第一项、第二项、第三项、第二十二条的规定，适用于快递企业。
本地文件明列的适用事项或地域
-/
def check_4014c059d9c5_28 : Rule :=
  ⟨none, "快递企业", .direct, "本条例第十六条第一款、第十七条第一款、第三款、第十九条、第二十条、第二十一条第一项、第二项、第三项、第二十二条的规定", false⟩
theorem rule_4014c059d9c5_28 (e : Evidence) :
    review check_4014c059d9c5_28 e = expected check_4014c059d9c5_28 ↔ applies check_4014c059d9c5_28 e :=
  conclusion_iff check_4014c059d9c5_28 e
example : tests check_4014c059d9c5_28 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
