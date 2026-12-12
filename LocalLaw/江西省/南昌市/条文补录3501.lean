import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第十三条（节选）　公园建设项目竣工后，建设单位应当依法组织验收，经验收合格方可交付使用。
事前手续条件分支
-/
def check_448c2ac7e967_13 : Rule := ⟨"公园建设项目竣工后，建设单位应当依法组织验收，", .prerequisite, "验收合格", .acceptance, "交付使用"⟩
theorem rule_448c2ac7e967_13 (e : Evidence) :
    review check_448c2ac7e967_13 e = .satisfied ↔ completed check_448c2ac7e967_13 e :=
  completed_iff check_448c2ac7e967_13 e
example : tests check_448c2ac7e967_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十九条（节选）　在公共绿地内开设摊点的单位和个人，经该绿地管理单位同意，方可持工商行政管理部门颁发的营业执照，
事前手续条件分支
-/
def check_a6ecceefda9d_29 : Rule := ⟨"在公共绿地内开设摊点的单位和个人，", .prerequisite, "该绿地管理单位同意", .consent, "持工商行政管理部门颁发的营业执照"⟩
theorem rule_a6ecceefda9d_29 (e : Evidence) :
    review check_a6ecceefda9d_29 e = .satisfied ↔ completed check_a6ecceefda9d_29 e :=
  completed_iff check_a6ecceefda9d_29 e
example : tests check_a6ecceefda9d_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第十五条（节选）　游行、示威时，未经主管机关许可，不得使用高音喇叭。
未办手续禁止分支
-/
def check_372f3d8903c5_15 : Rule := ⟨"游行、示威时，", .prohibition, "主管机关许可", .license, "使用高音喇叭"⟩
theorem rule_372f3d8903c5_15 (e : Evidence) :
    review check_372f3d8903c5_15 e = .satisfied ↔ completed check_372f3d8903c5_15 e :=
  completed_iff check_372f3d8903c5_15 e
example : tests check_372f3d8903c5_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

end LocalLaw.Supplement
