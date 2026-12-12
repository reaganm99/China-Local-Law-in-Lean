import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第十二条（节选）　管廊建设工程竣工后，应当依法进行规划核实和竣工验收，经验收合格后方可交付使用。
事前手续条件分支
-/
def check_a61a62e2ed06_12 : Rule := ⟨"管廊建设工程竣工后，应当依法进行规划核实和竣工验收，", .prerequisite, "验收合格", .acceptance, "交付使用"⟩
theorem rule_a61a62e2ed06_12 (e : Evidence) :
    review check_a61a62e2ed06_12 e = .satisfied ↔ completed check_a61a62e2ed06_12 e :=
  completed_iff check_a61a62e2ed06_12 e
example : tests check_a61a62e2ed06_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第二十二条（节选）　凡需在桥梁管理范围内设置广告的，应当经市政主管部门批准，
必经手续要求
-/
def check_8307063fe04e_22 : Rule := ⟨"凡需在桥梁管理范围内设置广告的，", .duty, "市政主管部门批准", .approval, ""⟩
theorem rule_8307063fe04e_22 (e : Evidence) :
    review check_8307063fe04e_22 e = .satisfied ↔ completed check_8307063fe04e_22 e :=
  completed_iff check_8307063fe04e_22 e
example : tests check_8307063fe04e_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第三十一条（节选）　因特殊情况，确需临时占用排水管道地面的单位和个人，应当经市政主管部门批准，
必经手续要求
-/
def check_8307063fe04e_31 : Rule := ⟨"因特殊情况，确需临时占用排水管道地面的单位和个人，", .duty, "市政主管部门批准", .approval, ""⟩
theorem rule_8307063fe04e_31 (e : Evidence) :
    review check_8307063fe04e_31 e = .satisfied ↔ completed check_8307063fe04e_31 e :=
  completed_iff check_8307063fe04e_31 e
example : tests check_8307063fe04e_31 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第三十三条（节选）　确因工程建设和其它原因需迁移、拆除道路照明设施或接用、切断道路照明电源的，应当经市政主管部门批准，
必经手续要求
-/
def check_8307063fe04e_33 : Rule := ⟨"确因工程建设和其它原因需迁移、拆除道路照明设施或接用、切断道路照明电源的，", .duty, "市政主管部门批准", .approval, ""⟩
theorem rule_8307063fe04e_33 (e : Evidence) :
    review check_8307063fe04e_33 e = .satisfied ↔ completed check_8307063fe04e_33 e :=
  completed_iff check_8307063fe04e_33 e
example : tests check_8307063fe04e_33 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
