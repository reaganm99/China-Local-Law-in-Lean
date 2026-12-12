import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十条（节选）　确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_dfbd274d6aa0_30 : Rule := ⟨"确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_dfbd274d6aa0_30 (e : Evidence) :
    review check_dfbd274d6aa0_30 e = .satisfied ↔ completed check_dfbd274d6aa0_30 e :=
  completed_iff check_dfbd274d6aa0_30 e
example : tests check_dfbd274d6aa0_30 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第二十五条（节选）　合作股东依法转让股份，须经理事会批准。
必经手续要求
-/
def check_60370634f57d_25 : Rule := ⟨"合作股东依法转让股份，", .duty, "理事会批准", .approval, ""⟩
theorem rule_60370634f57d_25 (e : Evidence) :
    review check_60370634f57d_25 e = .satisfied ↔ completed check_60370634f57d_25 e :=
  completed_iff check_60370634f57d_25 e
example : tests check_60370634f57d_25 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第二十三条（节选）　经市文物部门批准后方可交换。
事前手续条件分支
-/
def check_d7fd767c9e16_23 : Rule := ⟨"", .prerequisite, "市文物部门批准", .approval, "交换"⟩
theorem rule_d7fd767c9e16_23 (e : Evidence) :
    review check_d7fd767c9e16_23 e = .satisfied ↔ completed check_d7fd767c9e16_23 e :=
  completed_iff check_d7fd767c9e16_23 e
example : tests check_d7fd767c9e16_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第二十五条（节选）　经文物部门批准后方可出借。
事前手续条件分支
-/
def check_d7fd767c9e16_25 : Rule := ⟨"", .prerequisite, "文物部门批准", .approval, "出借"⟩
theorem rule_d7fd767c9e16_25 (e : Evidence) :
    review check_d7fd767c9e16_25 e = .satisfied ↔ completed check_d7fd767c9e16_25 e :=
  completed_iff check_d7fd767c9e16_25 e
example : tests check_d7fd767c9e16_25 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十三条（节选）　开展殡仪服务业务，应当经区民政部门批准。
必经手续要求
-/
def check_fcc798a40ffb_13 : Rule := ⟨"开展殡仪服务业务，", .duty, "区民政部门批准", .approval, ""⟩
theorem rule_fcc798a40ffb_13 (e : Evidence) :
    review check_fcc798a40ffb_13 e = .satisfied ↔ completed check_fcc798a40ffb_13 e :=
  completed_iff check_fcc798a40ffb_13 e
example : tests check_fcc798a40ffb_13 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第八条（节选）　探矿权、采矿权的转让，必须经市地质矿产行政主管部门批准；
必经手续要求
-/
def check_d3a0e77d33e0_8 : Rule := ⟨"探矿权、采矿权的转让，", .duty, "市地质矿产行政主管部门批准", .approval, ""⟩
theorem rule_d3a0e77d33e0_8 (e : Evidence) :
    review check_d3a0e77d33e0_8 e = .satisfied ↔ completed check_d3a0e77d33e0_8 e :=
  completed_iff check_d3a0e77d33e0_8 e
example : tests check_d3a0e77d33e0_8 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
