import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第二十六条（节选）　确需调整公共交通线路走向、站点或者缩短营运时间、减少班次的，应当经市道路运输管理机构批准，
必经手续要求
-/
def check_85417078c8b3_26 : Rule := ⟨"确需调整公共交通线路走向、站点或者缩短营运时间、减少班次的，", .duty, "市道路运输管理机构批准", .approval, ""⟩
theorem rule_85417078c8b3_26 (e : Evidence) :
    review check_85417078c8b3_26 e = .satisfied ↔ completed check_85417078c8b3_26 e :=
  completed_iff check_85417078c8b3_26 e
example : tests check_85417078c8b3_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十八条（节选）　市、自治县（南芬区）、镇人民政府在向上一级人民政府报请审批总体规划前，须经同级人民代表大会或其常务委员会审查同意。
必经手续要求
-/
def check_2665932de1b0_18 : Rule := ⟨"市、自治县（南芬区）、镇人民政府在向上一级人民政府报请审批总体规划前，", .duty, "同级人民代表大会或其常务委员会审查同意", .examinationConsent, ""⟩
theorem rule_2665932de1b0_18 (e : Evidence) :
    review check_2665932de1b0_18 e = .satisfied ↔ completed check_2665932de1b0_18 e :=
  completed_iff check_2665932de1b0_18 e
example : tests check_2665932de1b0_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第三十四条（节选）　城市规划区内的土地使用权转让、出租、抵押，如改变土地用途，须经城市规划行政主管部门和土地管理部门批准。
必经手续要求
-/
def check_2665932de1b0_34 : Rule := ⟨"城市规划区内的土地使用权转让、出租、抵押，如改变土地用途，", .duty, "城市规划行政主管部门和土地管理部门批准", .approval, ""⟩
theorem rule_2665932de1b0_34 (e : Evidence) :
    review check_2665932de1b0_34 e = .satisfied ↔ completed check_2665932de1b0_34 e :=
  completed_iff check_2665932de1b0_34 e
example : tests check_2665932de1b0_34 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
