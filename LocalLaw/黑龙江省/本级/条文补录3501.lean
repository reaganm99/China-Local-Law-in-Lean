import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第三十一条（节选）　对轴载质量超过公路工程技术标准要求确需通过的车辆，须经公路管理机构批准，
必经手续要求
-/
def check_847340ced319_31 : Rule := ⟨"对轴载质量超过公路工程技术标准要求确需通过的车辆，", .duty, "公路管理机构批准", .approval, ""⟩
theorem rule_847340ced319_31 (e : Evidence) :
    review check_847340ced319_31 e = .satisfied ↔ completed check_847340ced319_31 e :=
  completed_iff check_847340ced319_31 e
example : tests check_847340ced319_31 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十七条（节选）　农村集体经济组织固定资产报废、资产盘亏和坏账损失处理，应当经乡（镇）人民政府或者街道办事处核准，
必经手续要求
-/
def check_dfdb2f762c2a_27 : Rule := ⟨"农村集体经济组织固定资产报废、资产盘亏和坏账损失处理，", .duty, "乡（镇）人民政府或者街道办事处核准", .confirmation, ""⟩
theorem rule_dfdb2f762c2a_27 (e : Evidence) :
    review check_dfdb2f762c2a_27 e = .satisfied ↔ completed check_dfdb2f762c2a_27 e :=
  completed_iff check_dfdb2f762c2a_27 e
example : tests check_dfdb2f762c2a_27 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十六条（节选）　确需改变土地用途的，应当经有关人民政府自然资源主管部门同意，
必经手续要求
-/
def check_c35184502caf_26 : Rule := ⟨"确需改变土地用途的，", .duty, "有关人民政府自然资源主管部门同意", .consent, ""⟩
theorem rule_c35184502caf_26 (e : Evidence) :
    review check_c35184502caf_26 e = .satisfied ↔ completed check_c35184502caf_26 e :=
  completed_iff check_c35184502caf_26 e
example : tests check_c35184502caf_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十四条（节选）　属于成片开发建设需要用地的，县级以上人民政府应当按照国家和省有关规定编制土地征收成片开发方案，经省人民政府依法批准后，方可申请土地征收。
事前手续条件分支
-/
def check_c35184502caf_34 : Rule := ⟨"属于成片开发建设需要用地的，县级以上人民政府应当按照国家和省有关规定编制土地征收成片开发方案，", .prerequisite, "省人民政府依法批准", .approval, "申请土地征收"⟩
theorem rule_c35184502caf_34 (e : Evidence) :
    review check_c35184502caf_34 e = .satisfied ↔ completed check_c35184502caf_34 e :=
  completed_iff check_c35184502caf_34 e
example : tests check_c35184502caf_34 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四十八条（节选）　任何单位和个人未经热源单位或者供热单位同意，不得擅自改变、拆卸或者移动共用的供热管网和标志、井盖、阀门、仪表等设施。
未办手续禁止分支
-/
def check_4e963ceef32e_48 : Rule := ⟨"任何单位和个人", .prohibition, "热源单位或者供热单位同意", .consent, "擅自改变、拆卸或者移动共用的供热管网和标志、井盖、阀门、仪表等设施"⟩
theorem rule_4e963ceef32e_48 (e : Evidence) :
    review check_4e963ceef32e_48 e = .satisfied ↔ completed check_4e963ceef32e_48 e :=
  completed_iff check_4e963ceef32e_48 e
example : tests check_4e963ceef32e_48 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第十二条（节选）　在行政区域交界线两侧一定范围内，未经有关各方达成协议或者共同的上一级水行政主管部门批准，不得修建排水、阻水、取水和截（蓄）水等对边界河道和跨行政区域河道的水量、水质及防汛抗旱有影响的工程，
未办手续禁止分支
-/
def check_abb45b412ec9_12 : Rule := ⟨"在行政区域交界线两侧一定范围内，", .prohibition, "有关各方达成协议或者共同的上一级水行政主管部门批准", .approval, "修建排水、阻水、取水和截（蓄）水等对边界河道和跨行政区域河道的水量、水质及防汛抗旱有影响的工程"⟩
theorem rule_abb45b412ec9_12 (e : Evidence) :
    review check_abb45b412ec9_12 e = .satisfied ↔ completed check_abb45b412ec9_12 e :=
  completed_iff check_abb45b412ec9_12 e
example : tests check_abb45b412ec9_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第十一条（节选）　教育行政部门审批的民办学校举办职业资格、职业技能培训，应当经同级人力资源和社会保障行政部门审批后，方可在该校增加培训项目。
事前手续条件分支
-/
def check_22f965fc617c_11 : Rule := ⟨"教育行政部门审批的民办学校举办职业资格、职业技能培训，", .prerequisite, "同级人力资源和社会保障行政部门审批", .approvalReview, "在该校增加培训项目"⟩
theorem rule_22f965fc617c_11 (e : Evidence) :
    review check_22f965fc617c_11 e = .satisfied ↔ completed check_22f965fc617c_11 e :=
  completed_iff check_22f965fc617c_11 e
example : tests check_22f965fc617c_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十五条（节选）　从事营利性防沙治沙的单位和个人在治理任务完成后，经县级以上林业或者其他有关行政主管部门组织验收合格后，方可办理相关权属登记，
事前手续条件分支
-/
def check_f772b2d3d01d_35 : Rule := ⟨"从事营利性防沙治沙的单位和个人在治理任务完成后，", .prerequisite, "县级以上林业或者其他有关行政主管部门组织验收合格", .acceptance, "办理相关权属登记"⟩
theorem rule_f772b2d3d01d_35 (e : Evidence) :
    review check_f772b2d3d01d_35 e = .satisfied ↔ completed check_f772b2d3d01d_35 e :=
  completed_iff check_f772b2d3d01d_35 e
example : tests check_f772b2d3d01d_35 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
