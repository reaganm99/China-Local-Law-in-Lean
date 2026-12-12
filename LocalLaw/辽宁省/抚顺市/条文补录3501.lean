import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第十二条（节选）　临街建筑物、构筑物外部立面变更、修饰应当经城市市容行政主管部门审查同意，
必经手续要求
-/
def check_f03b27fc5762_12 : Rule := ⟨"临街建筑物、构筑物外部立面变更、修饰", .duty, "城市市容行政主管部门审查同意", .examinationConsent, ""⟩
theorem rule_f03b27fc5762_12 (e : Evidence) :
    review check_f03b27fc5762_12 e = .satisfied ↔ completed check_f03b27fc5762_12 e :=
  completed_iff check_f03b27fc5762_12 e
example : tests check_f03b27fc5762_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二十五条（节选）　在城市道路、桥梁、建筑物、构筑物以及其他设施或者户外公共场所设置标志、悬挂标语等宣传物品，应当经城市市容行政主管部门批准，
必经手续要求
-/
def check_f03b27fc5762_25 : Rule := ⟨"在城市道路、桥梁、建筑物、构筑物以及其他设施或者户外公共场所设置标志、悬挂标语等宣传物品，", .duty, "城市市容行政主管部门批准", .approval, ""⟩
theorem rule_f03b27fc5762_25 (e : Evidence) :
    review check_f03b27fc5762_25 e = .satisfied ↔ completed check_f03b27fc5762_25 e :=
  completed_iff check_f03b27fc5762_25 e
example : tests check_f03b27fc5762_25 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第七条（节选）　从事城市生活垃圾经营性清扫、收集、运输、处理服务，必须经市城市环境卫生行政主管部门批准。
必经手续要求
-/
def check_06e405dce61d_7 : Rule := ⟨"从事城市生活垃圾经营性清扫、收集、运输、处理服务，", .duty, "市城市环境卫生行政主管部门批准", .approval, ""⟩
theorem rule_06e405dce61d_7 (e : Evidence) :
    review check_06e405dce61d_7 e = .satisfied ↔ completed check_06e405dce61d_7 e :=
  completed_iff check_06e405dce61d_7 e
example : tests check_06e405dce61d_7 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第十七条（节选）　确需移植的，必须经市城市绿化行政主管部门同意，
必经手续要求
-/
def check_f6ee7d367eff_17 : Rule := ⟨"确需移植的，", .duty, "市城市绿化行政主管部门同意", .consent, ""⟩
theorem rule_f6ee7d367eff_17 (e : Evidence) :
    review check_f6ee7d367eff_17 e = .satisfied ↔ completed check_f6ee7d367eff_17 e :=
  completed_iff check_f6ee7d367eff_17 e
example : tests check_f6ee7d367eff_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二十七条（节选）　工程施工影响排水设施安全的，建设单位或者施工单位应当在施工前提出保护措施，经排水主管部门同意后方可施工。
事前手续条件分支
-/
def check_dab99ad0a425_27 : Rule := ⟨"工程施工影响排水设施安全的，建设单位或者施工单位应当在施工前提出保护措施，", .prerequisite, "排水主管部门同意", .consent, "施工"⟩
theorem rule_dab99ad0a425_27 (e : Evidence) :
    review check_dab99ad0a425_27 e = .satisfied ↔ completed check_dab99ad0a425_27 e :=
  completed_iff check_dab99ad0a425_27 e
example : tests check_dab99ad0a425_27 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第二十八条（节选）　在物业管理区域内按照规划要求配套建设的会馆（所）应当优先为业主提供服务，未经业主大会同意，不得改变原有规划用途。
未办手续禁止分支
-/
def check_59f22f234ef8_28 : Rule := ⟨"在物业管理区域内按照规划要求配套建设的会馆（所）应当优先为业主提供服务，", .prohibition, "业主大会同意", .consent, "改变原有规划用途"⟩
theorem rule_59f22f234ef8_28 (e : Evidence) :
    review check_59f22f234ef8_28 e = .satisfied ↔ completed check_59f22f234ef8_28 e :=
  completed_iff check_59f22f234ef8_28 e
example : tests check_59f22f234ef8_28 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
