import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二条（节选）　自治区人大常委会在权限范围内对自治区国家机关工作人员的任免、决定任免、批准任免、撤职、撤换、接受或者批准辞职、推选或者决定代理人选、通过人选等人事任免，补选全国人民代表大会出缺的代表和罢免个别代表，适用本办法。
直接适用与事项核对
-/
def check_6075cdd2f89f_2 : Rule :=
  ⟨none, "自治区人大常委会在权限范围内对自治区国家机关工作人员的任免、决定任免、批准任免、撤职、撤换、接受或者批准辞职、推选或者决定代理人选、通过人选等人事任免，补选全国人民代表大会出缺的代表和罢免个别代表", .direct, "本办法", false⟩
theorem rule_6075cdd2f89f_2 (e : Evidence) :
    review check_6075cdd2f89f_2 e = expected check_6075cdd2f89f_2 ↔ applies check_6075cdd2f89f_2 e :=
  conclusion_iff check_6075cdd2f89f_2 e
example : tests check_6075cdd2f89f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二十六条（节选）　自治区辖市、县（区）人大常委会的人事任免工作可以参照本办法执行。
可选参照与事项核对
-/
def check_6075cdd2f89f_26 : Rule :=
  ⟨none, "自治区辖市、县（区）人大常委会的人事任免工作", .optional, "本办法执行", false⟩
theorem rule_6075cdd2f89f_26 (e : Evidence) :
    review check_6075cdd2f89f_26 e = expected check_6075cdd2f89f_26 ↔ applies check_6075cdd2f89f_26 e :=
  conclusion_iff check_6075cdd2f89f_26 e
example : tests check_6075cdd2f89f_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第十八条（节选）　拉萨市、县（市）人民代表大会常务委员会的执法检查工作可参照本规定执行。
可选参照与事项核对
-/
def check_f30a440b444a_18 : Rule :=
  ⟨none, "拉萨市、县（市）人民代表大会常务委员会的执法检查工作", .optional, "本规定执行", false⟩
theorem rule_f30a440b444a_18 (e : Evidence) :
    review check_f30a440b444a_18 e = expected check_f30a440b444a_18 ↔ applies check_f30a440b444a_18 e :=
  conclusion_iff check_f30a440b444a_18 e
example : tests check_f30a440b444a_18 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第二条（节选）　自治区促进中小企业发展工作适用本条例。
直接适用与事项核对
-/
def check_f0133d5db50e_2 : Rule :=
  ⟨none, "自治区促进中小企业发展工作", .direct, "本条例", false⟩
theorem rule_f0133d5db50e_2 (e : Evidence) :
    review check_f0133d5db50e_2 e = expected check_f0133d5db50e_2 ↔ applies check_f0133d5db50e_2 e :=
  conclusion_iff check_f0133d5db50e_2 e
example : tests check_f0133d5db50e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第三十六条（节选）　西藏出入境边防检查总站辅警参照本条例执行。
参照执行与事项核对
-/
def check_07d966e92372_36 : Rule :=
  ⟨none, "西藏出入境边防检查总站辅警", .byReference, "本条例执行", false⟩
theorem rule_07d966e92372_36 (e : Evidence) :
    review check_07d966e92372_36 e = expected check_07d966e92372_36 ↔ applies check_07d966e92372_36 e :=
  conclusion_iff check_07d966e92372_36 e
example : tests check_07d966e92372_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第二条（节选）　自治区管辖公路的规划、建设、养护、使用，以及公路用地、公路附属设施和公路建筑控制区的管理适用本条例。
直接适用与事项核对
-/
def check_e82a8b2dd0b1_2 : Rule :=
  ⟨none, "自治区管辖公路的规划、建设、养护、使用，以及公路用地、公路附属设施和公路建筑控制区的管理", .direct, "本条例", false⟩
theorem rule_e82a8b2dd0b1_2 (e : Evidence) :
    review check_e82a8b2dd0b1_2 e = expected check_e82a8b2dd0b1_2 ↔ applies check_e82a8b2dd0b1_2 e :=
  conclusion_iff check_e82a8b2dd0b1_2 e
example : tests check_e82a8b2dd0b1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第五十一条（节选）　在诉讼活动之外，司法鉴定机构和司法鉴定人依法开展相关鉴定活动的，参照本条例规定执行。
参照执行与事项核对
-/
def check_81acc089d611_51 : Rule :=
  ⟨none, "在诉讼活动之外，司法鉴定机构和司法鉴定人依法开展相关鉴定活动的", .byReference, "本条例规定执行", false⟩
theorem rule_81acc089d611_51 (e : Evidence) :
    review check_81acc089d611_51 e = expected check_81acc089d611_51 ↔ applies check_81acc089d611_51 e :=
  conclusion_iff check_81acc089d611_51 e
example : tests check_81acc089d611_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第二十二条（节选）　自治区人民代表大会常务委员会对各地区中级人民法院、人民检察院分院的监督，适用本条例。
直接适用与事项核对
-/
def check_89497bbd3ef3_22 : Rule :=
  ⟨none, "自治区人民代表大会常务委员会对各地区中级人民法院、人民检察院分院的监督", .direct, "本条例", false⟩
theorem rule_89497bbd3ef3_22 (e : Evidence) :
    review check_89497bbd3ef3_22 e = expected check_89497bbd3ef3_22 ↔ applies check_89497bbd3ef3_22 e :=
  conclusion_iff check_89497bbd3ef3_22 e
example : tests check_89497bbd3ef3_22 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第二条（节选）　本办法适用于本自治区内隶属本自治区的各级各类学校和其他教育机构中专门从事教育教学工作的教师。
直接适用与事项核对
-/
def check_6ebbc5830e5a_2 : Rule :=
  ⟨none, "本自治区内隶属本自治区的各级各类学校和其他教育机构中专门从事教育教学工作的教师", .direct, "本办法", false⟩
theorem rule_6ebbc5830e5a_2 (e : Evidence) :
    review check_6ebbc5830e5a_2 e = expected check_6ebbc5830e5a_2 ↔ applies check_6ebbc5830e5a_2 e :=
  conclusion_iff check_6ebbc5830e5a_2 e
example : tests check_6ebbc5830e5a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第二条（节选）　自治区行政区域内从事或者涉及生态保护相关活动，适用本办法；
直接适用与事项核对
-/
def check_ded72bf6e466_2 : Rule :=
  ⟨some "自治区行政区域内", "从事或者涉及生态保护相关活动", .direct, "本办法", false⟩
theorem rule_ded72bf6e466_2 (e : Evidence) :
    review check_ded72bf6e466_2 e = expected check_ded72bf6e466_2 ↔ applies check_ded72bf6e466_2 e :=
  conclusion_iff check_ded72bf6e466_2 e
example : tests check_ded72bf6e466_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第三条（节选）　本条例适用于在布达拉宫文化遗产的保护范围和建设控制地带内进行的保护管理、基本建设、生产生活、宗教、文化活动、参观游览、科学研究、经营服务等活动。
直接适用与事项核对
-/
def check_bc75d3aab00d_3 : Rule :=
  ⟨none, "在布达拉宫文化遗产的保护范围和建设控制地带内进行的保护管理、基本建设、生产生活、宗教、文化活动、参观游览、科学研究、经营服务等活动", .direct, "本条例", false⟩
theorem rule_bc75d3aab00d_3 (e : Evidence) :
    review check_bc75d3aab00d_3 e = expected check_bc75d3aab00d_3 ↔ applies check_bc75d3aab00d_3 e :=
  conclusion_iff check_bc75d3aab00d_3 e
example : tests check_bc75d3aab00d_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第五十条（节选）　军用房屋、抢险救灾及其他临时性房屋建筑和农牧民自建低层住宅的建筑活动，不适用本条例。
排除适用与事项核对
-/
def check_06ac4c5cfcec_50 : Rule :=
  ⟨none, "军用房屋、抢险救灾及其他临时性房屋建筑和农牧民自建低层住宅的建筑活动", .exclude, "本条例", false⟩
theorem rule_06ac4c5cfcec_50 (e : Evidence) :
    review check_06ac4c5cfcec_50 e = expected check_06ac4c5cfcec_50 ↔ applies check_06ac4c5cfcec_50 e :=
  conclusion_iff check_06ac4c5cfcec_50 e
example : tests check_06ac4c5cfcec_50 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第五十七条（节选）　抢险救灾和农牧民自建低层住宅的安全生产管理，不适用本条例。
排除适用与事项核对
-/
def check_0fc350cb0dbe_57 : Rule :=
  ⟨none, "抢险救灾和农牧民自建低层住宅的安全生产管理", .exclude, "本条例", false⟩
theorem rule_0fc350cb0dbe_57 (e : Evidence) :
    review check_0fc350cb0dbe_57 e = expected check_0fc350cb0dbe_57 ↔ applies check_0fc350cb0dbe_57 e :=
  conclusion_iff check_0fc350cb0dbe_57 e
example : tests check_0fc350cb0dbe_57 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第二条（节选）　凡在本自治区行政区域内见义勇为的，适用本条例。
直接适用与事项核对
-/
def check_9964549933cd_2 : Rule :=
  ⟨some "凡在本自治区行政区域内", "见义勇为的", .direct, "本条例", false⟩
theorem rule_9964549933cd_2 (e : Evidence) :
    review check_9964549933cd_2 e = expected check_9964549933cd_2 ↔ applies check_9964549933cd_2 e :=
  conclusion_iff check_9964549933cd_2 e
example : tests check_9964549933cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二条（节选）　本条例适用于本行政区域内的邮电通信建设和管理。
直接适用与事项核对
-/
def check_c351da1cef2c_2 : Rule :=
  ⟨none, "本行政区域内的邮电通信建设和管理", .direct, "本条例", false⟩
theorem rule_c351da1cef2c_2 (e : Evidence) :
    review check_c351da1cef2c_2 e = expected check_c351da1cef2c_2 ↔ applies check_c351da1cef2c_2 e :=
  conclusion_iff check_c351da1cef2c_2 e
example : tests check_c351da1cef2c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第五十条（节选）　乡（镇）人民代表大会审查和批准本级人民政府编制或者由上一级人民政府代编的本级预算草案、预算调整方案、决算草案，参照本条例执行。
参照执行与事项核对
-/
def check_fff913ea8e78_50 : Rule :=
  ⟨none, "乡（镇）人民代表大会审查和批准本级人民政府编制或者由上一级人民政府代编的本级预算草案、预算调整方案、决算草案", .byReference, "本条例执行", false⟩
theorem rule_fff913ea8e78_50 (e : Evidence) :
    review check_fff913ea8e78_50 e = expected check_fff913ea8e78_50 ↔ applies check_fff913ea8e78_50 e :=
  conclusion_iff check_fff913ea8e78_50 e
example : tests check_fff913ea8e78_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
