import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三十八条（节选）　因工程建设确需改建、拆除、迁移供热设施的，建设单位应当向市或者区供热办公室提出申请，经批准后方可实施。
事前手续条件分支
-/
def check_0ce0f903c0b2_38 : Rule := ⟨"因工程建设确需改建、拆除、迁移供热设施的，建设单位应当向市或者区供热办公室提出申请，", .prerequisite, "批准", .approval, "实施"⟩
theorem rule_0ce0f903c0b2_38 (e : Evidence) :
    review check_0ce0f903c0b2_38 e = .satisfied ↔ completed check_0ce0f903c0b2_38 e :=
  completed_iff check_0ce0f903c0b2_38 e
example : tests check_0ce0f903c0b2_38 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第十二条（节选）　单位和个人在供电设施上安装其他设施应当经供电企业同意。
必经手续要求
-/
def check_1932c9dd51bc_12 : Rule := ⟨"单位和个人在供电设施上安装其他设施", .duty, "供电企业同意", .consent, ""⟩
theorem rule_1932c9dd51bc_12 (e : Evidence) :
    review check_1932c9dd51bc_12 e = .satisfied ↔ completed check_1932c9dd51bc_12 e :=
  completed_iff check_1932c9dd51bc_12 e
example : tests check_1932c9dd51bc_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第十四条（节选）　公园建设项目竣工后，经验收合格方可交付使用；
事前手续条件分支
-/
def check_f36e820925ef_14 : Rule := ⟨"公园建设项目竣工后，", .prerequisite, "验收合格", .acceptance, "交付使用"⟩
theorem rule_f36e820925ef_14 (e : Evidence) :
    review check_f36e820925ef_14 e = .satisfied ↔ completed check_f36e820925ef_14 e :=
  completed_iff check_f36e820925ef_14 e
example : tests check_f36e820925ef_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十三条（节选）　因维修改造等原因闭园超过二十四小时的，应当经市容园林行政管理部门同意，
必经手续要求
-/
def check_f36e820925ef_23 : Rule := ⟨"因维修改造等原因闭园超过二十四小时的，", .duty, "市容园林行政管理部门同意", .consent, ""⟩
theorem rule_f36e820925ef_23 (e : Evidence) :
    review check_f36e820925ef_23 e = .satisfied ↔ completed check_f36e820925ef_23 e :=
  completed_iff check_f36e820925ef_23 e
example : tests check_f36e820925ef_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第十六条（节选）　施工单位项目负责人需要临时离开现场不能带班的，应当经建设单位项目负责人和本单位负责人同意，
必经手续要求
-/
def check_a0e88c5e36be_16 : Rule := ⟨"施工单位项目负责人需要临时离开现场不能带班的，", .duty, "建设单位项目负责人和本单位负责人同意", .consent, ""⟩
theorem rule_a0e88c5e36be_16 (e : Evidence) :
    review check_a0e88c5e36be_16 e = .satisfied ↔ completed check_a0e88c5e36be_16 e :=
  completed_iff check_a0e88c5e36be_16 e
example : tests check_a0e88c5e36be_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第三十九条（节选）　施工起重机械和整体提升脚手架、模板等自升式架设设施安装单位，应当编制包括施工安全措施在内的安装、拆卸方案，并报施工单位和工程监理单位审核，经审核同意后方可进行安装和拆卸作业。
事前手续条件分支
-/
def check_a0e88c5e36be_39 : Rule := ⟨"施工起重机械和整体提升脚手架、模板等自升式架设设施安装单位，应当编制包括施工安全措施在内的安装、拆卸方案，并报施工单位和工程监理单位审核，", .prerequisite, "审核同意", .reviewConsent, "进行安装和拆卸作业"⟩
theorem rule_a0e88c5e36be_39 (e : Evidence) :
    review check_a0e88c5e36be_39 e = .satisfied ↔ completed check_a0e88c5e36be_39 e :=
  completed_iff check_a0e88c5e36be_39 e
example : tests check_a0e88c5e36be_39 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十五条（节选）　围垦渔港水域内的浅水、滩涂或者改变渔港性质、设施、用途的，必须经市渔港监督机构审核同意后，方可按照规定报批。
事前手续条件分支
-/
def check_d30e0f7c973c_25 : Rule := ⟨"围垦渔港水域内的浅水、滩涂或者改变渔港性质、设施、用途的，", .prerequisite, "市渔港监督机构审核同意", .reviewConsent, "按照规定报批"⟩
theorem rule_d30e0f7c973c_25 (e : Evidence) :
    review check_d30e0f7c973c_25 e = .satisfied ↔ completed check_d30e0f7c973c_25 e :=
  completed_iff check_d30e0f7c973c_25 e
example : tests check_d30e0f7c973c_25 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第五条（节选）　蓄滞洪区安全建设规划的变更，必须经市人民政府批准。
必经手续要求
-/
def check_0445e0254d69_5 : Rule := ⟨"蓄滞洪区安全建设规划的变更，", .duty, "市人民政府批准", .approval, ""⟩
theorem rule_0445e0254d69_5 (e : Evidence) :
    review check_0445e0254d69_5 e = .satisfied ↔ completed check_0445e0254d69_5 e :=
  completed_iff check_0445e0254d69_5 e
example : tests check_0445e0254d69_5 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
