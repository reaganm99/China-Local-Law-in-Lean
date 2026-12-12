import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第八条（节选）　道路两侧确需拆扒建筑物墙体、增（改）建门脸、修砌踏步阶梯等，必须经产权单位和房产管理部门同意，
必经手续要求
-/
def check_04c0d6be4552_8 : Rule := ⟨"道路两侧确需拆扒建筑物墙体、增（改）建门脸、修砌踏步阶梯等，", .duty, "产权单位和房产管理部门同意", .consent, ""⟩
theorem rule_04c0d6be4552_8 (e : Evidence) :
    review check_04c0d6be4552_8 e = .satisfied ↔ completed check_04c0d6be4552_8 e :=
  completed_iff check_04c0d6be4552_8 e
example : tests check_04c0d6be4552_8 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第十七条（节选）　任何单位和个人在城市设置雕塑品或纪念性建筑物，应征得市容和环境卫生行政主管部门同意，经有关部门批准后方可设置。
事前手续条件分支
-/
def check_04c0d6be4552_17 : Rule := ⟨"任何单位和个人在城市设置雕塑品或纪念性建筑物，应征得市容和环境卫生行政主管部门同意，", .prerequisite, "有关部门批准", .approval, "设置"⟩
theorem rule_04c0d6be4552_17 (e : Evidence) :
    review check_04c0d6be4552_17 e = .satisfied ↔ completed check_04c0d6be4552_17 e :=
  completed_iff check_04c0d6be4552_17 e
example : tests check_04c0d6be4552_17 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二十一条（节选）　工程竣工后，经市容和环境卫生行政主管部门环境卫生验收合格方可安排进户。
事前手续条件分支
-/
def check_04c0d6be4552_21 : Rule := ⟨"工程竣工后，", .prerequisite, "市容和环境卫生行政主管部门环境卫生验收合格", .acceptance, "安排进户"⟩
theorem rule_04c0d6be4552_21 (e : Evidence) :
    review check_04c0d6be4552_21 e = .satisfied ↔ completed check_04c0d6be4552_21 e :=
  completed_iff check_04c0d6be4552_21 e
example : tests check_04c0d6be4552_21 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
