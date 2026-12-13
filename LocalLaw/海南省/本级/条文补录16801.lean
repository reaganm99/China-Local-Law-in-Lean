import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第二条（节选）　本省县级以上人民政府公安机关辅警的职责、招聘、职业保障、监督管理等，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1f63e24732fc_2 : Rule :=
  ⟨none, "本省县级以上人民政府公安机关辅警的职责、招聘、职业保障、监督管理等", .direct, "本条例", false⟩
theorem rule_1f63e24732fc_2 (e : Evidence) :
    review check_1f63e24732fc_2 e = expected check_1f63e24732fc_2 ↔ applies check_1f63e24732fc_2 e :=
  conclusion_iff check_1f63e24732fc_2 e
example : tests check_1f63e24732fc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二条（节选）　在本省从事农作物品种选育、种子生产经营和管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d9e6a14006ed_2 : Rule :=
  ⟨none, "在本省从事农作物品种选育、种子生产经营和管理等活动", .direct, "本条例", false⟩
theorem rule_d9e6a14006ed_2 (e : Evidence) :
    review check_d9e6a14006ed_2 e = expected check_d9e6a14006ed_2 ↔ applies check_d9e6a14006ed_2 e :=
  conclusion_iff check_d9e6a14006ed_2 e
example : tests check_d9e6a14006ed_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二条（节选）　海南省人民代表大会及其常务委员会制定、修改、废止、解释省级地方性法规，海南省人民代表大会常务委员会（以下简称省人大常委会）批准设区的市的地方性法规、民族自治地方的自治条例和单行条例，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f96c7ddec92d_2 : Rule :=
  ⟨none, "海南省人民代表大会及其常务委员会制定、修改、废止、解释省级地方性法规，海南省人民代表大会常务委员会（以下简称省人大常委会）批准设区的市的地方性法规、民族自治地方的自治条例和单行条例，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_f96c7ddec92d_2 (e : Evidence) :
    review check_f96c7ddec92d_2 e = expected check_f96c7ddec92d_2 ↔ applies check_f96c7ddec92d_2 e :=
  conclusion_iff check_f96c7ddec92d_2 e
example : tests check_f96c7ddec92d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第二条（节选）　县级以上人民代表大会及其常务委员会审查批准预算、预算调整和决算，监督预算执行以及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_3becb9c2f46d_2 : Rule :=
  ⟨none, "县级以上人民代表大会及其常务委员会审查批准预算、预算调整和决算，监督预算执行以及相关活动", .direct, "本条例", false⟩
theorem rule_3becb9c2f46d_2 (e : Evidence) :
    review check_3becb9c2f46d_2 e = expected check_3becb9c2f46d_2 ↔ applies check_3becb9c2f46d_2 e :=
  conclusion_iff check_3becb9c2f46d_2 e
example : tests check_3becb9c2f46d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第二条（节选）　本省各级人民代表大会常务委员会进行规范性文件备案审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_df5c3177541b_2 : Rule :=
  ⟨none, "本省各级人民代表大会常务委员会进行规范性文件备案审查", .direct, "本条例", false⟩
theorem rule_df5c3177541b_2 (e : Evidence) :
    review check_df5c3177541b_2 e = expected check_df5c3177541b_2 ↔ applies check_df5c3177541b_2 e :=
  conclusion_iff check_df5c3177541b_2 e
example : tests check_df5c3177541b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第二条（节选）　在本省行政区内的海域持续使用特定海域三个月以上的排他性用海活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_8cd26a304bbc_2 : Rule :=
  ⟨none, "在本省行政区内的海域持续使用特定海域三个月以上的排他性用海活动", .direct, "本办法", false⟩
theorem rule_8cd26a304bbc_2 (e : Evidence) :
    review check_8cd26a304bbc_2 e = expected check_8cd26a304bbc_2 ↔ applies check_8cd26a304bbc_2 e :=
  conclusion_iff check_8cd26a304bbc_2 e
example : tests check_8cd26a304bbc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二条（节选）　本办法适用于本省各级各类职业学校教育和各种形式的职业培训。
独立分句的直接适用与事项核对
-/
def check_467d15cffff0_2 : Rule :=
  ⟨none, "本省各级各类职业学校教育和各种形式的职业培训", .direct, "本办法", false⟩
theorem rule_467d15cffff0_2 (e : Evidence) :
    review check_467d15cffff0_2 e = expected check_467d15cffff0_2 ↔ applies check_467d15cffff0_2 e :=
  conclusion_iff check_467d15cffff0_2 e
example : tests check_467d15cffff0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二条（节选）　本条例适用于本省行政区域内森林火灾的预防和扑救。
独立分句的直接适用与事项核对
-/
def check_e9152350f818_2 : Rule :=
  ⟨some "本省行政区域内", "森林火灾的预防和扑救", .direct, "本条例", false⟩
theorem rule_e9152350f818_2 (e : Evidence) :
    review check_e9152350f818_2 e = expected check_e9152350f818_2 ↔ applies check_e9152350f818_2 e :=
  conclusion_iff check_e9152350f818_2 e
example : tests check_e9152350f818_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第二条（节选）　本省行政区域内院前医疗急救服务及其监督管理适用本规定。
独立分句的直接适用与事项核对
-/
def check_8e86b1c274aa_2 : Rule :=
  ⟨some "本省行政区域内", "院前医疗急救服务及其监督管理", .direct, "本规定", false⟩
theorem rule_8e86b1c274aa_2 (e : Evidence) :
    review check_8e86b1c274aa_2 e = expected check_8e86b1c274aa_2 ↔ applies check_8e86b1c274aa_2 e :=
  conclusion_iff check_8e86b1c274aa_2 e
example : tests check_8e86b1c274aa_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
