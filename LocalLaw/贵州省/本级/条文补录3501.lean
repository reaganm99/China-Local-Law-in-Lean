import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第八条（节选）　申报传统村落应当经村民会议或者村民代表会议讨论同意。
必经手续要求
-/
def check_bc7c48a1e45f_8 : Rule := ⟨"申报传统村落", .duty, "村民会议或者村民代表会议讨论同意", .consent, ""⟩
theorem rule_bc7c48a1e45f_8 (e : Evidence) :
    review check_bc7c48a1e45f_8 e = .satisfied ↔ completed check_bc7c48a1e45f_8 e :=
  completed_iff check_bc7c48a1e45f_8 e
example : tests check_bc7c48a1e45f_8 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十二条（节选）　公证机构的设立应当经省人民政府司法行政部门批准。
必经手续要求
-/
def check_a9b8c7ab3dbf_32 : Rule := ⟨"公证机构的设立", .duty, "省人民政府司法行政部门批准", .approval, ""⟩
theorem rule_a9b8c7ab3dbf_32 (e : Evidence) :
    review check_a9b8c7ab3dbf_32 e = .satisfied ↔ completed check_a9b8c7ab3dbf_32 e :=
  completed_iff check_a9b8c7ab3dbf_32 e
example : tests check_a9b8c7ab3dbf_32 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第二十四条（节选）　重大事故隐患排除后，经审查同意，方可恢复生产经营和使用。
事前手续条件分支
-/
def check_440172a91365_24 : Rule := ⟨"重大事故隐患排除后，", .prerequisite, "审查同意", .examinationConsent, "恢复生产经营和使用"⟩
theorem rule_440172a91365_24 (e : Evidence) :
    review check_440172a91365_24 e = .satisfied ↔ completed check_440172a91365_24 e :=
  completed_iff check_440172a91365_24 e
example : tests check_440172a91365_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十四条（节选）　在安顺屯堡建设控制区内改建、新建的建(构)筑物，应当经相关部门批准，
必经手续要求
-/
def check_f0a9db752601_14 : Rule := ⟨"在安顺屯堡建设控制区内改建、新建的建(构)筑物，", .duty, "相关部门批准", .approval, ""⟩
theorem rule_f0a9db752601_14 (e : Evidence) :
    review check_f0a9db752601_14 e = .satisfied ↔ completed check_f0a9db752601_14 e :=
  completed_iff check_f0a9db752601_14 e
example : tests check_f0a9db752601_14 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第五十四条（节选）　省宗教团体邀请以其他身份入境的外国宗教教职人员在依法登记的宗教活动场所讲经、讲道，应当经省人民政府宗教事务部门同意。
必经手续要求
-/
def check_5ca8e990f689_54 : Rule := ⟨"省宗教团体邀请以其他身份入境的外国宗教教职人员在依法登记的宗教活动场所讲经、讲道，", .duty, "省人民政府宗教事务部门同意", .consent, ""⟩
theorem rule_5ca8e990f689_54 (e : Evidence) :
    review check_5ca8e990f689_54 e = .satisfied ↔ completed check_5ca8e990f689_54 e :=
  completed_iff check_5ca8e990f689_54 e
example : tests check_5ca8e990f689_54 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十二条（节选）　合同约定的项目经理、项目总监理工程师等主要管理人员和技术负责人需要变更的，经发包人书面同意后方可更换。
事前手续条件分支
-/
def check_314e16b7b217_52 : Rule := ⟨"合同约定的项目经理、项目总监理工程师等主要管理人员和技术负责人需要变更的，", .prerequisite, "发包人书面同意", .consent, "更换"⟩
theorem rule_314e16b7b217_52 (e : Evidence) :
    review check_314e16b7b217_52 e = .satisfied ↔ completed check_314e16b7b217_52 e :=
  completed_iff check_314e16b7b217_52 e
example : tests check_314e16b7b217_52 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第二十条（节选）　确需占用林地的，应当经县级以上人民政府林业主管部门审核同意，
必经手续要求
-/
def check_8c6fef6b2cdb_20 : Rule := ⟨"确需占用林地的，", .duty, "县级以上人民政府林业主管部门审核同意", .reviewConsent, ""⟩
theorem rule_8c6fef6b2cdb_20 (e : Evidence) :
    review check_8c6fef6b2cdb_20 e = .satisfied ↔ completed check_8c6fef6b2cdb_20 e :=
  completed_iff check_8c6fef6b2cdb_20 e
example : tests check_8c6fef6b2cdb_20 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第十六条（节选）　确需占用林地的，应当经县级以上人民政府林业主管部门审核同意，
必经手续要求
-/
def check_b2061f3dfb25_16 : Rule := ⟨"确需占用林地的，", .duty, "县级以上人民政府林业主管部门审核同意", .reviewConsent, ""⟩
theorem rule_b2061f3dfb25_16 (e : Evidence) :
    review check_b2061f3dfb25_16 e = .satisfied ↔ completed check_b2061f3dfb25_16 e :=
  completed_iff check_b2061f3dfb25_16 e
example : tests check_b2061f3dfb25_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第三十六条（节选）　设置和撤销渡口，应当经渡口所在地的县级人民政府审批，
必经手续要求
-/
def check_0b4121f8d584_36 : Rule := ⟨"设置和撤销渡口，", .duty, "渡口所在地的县级人民政府审批", .approvalReview, ""⟩
theorem rule_0b4121f8d584_36 (e : Evidence) :
    review check_0b4121f8d584_36 e = .satisfied ↔ completed check_0b4121f8d584_36 e :=
  completed_iff check_0b4121f8d584_36 e
example : tests check_0b4121f8d584_36 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
