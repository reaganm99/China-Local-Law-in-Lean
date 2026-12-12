import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第二十六条（节选）　制作出版物、电影、电视剧（片）以及专业录像和专业摄影需拍摄敦煌莫高窟文物的单位和个人，应当经国家文物行政部门批准，
必经手续要求
-/
def check_5c4892e7d977_26 : Rule := ⟨"制作出版物、电影、电视剧（片）以及专业录像和专业摄影需拍摄敦煌莫高窟文物的单位和个人，", .duty, "国家文物行政部门批准", .approval, ""⟩
theorem rule_5c4892e7d977_26 (e : Evidence) :
    review check_5c4892e7d977_26 e = .satisfied ↔ completed check_5c4892e7d977_26 e :=
  completed_iff check_5c4892e7d977_26 e
example : tests check_5c4892e7d977_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第三十一条（节选）　拖拉机、联合收割机经县级人民政府农业农村主管部门登记后，方可使用。
事前手续条件分支
-/
def check_34baffc9cf3a_31 : Rule := ⟨"拖拉机、联合收割机", .prerequisite, "县级人民政府农业农村主管部门登记", .registration, "使用"⟩
theorem rule_34baffc9cf3a_31 (e : Evidence) :
    review check_34baffc9cf3a_31 e = .satisfied ↔ completed check_34baffc9cf3a_31 e :=
  completed_iff check_34baffc9cf3a_31 e
example : tests check_34baffc9cf3a_31 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .satisfied, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第二十二条（节选）　项目负责人的变更应当经监理单位、建设单位书面同意，
必经手续要求
-/
def check_40eb5e28222a_22 : Rule := ⟨"项目负责人的变更", .duty, "监理单位、建设单位书面同意", .consent, ""⟩
theorem rule_40eb5e28222a_22 (e : Evidence) :
    review check_40eb5e28222a_22 e = .satisfied ↔ completed check_40eb5e28222a_22 e :=
  completed_iff check_40eb5e28222a_22 e
example : tests check_40eb5e28222a_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第十九条（节选）　确需利用堤顶、坝顶、戗台兼作公路的，须经科学论证和县级以上人民政府河道主管部门、大坝主管部门批准，
必经手续要求
-/
def check_a3309b8c371f_19 : Rule := ⟨"确需利用堤顶、坝顶、戗台兼作公路的，", .duty, "科学论证和县级以上人民政府河道主管部门、大坝主管部门批准", .approval, ""⟩
theorem rule_a3309b8c371f_19 (e : Evidence) :
    review check_a3309b8c371f_19 e = .satisfied ↔ completed check_a3309b8c371f_19 e :=
  completed_iff check_a3309b8c371f_19 e
example : tests check_a3309b8c371f_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第二十八条（节选）　浮动设施应当经交通运输主管部门依法登记，
必经手续要求
-/
def check_644bd831af48_28 : Rule := ⟨"浮动设施", .duty, "交通运输主管部门依法登记", .registration, ""⟩
theorem rule_644bd831af48_28 (e : Evidence) :
    review check_644bd831af48_28 e = .satisfied ↔ completed check_644bd831af48_28 e :=
  completed_iff check_644bd831af48_28 e
example : tests check_644bd831af48_28 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .satisfied, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十五条（节选）　河道管理范围内的河道资源利用应当经有管辖权的水行政主管部门同意。
必经手续要求
-/
def check_e2029201b2bb_25 : Rule := ⟨"河道管理范围内的河道资源利用", .duty, "有管辖权的水行政主管部门同意", .consent, ""⟩
theorem rule_e2029201b2bb_25 (e : Evidence) :
    review check_e2029201b2bb_25 e = .satisfied ↔ completed check_e2029201b2bb_25 e :=
  completed_iff check_e2029201b2bb_25 e
example : tests check_e2029201b2bb_25 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
