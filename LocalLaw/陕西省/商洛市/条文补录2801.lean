import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三十六条（节选）　建设单位在招标过程中应当听取当地物业服务行业协会的意见和建议。
听取职责核对
-/
def check_fce4f4cb8ec2_36 : Rule := ⟨"建设单位在招标过程中", .procedure, "听取", "当地物业服务行业协会的意见和建议"⟩
theorem rule_fce4f4cb8ec2_36 (e : Evidence) :
    review check_fce4f4cb8ec2_36 e = .met ↔ fulfilled check_fce4f4cb8ec2_36 e :=
  met_iff check_fce4f4cb8ec2_36 e
example : tests check_fce4f4cb8ec2_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第六条（节选）　村民（居民）委员会应当配合县（区）、镇人民政府、街道办事处做好农村居民饮水安全的相关工作。
配合职责核对
-/
def check_fa45f9e20bd7_6 : Rule := ⟨"村民（居民）委员会", .assistance, "配合", "县（区）、镇人民政府、街道办事处做好农村居民饮水安全的相关工作"⟩
theorem rule_fa45f9e20bd7_6 (e : Evidence) :
    review check_fa45f9e20bd7_6 e = .met ↔ fulfilled check_fa45f9e20bd7_6 e :=
  met_iff check_fa45f9e20bd7_6 e
example : tests check_fa45f9e20bd7_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十一条（节选）　专门委员会和常务委员会工作委员会进行立法调研，应当邀请有关的代表参加。
邀请职责核对
-/
def check_00137d7bc0d4_11 : Rule := ⟨"专门委员会和常务委员会工作委员会进行立法调研，", .procedure, "邀请", "有关的代表参加"⟩
theorem rule_00137d7bc0d4_11 (e : Evidence) :
    review check_00137d7bc0d4_11 e = .met ↔ fulfilled check_00137d7bc0d4_11 e :=
  met_iff check_00137d7bc0d4_11 e
example : tests check_00137d7bc0d4_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_00137d7bc0d4_13 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_00137d7bc0d4_13 (e : Evidence) :
    review check_00137d7bc0d4_13 e = .met ↔ fulfilled check_00137d7bc0d4_13 e :=
  met_iff check_00137d7bc0d4_13 e
example : tests check_00137d7bc0d4_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十九条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_00137d7bc0d4_29 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_00137d7bc0d4_29 (e : Evidence) :
    review check_00137d7bc0d4_29 e = .met ↔ fulfilled check_00137d7bc0d4_29 e :=
  met_iff check_00137d7bc0d4_29 e
example : tests check_00137d7bc0d4_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第五十七条（节选）　市人民代表大会有关的专门委员会、常务委员会办公室和有关的工作委员会应当督促立法规划、立法计划落实。
督促职责核对
-/
def check_00137d7bc0d4_57 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会办公室和有关的工作委员会", .procedure, "督促", "立法规划、立法计划落实"⟩
theorem rule_00137d7bc0d4_57 (e : Evidence) :
    review check_00137d7bc0d4_57 e = .met ↔ fulfilled check_00137d7bc0d4_57 e :=
  met_iff check_00137d7bc0d4_57 e
example : tests check_00137d7bc0d4_57 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第七条（节选）　市、县（区）人民政府应当鼓励和支持利用智能化手段，
鼓励支持职责核对
-/
def check_25738959af5e_7 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励和支持", "利用智能化手段"⟩
theorem rule_25738959af5e_7 (e : Evidence) :
    review check_25738959af5e_7 e = .met ↔ fulfilled check_25738959af5e_7 e :=
  met_iff check_25738959af5e_7 e
example : tests check_25738959af5e_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十四条（节选）　市、县（区）人民政府应当鼓励生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品，
鼓励职责核对
-/
def check_b5e6b62656eb_24 : Rule := ⟨"市、县（区）人民政府", .promotion, "鼓励", "生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_b5e6b62656eb_24 (e : Evidence) :
    review check_b5e6b62656eb_24 e = .met ↔ fulfilled check_b5e6b62656eb_24 e :=
  met_iff check_b5e6b62656eb_24 e
example : tests check_b5e6b62656eb_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第六条（节选）　市、县（区）各级国家机关，工会、共青团、妇联等群团组织、企事业单位以及其他社会组织，应当加强协作配合，
加强工作力度核对
-/
def check_230b6b215b5e_6 : Rule := ⟨"市、县（区）各级国家机关，工会、共青团、妇联等群团组织、企事业单位以及其他社会组织，", .strengthen, "加强", "协作配合"⟩
theorem rule_230b6b215b5e_6 (e : Evidence) :
    review check_230b6b215b5e_6 e = .met ↔ fulfilled check_230b6b215b5e_6 e :=
  met_iff check_230b6b215b5e_6 e
example : tests check_230b6b215b5e_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第二十九条（节选）　窗口单位、服务行业应当加强服务领域内的文明行为促进与保障设施建设，
加强工作力度核对
-/
def check_230b6b215b5e_29 : Rule := ⟨"窗口单位、服务行业", .strengthen, "加强", "服务领域内的文明行为促进与保障设施建设"⟩
theorem rule_230b6b215b5e_29 (e : Evidence) :
    review check_230b6b215b5e_29 e = .met ↔ fulfilled check_230b6b215b5e_29 e :=
  met_iff check_230b6b215b5e_29 e
example : tests check_230b6b215b5e_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第十七条（节选）　市、县（区）财政、审计、文化等部门应当加强对陕南民歌保护专项资金的监督管理，
加强工作力度核对
-/
def check_b5ce8fb7e257_17 : Rule := ⟨"市、县（区）财政、审计、文化等部门", .strengthen, "加强", "对陕南民歌保护专项资金的监督管理"⟩
theorem rule_b5ce8fb7e257_17 (e : Evidence) :
    review check_b5ce8fb7e257_17 e = .met ↔ fulfilled check_b5ce8fb7e257_17 e :=
  met_iff check_b5ce8fb7e257_17 e
example : tests check_b5ce8fb7e257_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十五条（节选）　市、县（区）文化主管部门应当组织制定数字化保护业务规范，
组织职责核对
-/
def check_3a9cfdb4771e_15 : Rule := ⟨"市、县（区）文化主管部门", .coordination, "组织", "制定数字化保护业务规范"⟩
theorem rule_3a9cfdb4771e_15 (e : Evidence) :
    review check_3a9cfdb4771e_15 e = .met ↔ fulfilled check_3a9cfdb4771e_15 e :=
  met_iff check_3a9cfdb4771e_15 e
example : tests check_3a9cfdb4771e_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
