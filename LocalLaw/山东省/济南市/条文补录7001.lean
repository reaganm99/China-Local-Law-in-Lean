import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第三十四条（节选）　违反本条例第二十六条、第二十七条、第二十八条规定，给他人财产、人身造成损害的，违法行为人应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_52e8080f99df_34 : Rule :=
  ⟨"违反本条例第二十六条、第二十七条、第二十八条规定，给他人财产、人身造成损害", .condition, "违法行为人", .duty, "依法承担赔偿责任"⟩
theorem rule_52e8080f99df_34 (e : Evidence) :
    (review check_52e8080f99df_34 e = .missing ∨ review check_52e8080f99df_34 e = .prohibited) ↔
    conflict check_52e8080f99df_34 e := conflict_iff check_52e8080f99df_34 e
example : tests check_52e8080f99df_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三十六条（节选）　对历史建筑实施原址保护的，建设单位应当事先确定保护措施，提交符合保护规划要求的历史建筑原址保护方案，报市、县自然资源和规划主管部门会同同级文物部门、住房和城乡建设主管部门批准。
条件与规范方向核对
-/
def check_bf198918c95b_36 : Rule :=
  ⟨"对历史建筑实施原址保护", .condition, "建设单位", .duty, "事先确定保护措施，提交符合保护规划要求的历史建筑原址保护方案，报市、县自然资源和规划主管部门会同同级文物部门、住房和城乡建设主管部门批准"⟩
theorem rule_bf198918c95b_36 (e : Evidence) :
    (review check_bf198918c95b_36 e = .missing ∨ review check_bf198918c95b_36 e = .prohibited) ↔
    conflict check_bf198918c95b_36 e := conflict_iff check_bf198918c95b_36 e
example : tests check_bf198918c95b_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第三十五条（节选）　擅自命名、变更地名或使用非标准地名的，民政部门应当责令其停止使用，消除影响；
条件与规范方向核对
-/
def check_d29f06259dff_35 : Rule :=
  ⟨"擅自命名、变更地名或使用非标准地名", .condition, "民政部门", .duty, "责令其停止使用，消除影响"⟩
theorem rule_d29f06259dff_35 (e : Evidence) :
    (review check_d29f06259dff_35 e = .missing ∨ review check_d29f06259dff_35 e = .prohibited) ↔
    conflict check_d29f06259dff_35 e := conflict_iff check_d29f06259dff_35 e
example : tests check_d29f06259dff_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二十三条（节选）　需调整控制性详细规划强制性内容的，专项规划组织编制机关应当会同城乡规划主管部门，对调整的必要性、合理性进行论证，报本级人民政府批准后方可调整。
条件与规范方向核对
-/
def check_e171b07aa5df_23 : Rule :=
  ⟨"需调整控制性详细规划强制性内容", .condition, "专项规划组织编制机关", .duty, "会同城乡规划主管部门，对调整的必要性、合理性进行论证，报本级人民政府批准后方可调整"⟩
theorem rule_e171b07aa5df_23 (e : Evidence) :
    (review check_e171b07aa5df_23 e = .missing ∨ review check_e171b07aa5df_23 e = .prohibited) ↔
    conflict check_e171b07aa5df_23 e := conflict_iff check_e171b07aa5df_23 e
example : tests check_e171b07aa5df_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第三十五条（节选）　未确定规划条件的地块或者未按照规划条件签订国有土地使用权出让合同的，国有土地使用权不得出让。
条件与规范方向核对
-/
def check_e171b07aa5df_35 : Rule :=
  ⟨"未确定规划条件的地块或者未按照规划条件签订国有土地使用权出让合同", .condition, "国有土地使用权", .ban, "出让"⟩
theorem rule_e171b07aa5df_35 (e : Evidence) :
    (review check_e171b07aa5df_35 e = .missing ∨ review check_e171b07aa5df_35 e = .prohibited) ↔
    conflict check_e171b07aa5df_35 e := conflict_iff check_e171b07aa5df_35 e
example : tests check_e171b07aa5df_35 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十四条（节选）　县城乡规划主管部门违反本条例规定作出行政许可的，市城乡规划主管部门应当责令其撤销或者直接撤销该行政许可。
条件与规范方向核对
-/
def check_e171b07aa5df_84 : Rule :=
  ⟨"县城乡规划主管部门违反本条例规定作出行政许可", .condition, "市城乡规划主管部门", .duty, "责令其撤销或者直接撤销该行政许可"⟩
theorem rule_e171b07aa5df_84 (e : Evidence) :
    (review check_e171b07aa5df_84 e = .missing ∨ review check_e171b07aa5df_84 e = .prohibited) ↔
    conflict check_e171b07aa5df_84 e := conflict_iff check_e171b07aa5df_84 e
example : tests check_e171b07aa5df_84 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十六条（节选）　造成危害和污染的，应限期治理，难以治理的，必须停产。
条件与规范方向核对
-/
def check_321077a1d650_16 : Rule :=
  ⟨"造成危害和污染的，应限期治理，难以治理", .condition, "", .duty, "停产"⟩
theorem rule_321077a1d650_16 (e : Evidence) :
    (review check_321077a1d650_16 e = .missing ∨ review check_321077a1d650_16 e = .prohibited) ↔
    conflict check_321077a1d650_16 e := conflict_iff check_321077a1d650_16 e
example : tests check_321077a1d650_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第二十四条（节选）　实施城市基础设施更新改造的，应当优化城市基础设施布局、结构、功能，推进城市基础设施数字化、智能化改造，建设智能高效的新型城市基础设施。
条件与规范方向核对
-/
def check_ee104240cedd_24 : Rule :=
  ⟨"实施城市基础设施更新改造", .condition, "", .duty, "优化城市基础设施布局、结构、功能，推进城市基础设施数字化、智能化改造，建设智能高效的新型城市基础设施"⟩
theorem rule_ee104240cedd_24 (e : Evidence) :
    (review check_ee104240cedd_24 e = .missing ∨ review check_ee104240cedd_24 e = .prohibited) ↔
    conflict check_ee104240cedd_24 e := conflict_iff check_ee104240cedd_24 e
example : tests check_ee104240cedd_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第三十七条（节选）　工会所在单位合并、分立、撤销、终止的，其财产、经费应当在上级工会的指导下依法审计。
条件与规范方向核对
-/
def check_8565113714bb_37 : Rule :=
  ⟨"工会所在单位合并、分立、撤销、终止", .condition, "其财产、经费", .duty, "在上级工会的指导下依法审计"⟩
theorem rule_8565113714bb_37 (e : Evidence) :
    (review check_8565113714bb_37 e = .missing ∨ review check_8565113714bb_37 e = .prohibited) ↔
    conflict check_8565113714bb_37 e := conflict_iff check_8565113714bb_37 e
example : tests check_8565113714bb_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六十一条（节选）　在城区河道上建设跨河、穿河、穿堤、临河的桥梁、道路、管道、缆线、取水、排水等工程设施的，其工程建设方案应当在立项前由市市政设施主管部门根据防洪要求审查同意。
条件与规范方向核对
-/
def check_1d68ba7b3e30_61 : Rule :=
  ⟨"在城区河道上建设跨河、穿河、穿堤、临河的桥梁、道路、管道、缆线、取水、排水等工程设施", .condition, "其工程建设方案", .duty, "在立项前由市市政设施主管部门根据防洪要求审查同意"⟩
theorem rule_1d68ba7b3e30_61 (e : Evidence) :
    (review check_1d68ba7b3e30_61 e = .missing ∨ review check_1d68ba7b3e30_61 e = .prohibited) ↔
    conflict check_1d68ba7b3e30_61 e := conflict_iff check_1d68ba7b3e30_61 e
example : tests check_1d68ba7b3e30_61 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第六十九条（节选）　预售人和预购人订立商品房买卖合同后，预售人未按约定与预购人申请预告登记的，预购人可以单方申请预告登记。
条件与规范方向核对
-/
def check_94a182d77e32_69 : Rule :=
  ⟨"预售人和预购人订立商品房买卖合同后，预售人未按约定与预购人申请预告登记", .condition, "预购人", .option, "单方申请预告登记"⟩
theorem rule_94a182d77e32_69 (e : Evidence) :
    (review check_94a182d77e32_69 e = .missing ∨ review check_94a182d77e32_69 e = .prohibited) ↔
    conflict check_94a182d77e32_69 e := conflict_iff check_94a182d77e32_69 e
example : tests check_94a182d77e32_69 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八十条（节选）　异议登记期间，房屋登记簿记载的权利人处分房屋申请登记的，房屋登记机构应当暂缓办理。
条件与规范方向核对
-/
def check_94a182d77e32_80 : Rule :=
  ⟨"异议登记期间，房屋登记簿记载的权利人处分房屋申请登记", .condition, "房屋登记机构", .duty, "暂缓办理"⟩
theorem rule_94a182d77e32_80 (e : Evidence) :
    (review check_94a182d77e32_80 e = .missing ∨ review check_94a182d77e32_80 e = .prohibited) ↔
    conflict check_94a182d77e32_80 e := conflict_iff check_94a182d77e32_80 e
example : tests check_94a182d77e32_80 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八十四条（节选）　申请人提交错误、虚假的材料申请房屋登记，给他人造成损害的，应当承担相应的法律责任。
条件与规范方向核对
-/
def check_94a182d77e32_84 : Rule :=
  ⟨"申请人提交错误、虚假的材料申请房屋登记，给他人造成损害", .condition, "", .duty, "承担相应的法律责任"⟩
theorem rule_94a182d77e32_84 (e : Evidence) :
    (review check_94a182d77e32_84 e = .missing ∨ review check_94a182d77e32_84 e = .prohibited) ↔
    conflict check_94a182d77e32_84 e := conflict_iff check_94a182d77e32_84 e
example : tests check_94a182d77e32_84 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十六条（节选）　水土保持设施未经验收或者验收不合格的，生产建设项目不得投入使用。
条件与规范方向核对
-/
def check_3c9b7394c1ce_16 : Rule :=
  ⟨"水土保持设施未经验收或者验收不合格", .condition, "生产建设项目", .ban, "投入使用"⟩
theorem rule_3c9b7394c1ce_16 (e : Evidence) :
    (review check_3c9b7394c1ce_16 e = .missing ∨ review check_3c9b7394c1ce_16 e = .prohibited) ↔
    conflict check_3c9b7394c1ce_16 e := conflict_iff check_3c9b7394c1ce_16 e
example : tests check_3c9b7394c1ce_16 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十五条（节选）　利用地下空间之上的地面区域进行绿化的，覆土厚度应当满足乔木正常生长的需要。
条件与规范方向核对
-/
def check_d875caf8823f_15 : Rule :=
  ⟨"利用地下空间之上的地面区域进行绿化", .condition, "覆土厚度", .duty, "满足乔木正常生长的需要"⟩
theorem rule_d875caf8823f_15 (e : Evidence) :
    (review check_d875caf8823f_15 e = .missing ∨ review check_d875caf8823f_15 e = .prohibited) ↔
    conflict check_d875caf8823f_15 e := conflict_iff check_d875caf8823f_15 e
example : tests check_d875caf8823f_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
