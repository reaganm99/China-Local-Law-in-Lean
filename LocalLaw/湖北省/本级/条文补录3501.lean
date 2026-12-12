import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二十一条（节选）　禁止占用耕地建窑、建坟，未经批准，不得在耕地上建房、挖砂、采石、采矿、取土等。
未办手续禁止分支
-/
def check_4631bcea6ac5_21 : Rule := ⟨"禁止占用耕地建窑、建坟，", .prohibition, "批准", .approval, "在耕地上建房、挖砂、采石、采矿、取土等"⟩
theorem rule_4631bcea6ac5_21 (e : Evidence) :
    review check_4631bcea6ac5_21 e = .satisfied ↔ completed check_4631bcea6ac5_21 e :=
  completed_iff check_4631bcea6ac5_21 e
example : tests check_4631bcea6ac5_21 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第四十三条（节选）　建设工程改造的施工图设计文件，需经审查合格后方可交付施工。
事前手续条件分支
-/
def check_6f4ef5f0be3e_43 : Rule := ⟨"建设工程改造的施工图设计文件，需", .prerequisite, "审查合格", .qualification, "交付施工"⟩
theorem rule_6f4ef5f0be3e_43 (e : Evidence) :
    review check_6f4ef5f0be3e_43 e = .satisfied ↔ completed check_6f4ef5f0be3e_43 e :=
  completed_iff check_6f4ef5f0be3e_43 e
example : tests check_6f4ef5f0be3e_43 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第二十条（节选）　各部门及其所属单位应当经集体决策，按照规定的权限履行国有资产处置审批程序并及时处置，未经批准不得自行处置。
未办手续禁止分支
-/
def check_c95021a4b8fc_20 : Rule := ⟨"各部门及其所属单位应当经集体决策，按照规定的权限履行国有资产处置审批程序并及时处置，", .prohibition, "批准", .approval, "自行处置"⟩
theorem rule_c95021a4b8fc_20 (e : Evidence) :
    review check_c95021a4b8fc_20 e = .satisfied ↔ completed check_c95021a4b8fc_20 e :=
  completed_iff check_c95021a4b8fc_20 e
example : tests check_c95021a4b8fc_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
