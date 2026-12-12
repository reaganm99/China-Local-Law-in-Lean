import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第十二条（节选）　配建、增建的停车场应当与新建、改建、扩建工程同步设计、同步建设、同步验收，经验收合格后方可投入使用。
事前手续条件分支
-/
def check_b966712276a8_12 : Rule := ⟨"配建、增建的停车场应当与新建、改建、扩建工程同步设计、同步建设、同步验收，", .prerequisite, "验收合格", .acceptance, "投入使用"⟩
theorem rule_b966712276a8_12 (e : Evidence) :
    review check_b966712276a8_12 e = .satisfied ↔ completed check_b966712276a8_12 e :=
  completed_iff check_b966712276a8_12 e
example : tests check_b966712276a8_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十五条（节选）　公园竣工后，建设单位应当依法组织对公园中房屋建筑、市政公用、水利水电等基础建设工程的竣工验收，经验收合格方可交付使用。
事前手续条件分支
-/
def check_89b2e074d9b3_15 : Rule := ⟨"公园竣工后，建设单位应当依法组织对公园中房屋建筑、市政公用、水利水电等基础建设工程的竣工验收，", .prerequisite, "验收合格", .acceptance, "交付使用"⟩
theorem rule_89b2e074d9b3_15 (e : Evidence) :
    review check_89b2e074d9b3_15 e = .satisfied ↔ completed check_89b2e074d9b3_15 e :=
  completed_iff check_89b2e074d9b3_15 e
example : tests check_89b2e074d9b3_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第四十条（节选）　因社会公共利益确需改变城市绿化规划用地性质或者占用城市绿化用地的，应当经园林部门按照程序依法审批，
必经手续要求
-/
def check_0e413a032353_40 : Rule := ⟨"因社会公共利益确需改变城市绿化规划用地性质或者占用城市绿化用地的，", .duty, "园林部门按照程序依法审批", .approvalReview, ""⟩
theorem rule_0e413a032353_40 (e : Evidence) :
    review check_0e413a032353_40 e = .satisfied ↔ completed check_0e413a032353_40 e :=
  completed_iff check_0e413a032353_40 e
example : tests check_0e413a032353_40 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第二十条（节选）　任何单位和个人未经批准，不得擅自兴建殡葬设施。
未办手续禁止分支
-/
def check_dca72305f2b7_20 : Rule := ⟨"任何单位和个人", .prohibition, "批准", .approval, "擅自兴建殡葬设施"⟩
theorem rule_dca72305f2b7_20 (e : Evidence) :
    review check_dca72305f2b7_20 e = .satisfied ↔ completed check_dca72305f2b7_20 e :=
  completed_iff check_dca72305f2b7_20 e
example : tests check_dca72305f2b7_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
