import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第四条（节选）　市、县（市、区）人民政府应当将传统村落保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e9ff96859dd0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "传统村落保护"⟩
theorem rule_e9ff96859dd0_4 (e : Evidence) :
    review check_e9ff96859dd0_4 e = .missing ↔ gap check_e9ff96859dd0_4 e :=
  gap_iff check_e9ff96859dd0_4 e
example : tests check_e9ff96859dd0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第六条（节选）　市、县级人民政府应当将城市管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_48202f8019e7_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "城市管理工作"⟩
theorem rule_48202f8019e7_6 (e : Evidence) :
    review check_48202f8019e7_6 e = .missing ↔ gap check_48202f8019e7_6 e :=
  gap_iff check_48202f8019e7_6 e
example : tests check_48202f8019e7_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第二十九条（节选）　城市管理部门应当建立建筑垃圾运输企业以及从业人员信用管理机制，
建立或设立事项
-/
def check_48202f8019e7_29 : Rule := ⟨.establish, "城市管理部门", "建筑垃圾运输企业以及从业人员信用管理机制"⟩
theorem rule_48202f8019e7_29 (e : Evidence) :
    review check_48202f8019e7_29 e = .missing ↔ gap check_48202f8019e7_29 e :=
  gap_iff check_48202f8019e7_29 e
example : tests check_48202f8019e7_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十六条（节选）　市、县级人民政府应当建立数字化城市管理平台，
建立或设立事项
-/
def check_48202f8019e7_46 : Rule := ⟨.establish, "市、县级人民政府", "数字化城市管理平台"⟩
theorem rule_48202f8019e7_46 (e : Evidence) :
    review check_48202f8019e7_46 e = .missing ↔ gap check_48202f8019e7_46 e :=
  gap_iff check_48202f8019e7_46 e
example : tests check_48202f8019e7_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十八条（节选）　市、县级人民政府应当建立城市管理执法保障机制，
建立或设立事项
-/
def check_48202f8019e7_48 : Rule := ⟨.establish, "市、县级人民政府", "城市管理执法保障机制"⟩
theorem rule_48202f8019e7_48 (e : Evidence) :
    review check_48202f8019e7_48 e = .missing ↔ gap check_48202f8019e7_48 e :=
  gap_iff check_48202f8019e7_48 e
example : tests check_48202f8019e7_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当健全养老服务人才培养引进、激励评价机制。
健全或完善事项
-/
def check_045075261cb0_23 : Rule := ⟨.improve, "市、县（市、区）人民政府", "养老服务人才培养引进、激励评价机制"⟩
theorem rule_045075261cb0_23 (e : Evidence) :
    review check_045075261cb0_23 e = .missing ↔ gap check_045075261cb0_23 e :=
  gap_iff check_045075261cb0_23 e
example : tests check_045075261cb0_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三十条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ee2f43aacf4d_30 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_ee2f43aacf4d_30 (e : Evidence) :
    review check_ee2f43aacf4d_30 e = .missing ↔ gap check_ee2f43aacf4d_30 e :=
  gap_iff check_ee2f43aacf4d_30 e
example : tests check_ee2f43aacf4d_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三十五条（节选）　国家机关、人民团体、企事业单位、社会组织和基层群众性自治组织应当将文明行为规范纳入本单位入职培训、岗位培训内容。
纳入或列入事项
-/
def check_ee2f43aacf4d_35 : Rule := ⟨.includeIn "本单位入职培训、岗位培训内容", "国家机关、人民团体、企事业单位、社会组织和基层群众性自治组织", "文明行为规范"⟩
theorem rule_ee2f43aacf4d_35 (e : Evidence) :
    review check_ee2f43aacf4d_35 e = .missing ↔ gap check_ee2f43aacf4d_35 e :=
  gap_iff check_ee2f43aacf4d_35 e
example : tests check_ee2f43aacf4d_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第八条（节选）　市人民政府应当将民宿发展纳入文化和旅游发展规划，
纳入或列入事项
-/
def check_ceaa559ef4f6_8 : Rule := ⟨.includeIn "文化和旅游发展规划", "市人民政府", "民宿发展"⟩
theorem rule_ceaa559ef4f6_8 (e : Evidence) :
    review check_ceaa559ef4f6_8 e = .missing ↔ gap check_ceaa559ef4f6_8 e :=
  gap_iff check_ceaa559ef4f6_8 e
example : tests check_ceaa559ef4f6_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将民宿纳入年度旅游宣传推广计划，
纳入或列入事项
-/
def check_ceaa559ef4f6_12 : Rule := ⟨.includeIn "年度旅游宣传推广计划", "市、县（市、区）人民政府", "民宿"⟩
theorem rule_ceaa559ef4f6_12 (e : Evidence) :
    review check_ceaa559ef4f6_12 e = .missing ↔ gap check_ceaa559ef4f6_12 e :=
  gap_iff check_ceaa559ef4f6_12 e
example : tests check_ceaa559ef4f6_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第二十二条（节选）　市管理处应当建立用水监控管理系统，
建立或设立事项
-/
def check_0ce4f9a2b610_22 : Rule := ⟨.establish, "市管理处", "用水监控管理系统"⟩
theorem rule_0ce4f9a2b610_22 (e : Evidence) :
    review check_0ce4f9a2b610_22 e = .missing ↔ gap check_0ce4f9a2b610_22 e :=
  gap_iff check_0ce4f9a2b610_22 e
example : tests check_0ce4f9a2b610_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第二十六条（节选）　泾县人民政府文化、信息化主管部门应当建立完善宣纸产品信息数据库，
建立与健全事项
-/
def check_408092141103_26 : Rule := ⟨.both, "泾县人民政府文化、信息化主管部门", "宣纸产品信息数据库"⟩
theorem rule_408092141103_26 (e : Evidence) :
    review check_408092141103_26 e = .missing ↔ gap check_408092141103_26 e :=
  gap_iff check_408092141103_26 e
example : tests check_408092141103_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
