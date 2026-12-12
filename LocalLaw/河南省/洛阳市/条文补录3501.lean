import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十四条（节选）　外地文物部门来本市境内收购文物、古旧图书、名人书画，须经本市文物行政管理部门同意。
必经手续要求
-/
def check_12c9344db151_34 : Rule := ⟨"外地文物部门来本市境内收购文物、古旧图书、名人书画，", .duty, "本市文物行政管理部门同意", .consent, ""⟩
theorem rule_12c9344db151_34 (e : Evidence) :
    review check_12c9344db151_34 e = .satisfied ↔ completed check_12c9344db151_34 e :=
  completed_iff check_12c9344db151_34 e
example : tests check_12c9344db151_34 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第二十条（节选）　取得特许经营权的公交企业，未经批准不得擅自停业、歇业。
未办手续禁止分支
-/
def check_f26ccb379476_20 : Rule := ⟨"取得特许经营权的公交企业，", .prohibition, "批准", .approval, "擅自停业、歇业"⟩
theorem rule_f26ccb379476_20 (e : Evidence) :
    review check_f26ccb379476_20 e = .satisfied ↔ completed check_f26ccb379476_20 e :=
  completed_iff check_f26ccb379476_20 e
example : tests check_f26ccb379476_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二十四条（节选）　实行交通管制时，机动车辆禁止通行，非机动车辆、行人须经人民警察许可，方可通行。
事前手续条件分支
-/
def check_75a7336ad78d_24 : Rule := ⟨"实行交通管制时，机动车辆禁止通行，非机动车辆、行人", .prerequisite, "人民警察许可", .license, "通行"⟩
theorem rule_75a7336ad78d_24 (e : Evidence) :
    review check_75a7336ad78d_24 e = .satisfied ↔ completed check_75a7336ad78d_24 e :=
  completed_iff check_75a7336ad78d_24 e
example : tests check_75a7336ad78d_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .satisfied] := by rfl

end LocalLaw.Supplement
