import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十一条（节选）　市、县（市）区、乡（镇）人民政府应当实施高标准农田建设工程，
实施事项
-/
def check_d99aee4c0f45_11 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", .implement, "高标准农田建设工程"⟩
theorem rule_d99aee4c0f45_11 (e : Evidence) :
    review check_d99aee4c0f45_11 e = .missing ↔ gap check_d99aee4c0f45_11 e :=
  gap_iff check_d99aee4c0f45_11 e
example : tests check_d99aee4c0f45_11 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十三条（节选）　市、县（市）区、乡（镇）人民政府应当加强农业种质资源保护利用和种质资源库建设，
加强工作
-/
def check_d99aee4c0f45_13 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", .strengthen, "农业种质资源保护利用和种质资源库建设"⟩
theorem rule_d99aee4c0f45_13 (e : Evidence) :
    review check_d99aee4c0f45_13 e = .missing ↔ gap check_d99aee4c0f45_13 e :=
  gap_iff check_d99aee4c0f45_13 e
example : tests check_d99aee4c0f45_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十条（节选）　市、县（市）区人民政府应当加强农村住房建设、管理和服务，
加强工作
-/
def check_d99aee4c0f45_30 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "农村住房建设、管理和服务"⟩
theorem rule_d99aee4c0f45_30 (e : Evidence) :
    review check_d99aee4c0f45_30 e = .missing ↔ gap check_d99aee4c0f45_30 e :=
  gap_iff check_d99aee4c0f45_30 e
example : tests check_d99aee4c0f45_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十四条（节选）　市、县（市）区、乡（镇）人民政府应当加强乡村思想道德和文化阵地建设，
加强工作
-/
def check_d99aee4c0f45_44 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", .strengthen, "乡村思想道德和文化阵地建设"⟩
theorem rule_d99aee4c0f45_44 (e : Evidence) :
    review check_d99aee4c0f45_44 e = .missing ↔ gap check_d99aee4c0f45_44 e :=
  gap_iff check_d99aee4c0f45_44 e
example : tests check_d99aee4c0f45_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十五条（节选）　市、县（市）区、乡（镇）人民政府和有关部门应当组织开展新时代文明实践活动，
组织开展活动
-/
def check_d99aee4c0f45_45 : Rule := ⟨"市、县（市）区、乡（镇）人民政府和有关部门", .organizeConduct, "新时代文明实践活动"⟩
theorem rule_d99aee4c0f45_45 (e : Evidence) :
    review check_d99aee4c0f45_45 e = .missing ↔ gap check_d99aee4c0f45_45 e :=
  gap_iff check_d99aee4c0f45_45 e
example : tests check_d99aee4c0f45_45 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第十一条（节选）　市、县（市）区人民政府应当加强人力资源市场建设，
加强工作
-/
def check_fd0676113048_11 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "人力资源市场建设"⟩
theorem rule_fd0676113048_11 (e : Evidence) :
    review check_fd0676113048_11 e = .missing ↔ gap check_fd0676113048_11 e :=
  gap_iff check_fd0676113048_11 e
example : tests check_fd0676113048_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三十一条（节选）　市、县（市）区人民政府应当加强对社会工作人才培养支持，
加强工作
-/
def check_fd0676113048_31 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对社会工作人才培养支持"⟩
theorem rule_fd0676113048_31 (e : Evidence) :
    review check_fd0676113048_31 e = .missing ↔ gap check_fd0676113048_31 e :=
  gap_iff check_fd0676113048_31 e
example : tests check_fd0676113048_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十五条（节选）　市人民政府应当组织对全市人才政策进行综合评估，
组织活动
-/
def check_fd0676113048_55 : Rule := ⟨"市人民政府", .organize, "对全市人才政策进行综合评估"⟩
theorem rule_fd0676113048_55 (e : Evidence) :
    review check_fd0676113048_55 e = .missing ↔ gap check_fd0676113048_55 e :=
  gap_iff check_fd0676113048_55 e
example : tests check_fd0676113048_55 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第三十二条（节选）　专门委员会组成人员应当加强理论学习，
加强工作
-/
def check_0aaffe2a5415_32 : Rule := ⟨"专门委员会组成人员", .strengthen, "理论学习"⟩
theorem rule_0aaffe2a5415_32 (e : Evidence) :
    review check_0aaffe2a5415_32 e = .missing ↔ gap check_0aaffe2a5415_32 e :=
  gap_iff check_0aaffe2a5415_32 e
example : tests check_0aaffe2a5415_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第三十六条（节选）　专门委员会应当加强同省人民代表大会有关专门委员会的联系，
加强工作
-/
def check_0aaffe2a5415_36 : Rule := ⟨"专门委员会", .strengthen, "同省人民代表大会有关专门委员会的联系"⟩
theorem rule_0aaffe2a5415_36 (e : Evidence) :
    review check_0aaffe2a5415_36 e = .missing ↔ gap check_0aaffe2a5415_36 e :=
  gap_iff check_0aaffe2a5415_36 e
example : tests check_0aaffe2a5415_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对优化营商环境工作的领导，
加强工作
-/
def check_45549668c7df_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对优化营商环境工作的领导"⟩
theorem rule_45549668c7df_4 (e : Evidence) :
    review check_45549668c7df_4 e = .missing ↔ gap check_45549668c7df_4 e :=
  gap_iff check_45549668c7df_4 e
example : tests check_45549668c7df_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十六条（节选）　市、县（市）区人民政府应当加强政务服务窗口规范化设置。
加强工作
-/
def check_45549668c7df_26 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "政务服务窗口规范化设置"⟩
theorem rule_45549668c7df_26 (e : Evidence) :
    review check_45549668c7df_26 e = .missing ↔ gap check_45549668c7df_26 e :=
  gap_iff check_45549668c7df_26 e
example : tests check_45549668c7df_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四十二条（节选）　市、县（市）区人民政府应当加强公共基础设施规划和建设，
加强工作
-/
def check_45549668c7df_42 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "公共基础设施规划和建设"⟩
theorem rule_45549668c7df_42 (e : Evidence) :
    review check_45549668c7df_42 e = .missing ↔ gap check_45549668c7df_42 e :=
  gap_iff check_45549668c7df_42 e
example : tests check_45549668c7df_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四十三条（节选）　市、县（市）区人民政府应当加强数据资源整合和安全保护。
加强工作
-/
def check_45549668c7df_43 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "数据资源整合和安全保护"⟩
theorem rule_45549668c7df_43 (e : Evidence) :
    review check_45549668c7df_43 e = .missing ↔ gap check_45549668c7df_43 e :=
  gap_iff check_45549668c7df_43 e
example : tests check_45549668c7df_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十七条（节选）　市、县（市）区人民政府及其有关部门应当加强组织领导，
加强工作
-/
def check_45549668c7df_77 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "组织领导"⟩
theorem rule_45549668c7df_77 (e : Evidence) :
    review check_45549668c7df_77 e = .missing ↔ gap check_45549668c7df_77 e :=
  gap_iff check_45549668c7df_77 e
example : tests check_45549668c7df_77 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对供水工作的领导，
加强工作
-/
def check_7b8391d0e3f8_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对供水工作的领导"⟩
theorem rule_7b8391d0e3f8_4 (e : Evidence) :
    review check_7b8391d0e3f8_4 e = .missing ↔ gap check_7b8391d0e3f8_4 e :=
  gap_iff check_7b8391d0e3f8_4 e
example : tests check_7b8391d0e3f8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三条（节选）　市、县（市）区人民政府应当加强对促进中小企业发展工作的领导，
加强工作
-/
def check_4fb0b796d6ac_3 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对促进中小企业发展工作的领导"⟩
theorem rule_4fb0b796d6ac_3 (e : Evidence) :
    review check_4fb0b796d6ac_3 e = .missing ↔ gap check_4fb0b796d6ac_3 e :=
  gap_iff check_4fb0b796d6ac_3 e
example : tests check_4fb0b796d6ac_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十一条（节选）　市、县（市）区人民政府应当加强中小企业科技创新支持。
加强工作
-/
def check_4fb0b796d6ac_21 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "中小企业科技创新支持"⟩
theorem rule_4fb0b796d6ac_21 (e : Evidence) :
    review check_4fb0b796d6ac_21 e = .missing ↔ gap check_4fb0b796d6ac_21 e :=
  gap_iff check_4fb0b796d6ac_21 e
example : tests check_4fb0b796d6ac_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十三条（节选）　市、县（市）区人民政府应当加强创新平台建设，
加强工作
-/
def check_4fb0b796d6ac_23 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "创新平台建设"⟩
theorem rule_4fb0b796d6ac_23 (e : Evidence) :
    review check_4fb0b796d6ac_23 e = .missing ↔ gap check_4fb0b796d6ac_23 e :=
  gap_iff check_4fb0b796d6ac_23 e
example : tests check_4fb0b796d6ac_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第三十一条（节选）　市、县（市）区人民政府应当加强养犬管理执法队伍建设，
加强工作
-/
def check_f608e370159b_31 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "养犬管理执法队伍建设"⟩
theorem rule_f608e370159b_31 (e : Evidence) :
    review check_f608e370159b_31 e = .missing ↔ gap check_f608e370159b_31 e :=
  gap_iff check_f608e370159b_31 e
example : tests check_f608e370159b_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第三十二条（节选）　县（市）区人民政府应当开展辖区内老年人基本信息统计，
开展活动
-/
def check_1f7058b70cb9_32 : Rule := ⟨"县（市）区人民政府", .conduct, "辖区内老年人基本信息统计"⟩
theorem rule_1f7058b70cb9_32 (e : Evidence) :
    review check_1f7058b70cb9_32 e = .missing ↔ gap check_1f7058b70cb9_32 e :=
  gap_iff check_1f7058b70cb9_32 e
example : tests check_1f7058b70cb9_32 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第七十七条（节选）　市、县（市）区人民政府应当组织公安、市场监督管理、卫生健康、民政等相关部门，
组织活动
-/
def check_1f7058b70cb9_77 : Rule := ⟨"市、县（市）区人民政府", .organize, "公安、市场监督管理、卫生健康、民政等相关部门"⟩
theorem rule_1f7058b70cb9_77 (e : Evidence) :
    review check_1f7058b70cb9_77 e = .missing ↔ gap check_1f7058b70cb9_77 e :=
  gap_iff check_1f7058b70cb9_77 e
example : tests check_1f7058b70cb9_77 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对农业机械化工作的领导，
加强工作
-/
def check_9a302beea501_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对农业机械化工作的领导"⟩
theorem rule_9a302beea501_4 (e : Evidence) :
    review check_9a302beea501_4 e = .missing ↔ gap check_9a302beea501_4 e :=
  gap_iff check_9a302beea501_4 e
example : tests check_9a302beea501_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第十三条（节选）　市、县（市）区人民政府应当组织开展对历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段、历史建筑等各类保护对象的普查工作，
组织开展活动
-/
def check_f7ea3c4dc2b8_13 : Rule := ⟨"市、县（市）区人民政府", .organizeConduct, "对历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段、历史建筑等各类保护对象的普查工作"⟩
theorem rule_f7ea3c4dc2b8_13 (e : Evidence) :
    review check_f7ea3c4dc2b8_13 e = .missing ↔ gap check_f7ea3c4dc2b8_13 e :=
  gap_iff check_f7ea3c4dc2b8_13 e
example : tests check_f7ea3c4dc2b8_13 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第十三条（节选）　市、县（市）区人民政府应当组织规划和自然资源、建设、住房保障和房屋管理、房屋征收等有关部门，
组织活动
-/
def check_71d2fef7b361_13 : Rule := ⟨"市、县（市）区人民政府", .organize, "规划和自然资源、建设、住房保障和房屋管理、房屋征收等有关部门"⟩
theorem rule_71d2fef7b361_13 (e : Evidence) :
    review check_71d2fef7b361_13 e = .missing ↔ gap check_71d2fef7b361_13 e :=
  gap_iff check_71d2fef7b361_13 e
example : tests check_71d2fef7b361_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第五条（节选）　市、县（市）区人民政府应当加强对社区治理工作的领导，
加强工作
-/
def check_913c11d90d70_5 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对社区治理工作的领导"⟩
theorem rule_913c11d90d70_5 (e : Evidence) :
    review check_913c11d90d70_5 e = .missing ↔ gap check_913c11d90d70_5 e :=
  gap_iff check_913c11d90d70_5 e
example : tests check_913c11d90d70_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第三十条（节选）　市、县（市）区人民政府应当加强对物业管理工作的领导，
加强工作
-/
def check_913c11d90d70_30 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对物业管理工作的领导"⟩
theorem rule_913c11d90d70_30 (e : Evidence) :
    review check_913c11d90d70_30 e = .missing ↔ gap check_913c11d90d70_30 e :=
  gap_iff check_913c11d90d70_30 e
example : tests check_913c11d90d70_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第六十五条（节选）　市、县（市）、区人民政府以及城乡规划主管部门应当加强对城乡规划编制、审批、实施、修改的监督检查。
加强工作
-/
def check_5152916e18a2_65 : Rule := ⟨"市、县（市）、区人民政府以及城乡规划主管部门", .strengthen, "对城乡规划编制、审批、实施、修改的监督检查"⟩
theorem rule_5152916e18a2_65 (e : Evidence) :
    review check_5152916e18a2_65 e = .missing ↔ gap check_5152916e18a2_65 e :=
  gap_iff check_5152916e18a2_65 e
example : tests check_5152916e18a2_65 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第六条（节选）　市、县（市）、双阳区、九台区人民政府应当加强对城建档案工作的领导，
加强工作
-/
def check_36271675561a_6 : Rule := ⟨"市、县（市）、双阳区、九台区人民政府", .strengthen, "对城建档案工作的领导"⟩
theorem rule_36271675561a_6 (e : Evidence) :
    review check_36271675561a_6 e = .missing ↔ gap check_36271675561a_6 e :=
  gap_iff check_36271675561a_6 e
example : tests check_36271675561a_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第六条（节选）　市、区人民政府及其有关部门应当加强对城市管理工作的宣传教育，
加强工作
-/
def check_0b4d06f02c98_6 : Rule := ⟨"市、区人民政府及其有关部门", .strengthen, "对城市管理工作的宣传教育"⟩
theorem rule_0b4d06f02c98_6 (e : Evidence) :
    review check_0b4d06f02c98_6 e = .missing ↔ gap check_0b4d06f02c98_6 e :=
  gap_iff check_0b4d06f02c98_6 e
example : tests check_0b4d06f02c98_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第六条（节选）　市、区人民政府应当加强城市绿化的科学研究,促进成果转化，
加强工作
-/
def check_6bf7c35e6774_6 : Rule := ⟨"市、区人民政府", .strengthen, "城市绿化的科学研究,促进成果转化"⟩
theorem rule_6bf7c35e6774_6 (e : Evidence) :
    review check_6bf7c35e6774_6 e = .missing ↔ gap check_6bf7c35e6774_6 e :=
  gap_iff check_6bf7c35e6774_6 e
example : tests check_6bf7c35e6774_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第二十条（节选）　园林绿化主管部门应当加强生产绿地的建设，
加强工作
-/
def check_6bf7c35e6774_20 : Rule := ⟨"园林绿化主管部门", .strengthen, "生产绿地的建设"⟩
theorem rule_6bf7c35e6774_20 (e : Evidence) :
    review check_6bf7c35e6774_20 e = .missing ↔ gap check_6bf7c35e6774_20 e :=
  gap_iff check_6bf7c35e6774_20 e
example : tests check_6bf7c35e6774_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十三条（节选）　国家机关、群团组织、企业事业单位、基层群众性自治组织和其他组织应当加强对女干部的培养，
加强工作
-/
def check_9f45e7c83c59_13 : Rule := ⟨"国家机关、群团组织、企业事业单位、基层群众性自治组织和其他组织", .strengthen, "对女干部的培养"⟩
theorem rule_9f45e7c83c59_13 (e : Evidence) :
    review check_9f45e7c83c59_13 e = .missing ↔ gap check_9f45e7c83c59_13 e :=
  gap_iff check_9f45e7c83c59_13 e
example : tests check_9f45e7c83c59_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第四十八条（节选）　市、县（市）区人民政府应当加强安全生产信用体系建设。
加强工作
-/
def check_df78ac8642fc_48 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "安全生产信用体系建设"⟩
theorem rule_df78ac8642fc_48 (e : Evidence) :
    review check_df78ac8642fc_48 e = .missing ↔ gap check_df78ac8642fc_48 e :=
  gap_iff check_df78ac8642fc_48 e
example : tests check_df78ac8642fc_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第八条（节选）　市、县（市）区人民政府应当加强市容和环境卫生基础设施建设，
加强工作
-/
def check_19bd959a2791_8 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "市容和环境卫生基础设施建设"⟩
theorem rule_19bd959a2791_8 (e : Evidence) :
    review check_19bd959a2791_8 e = .missing ↔ gap check_19bd959a2791_8 e :=
  gap_iff check_19bd959a2791_8 e
example : tests check_19bd959a2791_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第三十九条（节选）　市、县（市）区人民政府应当加强对清除冰雪工作的组织领导，
加强工作
-/
def check_19bd959a2791_39 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对清除冰雪工作的组织领导"⟩
theorem rule_19bd959a2791_39 (e : Evidence) :
    review check_19bd959a2791_39 e = .missing ↔ gap check_19bd959a2791_39 e :=
  gap_iff check_19bd959a2791_39 e
example : tests check_19bd959a2791_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十九条（节选）　市、县（市）区人民政府应当加强革命遗址、纪念设施和爱国主义教育基地等红色旅游资源保护，
加强工作
-/
def check_a355a167776d_29 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "革命遗址、纪念设施和爱国主义教育基地等红色旅游资源保护"⟩
theorem rule_a355a167776d_29 (e : Evidence) :
    review check_a355a167776d_29 e = .missing ↔ gap check_a355a167776d_29 e :=
  gap_iff check_a355a167776d_29 e
example : tests check_a355a167776d_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第八条（节选）　市、县（市）、区人民政府应当加强对档案征集工作的领导，
加强工作
-/
def check_7edb59493f97_8 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对档案征集工作的领导"⟩
theorem rule_7edb59493f97_8 (e : Evidence) :
    review check_7edb59493f97_8 e = .missing ↔ gap check_7edb59493f97_8 e :=
  gap_iff check_7edb59493f97_8 e
example : tests check_7edb59493f97_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十一条（节选）　市、县（市）区人民政府应当组织气象等有关部门对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展普查，
组织活动
-/
def check_496f77c7568f_11 : Rule := ⟨"市、县（市）区人民政府", .organize, "气象等有关部门对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展普查"⟩
theorem rule_496f77c7568f_11 (e : Evidence) :
    review check_496f77c7568f_11 e = .missing ↔ gap check_496f77c7568f_11 e :=
  gap_iff check_496f77c7568f_11 e
example : tests check_496f77c7568f_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十六条（节选）　市、县（市）区人民政府应当组织气象、应急管理等部门根据气象灾害性质特点、气象灾害风险评估结果等，
组织活动
-/
def check_496f77c7568f_16 : Rule := ⟨"市、县（市）区人民政府", .organize, "气象、应急管理等部门根据气象灾害性质特点、气象灾害风险评估结果等"⟩
theorem rule_496f77c7568f_16 (e : Evidence) :
    review check_496f77c7568f_16 e = .missing ↔ gap check_496f77c7568f_16 e :=
  gap_iff check_496f77c7568f_16 e
example : tests check_496f77c7568f_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十四条（节选）　市、县（市）区人民政府应当加强对雷电灾害防御工作的领导，
加强工作
-/
def check_496f77c7568f_24 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对雷电灾害防御工作的领导"⟩
theorem rule_496f77c7568f_24 (e : Evidence) :
    review check_496f77c7568f_24 e = .missing ↔ gap check_496f77c7568f_24 e :=
  gap_iff check_496f77c7568f_24 e
example : tests check_496f77c7568f_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第二十九条（节选）　市、县（市）区人民政府应当加强对人工影响天气工作的领导，
加强工作
-/
def check_496f77c7568f_29 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对人工影响天气工作的领导"⟩
theorem rule_496f77c7568f_29 (e : Evidence) :
    review check_496f77c7568f_29 e = .missing ↔ gap check_496f77c7568f_29 e :=
  gap_iff check_496f77c7568f_29 e
example : tests check_496f77c7568f_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第三条（节选）　市、县（市）、双阳区、九台区人民政府应当加强对水土保持工作的统一领导，
加强工作
-/
def check_1bdda1a1df97_3 : Rule := ⟨"市、县（市）、双阳区、九台区人民政府", .strengthen, "对水土保持工作的统一领导"⟩
theorem rule_1bdda1a1df97_3 (e : Evidence) :
    review check_1bdda1a1df97_3 e = .missing ↔ gap check_1bdda1a1df97_3 e :=
  gap_iff check_1bdda1a1df97_3 e
example : tests check_1bdda1a1df97_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十一条（节选）　市、区人民政府应当加强对燃气安全监管工作的领导。
加强工作
-/
def check_efdbfeede6b7_51 : Rule := ⟨"市、区人民政府", .strengthen, "对燃气安全监管工作的领导"⟩
theorem rule_efdbfeede6b7_51 (e : Evidence) :
    review check_efdbfeede6b7_51 e = .missing ↔ gap check_efdbfeede6b7_51 e :=
  gap_iff check_efdbfeede6b7_51 e
example : tests check_efdbfeede6b7_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第三条（节选）　市、县（市）区人民政府及开发区管理机构应当加强对电梯安全工作的领导，
加强工作
-/
def check_e17ad2032e30_3 : Rule := ⟨"市、县（市）区人民政府及开发区管理机构", .strengthen, "对电梯安全工作的领导"⟩
theorem rule_e17ad2032e30_3 (e : Evidence) :
    review check_e17ad2032e30_3 e = .missing ↔ gap check_e17ad2032e30_3 e :=
  gap_iff check_e17ad2032e30_3 e
example : tests check_e17ad2032e30_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对知识产权保护与促进工作的领导，
加强工作
-/
def check_1aab154be14b_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对知识产权保护与促进工作的领导"⟩
theorem rule_1aab154be14b_4 (e : Evidence) :
    review check_1aab154be14b_4 e = .missing ↔ gap check_1aab154be14b_4 e :=
  gap_iff check_1aab154be14b_4 e
example : tests check_1aab154be14b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十六条（节选）　市、县（市）区人民政府应当加强科技企业家队伍建设，
加强工作
-/
def check_61cff7ee9619_46 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "科技企业家队伍建设"⟩
theorem rule_61cff7ee9619_46 (e : Evidence) :
    review check_61cff7ee9619_46 e = .missing ↔ gap check_61cff7ee9619_46 e :=
  gap_iff check_61cff7ee9619_46 e
example : tests check_61cff7ee9619_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第五条（节选）　市、县（市）区、乡（镇）人民政府应当加强对统计工作的组织领导，
加强工作
-/
def check_b878de13e74a_5 : Rule := ⟨"市、县（市）区、乡（镇）人民政府", .strengthen, "对统计工作的组织领导"⟩
theorem rule_b878de13e74a_5 (e : Evidence) :
    review check_b878de13e74a_5 e = .missing ↔ gap check_b878de13e74a_5 e :=
  gap_iff check_b878de13e74a_5 e
example : tests check_b878de13e74a_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第六条（节选）　市、县（市）区人民政府统计机构和有关部门应当加强统计科学研究，
加强工作
-/
def check_b878de13e74a_6 : Rule := ⟨"市、县（市）区人民政府统计机构和有关部门", .strengthen, "统计科学研究"⟩
theorem rule_b878de13e74a_6 (e : Evidence) :
    review check_b878de13e74a_6 e = .missing ↔ gap check_b878de13e74a_6 e :=
  gap_iff check_b878de13e74a_6 e
example : tests check_b878de13e74a_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第十五条（节选）　作为统计调查对象的国家机关、企业事业单位和其他组织应当加强统计基础工作建设，
加强工作
-/
def check_b878de13e74a_15 : Rule := ⟨"作为统计调查对象的国家机关、企业事业单位和其他组织", .strengthen, "统计基础工作建设"⟩
theorem rule_b878de13e74a_15 (e : Evidence) :
    review check_b878de13e74a_15 e = .missing ↔ gap check_b878de13e74a_15 e :=
  gap_iff check_b878de13e74a_15 e
example : tests check_b878de13e74a_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对肉品管理工作的领导，
加强工作
-/
def check_d77b6c85b624_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对肉品管理工作的领导"⟩
theorem rule_d77b6c85b624_4 (e : Evidence) :
    review check_d77b6c85b624_4 e = .missing ↔ gap check_d77b6c85b624_4 e :=
  gap_iff check_d77b6c85b624_4 e
example : tests check_d77b6c85b624_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第二十七条（节选）　市、县（市）区人民政府应当加强对公共供水系统运行的监督管理，
加强工作
-/
def check_3cc866b87cd9_27 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对公共供水系统运行的监督管理"⟩
theorem rule_3cc866b87cd9_27 (e : Evidence) :
    review check_3cc866b87cd9_27 e = .missing ↔ gap check_3cc866b87cd9_27 e :=
  gap_iff check_3cc866b87cd9_27 e
example : tests check_3cc866b87cd9_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第四十二条（节选）　市、县（市）区人民政府应当加强街道办事处信息化建设，
加强工作
-/
def check_f05c7bb461dc_42 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "街道办事处信息化建设"⟩
theorem rule_f05c7bb461dc_42 (e : Evidence) :
    review check_f05c7bb461dc_42 e = .missing ↔ gap check_f05c7bb461dc_42 e :=
  gap_iff check_f05c7bb461dc_42 e
example : tests check_f05c7bb461dc_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对野生动物保护工作的领导，
加强工作
-/
def check_0c94c44f86b9_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对野生动物保护工作的领导"⟩
theorem rule_0c94c44f86b9_4 (e : Evidence) :
    review check_0c94c44f86b9_4 e = .missing ↔ gap check_0c94c44f86b9_4 e :=
  gap_iff check_0c94c44f86b9_4 e
example : tests check_0c94c44f86b9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第十一条（节选）　市、县（市）区人民政府应当组织集中的宣传教育活动。
组织活动
-/
def check_0c94c44f86b9_11 : Rule := ⟨"市、县（市）区人民政府", .organize, "集中的宣传教育活动"⟩
theorem rule_0c94c44f86b9_11 (e : Evidence) :
    review check_0c94c44f86b9_11 e = .missing ↔ gap check_0c94c44f86b9_11 e :=
  gap_iff check_0c94c44f86b9_11 e
example : tests check_0c94c44f86b9_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第二十九条（节选）　市人民政府应当加强对预算外资金的管理，
加强工作
-/
def check_977e3322a93b_29 : Rule := ⟨"市人民政府", .strengthen, "对预算外资金的管理"⟩
theorem rule_977e3322a93b_29 (e : Evidence) :
    review check_977e3322a93b_29 e = .missing ↔ gap check_977e3322a93b_29 e :=
  gap_iff check_977e3322a93b_29 e
example : tests check_977e3322a93b_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第十四条（节选）　市、县（市）区人民政府应当加强保护区、准保护区和保护范围内的生态环境综合整治，
加强工作
-/
def check_5c11ad1a5271_14 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "保护区、准保护区和保护范围内的生态环境综合整治"⟩
theorem rule_5c11ad1a5271_14 (e : Evidence) :
    review check_5c11ad1a5271_14 e = .missing ↔ gap check_5c11ad1a5271_14 e :=
  gap_iff check_5c11ad1a5271_14 e
example : tests check_5c11ad1a5271_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第二十四条（节选）　市、县（市）区人民政府应当加强保护区外调水沿线及湖库汇水区污染综合治理；
加强工作
-/
def check_5c11ad1a5271_24 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "保护区外调水沿线及湖库汇水区污染综合治理"⟩
theorem rule_5c11ad1a5271_24 (e : Evidence) :
    review check_5c11ad1a5271_24 e = .missing ↔ gap check_5c11ad1a5271_24 e :=
  gap_iff check_5c11ad1a5271_24 e
example : tests check_5c11ad1a5271_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
