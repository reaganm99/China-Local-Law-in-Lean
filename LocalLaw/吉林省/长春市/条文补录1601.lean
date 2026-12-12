import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十九条（节选）　净月区管委会应当完善防火制度，
健全或完善事项
-/
def check_af72032b615f_19 : Rule := ⟨.improve, "净月区管委会", "防火制度"⟩
theorem rule_af72032b615f_19 (e : Evidence) :
    review check_af72032b615f_19 e = .missing ↔ gap check_af72032b615f_19 e :=
  gap_iff check_af72032b615f_19 e
example : tests check_af72032b615f_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十一条（节选）　市、县（市）区、乡（镇）人民政府应当完善农村电子商务和快递物流体系。
健全或完善事项
-/
def check_d99aee4c0f45_21 : Rule := ⟨.improve, "市、县（市）区、乡（镇）人民政府", "农村电子商务和快递物流体系"⟩
theorem rule_d99aee4c0f45_21 (e : Evidence) :
    review check_d99aee4c0f45_21 e = .missing ↔ gap check_d99aee4c0f45_21 e :=
  gap_iff check_d99aee4c0f45_21 e
example : tests check_d99aee4c0f45_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第二十六条（节选）　市、县（市）区、乡（镇）人民政府应当建立健全有利于农民收入稳定增长的机制。
建立与健全事项
-/
def check_d99aee4c0f45_26 : Rule := ⟨.both, "市、县（市）区、乡（镇）人民政府", "有利于农民收入稳定增长的机制"⟩
theorem rule_d99aee4c0f45_26 (e : Evidence) :
    review check_d99aee4c0f45_26 e = .missing ↔ gap check_d99aee4c0f45_26 e :=
  gap_iff check_d99aee4c0f45_26 e
example : tests check_d99aee4c0f45_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第三十九条（节选）　市、县（市）区人民政府应当建立城乡一体的公共就业创业服务体系，
建立或设立事项
-/
def check_d99aee4c0f45_39 : Rule := ⟨.establish, "市、县（市）区人民政府", "城乡一体的公共就业创业服务体系"⟩
theorem rule_d99aee4c0f45_39 (e : Evidence) :
    review check_d99aee4c0f45_39 e = .missing ↔ gap check_d99aee4c0f45_39 e :=
  gap_iff check_d99aee4c0f45_39 e
example : tests check_d99aee4c0f45_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十八条（节选）　市、县（市）区、乡（镇）人民政府应当健全乡村文化保护机制。
健全或完善事项
-/
def check_d99aee4c0f45_48 : Rule := ⟨.improve, "市、县（市）区、乡（镇）人民政府", "乡村文化保护机制"⟩
theorem rule_d99aee4c0f45_48 (e : Evidence) :
    review check_d99aee4c0f45_48 e = .missing ↔ gap check_d99aee4c0f45_48 e :=
  gap_iff check_d99aee4c0f45_48 e
example : tests check_d99aee4c0f45_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十二条（节选）　市、县（市）区人民政府应当完善科技特派员制度，
健全或完善事项
-/
def check_d99aee4c0f45_52 : Rule := ⟨.improve, "市、县（市）区人民政府", "科技特派员制度"⟩
theorem rule_d99aee4c0f45_52 (e : Evidence) :
    review check_d99aee4c0f45_52 e = .missing ↔ gap check_d99aee4c0f45_52 e :=
  gap_iff check_d99aee4c0f45_52 e
example : tests check_d99aee4c0f45_52 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十七条（节选）　市、县（市）区、乡（镇）人民政府应当建立农村低收入人口帮扶机制，
建立或设立事项
-/
def check_d99aee4c0f45_57 : Rule := ⟨.establish, "市、县（市）区、乡（镇）人民政府", "农村低收入人口帮扶机制"⟩
theorem rule_d99aee4c0f45_57 (e : Evidence) :
    review check_d99aee4c0f45_57 e = .missing ↔ gap check_d99aee4c0f45_57 e :=
  gap_iff check_d99aee4c0f45_57 e
example : tests check_d99aee4c0f45_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四条（节选）　市、县（市）区人民政府应当将人才工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fd0676113048_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "人才工作"⟩
theorem rule_fd0676113048_4 (e : Evidence) :
    review check_fd0676113048_4 e = .missing ↔ gap check_fd0676113048_4 e :=
  gap_iff check_fd0676113048_4 e
example : tests check_fd0676113048_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三十三条（节选）　市、县（市）区人民政府应当建立以创新价值、能力、贡献为导向的人才评价体系，
建立或设立事项
-/
def check_fd0676113048_33 : Rule := ⟨.establish, "市、县（市）区人民政府", "以创新价值、能力、贡献为导向的人才评价体系"⟩
theorem rule_fd0676113048_33 (e : Evidence) :
    review check_fd0676113048_33 e = .missing ↔ gap check_fd0676113048_33 e :=
  gap_iff check_fd0676113048_33 e
example : tests check_fd0676113048_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十六条（节选）　国家机关、企事业单位以及其他社会组织应当建立健全公开、公平、竞争、择优的人才选拔任用制度，
建立与健全事项
-/
def check_fd0676113048_46 : Rule := ⟨.both, "国家机关、企事业单位以及其他社会组织", "公开、公平、竞争、择优的人才选拔任用制度"⟩
theorem rule_fd0676113048_46 (e : Evidence) :
    review check_fd0676113048_46 e = .missing ↔ gap check_fd0676113048_46 e :=
  gap_iff check_fd0676113048_46 e
example : tests check_fd0676113048_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十七条（节选）　市、县（市）区人民政府应当建立领导干部联系专家制度。
建立或设立事项
-/
def check_fd0676113048_47 : Rule := ⟨.establish, "市、县（市）区人民政府", "领导干部联系专家制度"⟩
theorem rule_fd0676113048_47 (e : Evidence) :
    review check_fd0676113048_47 e = .missing ↔ gap check_fd0676113048_47 e :=
  gap_iff check_fd0676113048_47 e
example : tests check_fd0676113048_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十六条（节选）　市、县（市）区人民政府应当设立人才发展专项资金，
建立或设立事项
-/
def check_fd0676113048_56 : Rule := ⟨.establish, "市、县（市）区人民政府", "人才发展专项资金"⟩
theorem rule_fd0676113048_56 (e : Evidence) :
    review check_fd0676113048_56 e = .missing ↔ gap check_fd0676113048_56 e :=
  gap_iff check_fd0676113048_56 e
example : tests check_fd0676113048_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七条（节选）　市、县（市）区人民政府应当将优化营商环境工作纳入政府绩效考核内容，
纳入或列入事项
-/
def check_45549668c7df_7 : Rule := ⟨.includeIn "政府绩效考核内容", "市、县（市）区人民政府", "优化营商环境工作"⟩
theorem rule_45549668c7df_7 (e : Evidence) :
    review check_45549668c7df_7 e = .missing ↔ gap check_45549668c7df_7 e :=
  gap_iff check_45549668c7df_7 e
example : tests check_45549668c7df_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第三十八条（节选）　市、县（市）区人民政府应当建立项目管家制度。
建立或设立事项
-/
def check_45549668c7df_38 : Rule := ⟨.establish, "市、县（市）区人民政府", "项目管家制度"⟩
theorem rule_45549668c7df_38 (e : Evidence) :
    review check_45549668c7df_38 e = .missing ↔ gap check_45549668c7df_38 e :=
  gap_iff check_45549668c7df_38 e
example : tests check_45549668c7df_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第六条（节选）　编制城市供水专项规划时应当将区域供水加压泵站建设用地纳入规划范围。
纳入或列入事项
-/
def check_7b8391d0e3f8_6 : Rule := ⟨.includeIn "规划范围", "编制城市供水专项规划时", "区域供水加压泵站建设用地"⟩
theorem rule_7b8391d0e3f8_6 (e : Evidence) :
    review check_7b8391d0e3f8_6 e = .missing ↔ gap check_7b8391d0e3f8_6 e :=
  gap_iff check_7b8391d0e3f8_6 e
example : tests check_7b8391d0e3f8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第八条（节选）　市、县（市）区人民政府应当将城市公共供水设施建设、改造及二次供水设施改造纳入城市建设年度计划。
纳入或列入事项
-/
def check_7b8391d0e3f8_8 : Rule := ⟨.includeIn "城市建设年度计划", "市、县（市）区人民政府", "城市公共供水设施建设、改造及二次供水设施改造"⟩
theorem rule_7b8391d0e3f8_8 (e : Evidence) :
    review check_7b8391d0e3f8_8 e = .missing ↔ gap check_7b8391d0e3f8_8 e :=
  gap_iff check_7b8391d0e3f8_8 e
example : tests check_7b8391d0e3f8_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第三十三条（节选）　市、县（市）区卫生健康主管部门应当建立健全饮用水水质监测制度，
建立与健全事项
-/
def check_7b8391d0e3f8_33 : Rule := ⟨.both, "市、县（市）区卫生健康主管部门", "饮用水水质监测制度"⟩
theorem rule_7b8391d0e3f8_33 (e : Evidence) :
    review check_7b8391d0e3f8_33 e = .missing ↔ gap check_7b8391d0e3f8_33 e :=
  gap_iff check_7b8391d0e3f8_33 e
example : tests check_7b8391d0e3f8_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第四十二条（节选）　市、县（市）区人民政府促进中小企业发展工作的综合管理部门应当建立中小企业联系沟通渠道，
建立或设立事项
-/
def check_4fb0b796d6ac_42 : Rule := ⟨.establish, "市、县（市）区人民政府促进中小企业发展工作的综合管理部门", "中小企业联系沟通渠道"⟩
theorem rule_4fb0b796d6ac_42 (e : Evidence) :
    review check_4fb0b796d6ac_42 e = .missing ↔ gap check_4fb0b796d6ac_42 e :=
  gap_iff check_4fb0b796d6ac_42 e
example : tests check_4fb0b796d6ac_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第七条（节选）　市、县（市）、区应当健全体育总会组织，
健全或完善事项
-/
def check_a12901c45cbf_7 : Rule := ⟨.improve, "市、县（市）、区", "体育总会组织"⟩
theorem rule_a12901c45cbf_7 (e : Evidence) :
    review check_a12901c45cbf_7 e = .missing ↔ gap check_a12901c45cbf_7 e :=
  gap_iff check_a12901c45cbf_7 e
example : tests check_a12901c45cbf_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第二十八条（节选）　市、县（市）、区体育行政部门应当将社会体育指导员纳入行业管理。
纳入或列入事项
-/
def check_a12901c45cbf_28 : Rule := ⟨.includeIn "行业管理", "市、县（市）、区体育行政部门", "社会体育指导员"⟩
theorem rule_a12901c45cbf_28 (e : Evidence) :
    review check_a12901c45cbf_28 e = .missing ↔ gap check_a12901c45cbf_28 e :=
  gap_iff check_a12901c45cbf_28 e
example : tests check_a12901c45cbf_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第五条（节选）　市、区人民政府应当将公园事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_5dd8178d2b35_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "公园事业"⟩
theorem rule_5dd8178d2b35_5 (e : Evidence) :
    review check_5dd8178d2b35_5 e = .missing ↔ gap check_5dd8178d2b35_5 e :=
  gap_iff check_5dd8178d2b35_5 e
example : tests check_5dd8178d2b35_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二十八条（节选）　市、县（市）区人民政府应当建立养犬管理服务信息综合系统，
建立或设立事项
-/
def check_f608e370159b_28 : Rule := ⟨.establish, "市、县（市）区人民政府", "养犬管理服务信息综合系统"⟩
theorem rule_f608e370159b_28 (e : Evidence) :
    review check_f608e370159b_28 e = .missing ↔ gap check_f608e370159b_28 e :=
  gap_iff check_f608e370159b_28 e
example : tests check_f608e370159b_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十八条（节选）　市、县（市）区人民政府应当建立助餐服务管理和奖补制度，
建立或设立事项
-/
def check_1f7058b70cb9_28 : Rule := ⟨.establish, "市、县（市）区人民政府", "助餐服务管理和奖补制度"⟩
theorem rule_1f7058b70cb9_28 (e : Evidence) :
    review check_1f7058b70cb9_28 e = .missing ↔ gap check_1f7058b70cb9_28 e :=
  gap_iff check_1f7058b70cb9_28 e
example : tests check_1f7058b70cb9_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第三十四条（节选）　市、县（市）区人民政府应当将农村养老服务纳入乡村振兴战略规划，
纳入或列入事项
-/
def check_1f7058b70cb9_34 : Rule := ⟨.includeIn "乡村振兴战略规划", "市、县（市）区人民政府", "农村养老服务"⟩
theorem rule_1f7058b70cb9_34 (e : Evidence) :
    review check_1f7058b70cb9_34 e = .missing ↔ gap check_1f7058b70cb9_34 e :=
  gap_iff check_1f7058b70cb9_34 e
example : tests check_1f7058b70cb9_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第四十八条（节选）　市、县（市）区人民政府应当建立健全医养康养结合工作机制，
建立与健全事项
-/
def check_1f7058b70cb9_48 : Rule := ⟨.both, "市、县（市）区人民政府", "医养康养结合工作机制"⟩
theorem rule_1f7058b70cb9_48 (e : Evidence) :
    review check_1f7058b70cb9_48 e = .missing ↔ gap check_1f7058b70cb9_48 e :=
  gap_iff check_1f7058b70cb9_48 e
example : tests check_1f7058b70cb9_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第七十二条（节选）　市、县（市）区人民政府应当建立养老服务综合监管制度，
建立或设立事项
-/
def check_1f7058b70cb9_72 : Rule := ⟨.establish, "市、县（市）区人民政府", "养老服务综合监管制度"⟩
theorem rule_1f7058b70cb9_72 (e : Evidence) :
    review check_1f7058b70cb9_72 e = .missing ↔ gap check_1f7058b70cb9_72 e :=
  gap_iff check_1f7058b70cb9_72 e
example : tests check_1f7058b70cb9_72 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十六条（节选）　乡（镇）农业机械技术推广机构，应当建立农业机械技术档案，
建立或设立事项
-/
def check_9a302beea501_26 : Rule := ⟨.establish, "乡（镇）农业机械技术推广机构，", "农业机械技术档案"⟩
theorem rule_9a302beea501_26 (e : Evidence) :
    review check_9a302beea501_26 e = .missing ↔ gap check_9a302beea501_26 e :=
  gap_iff check_9a302beea501_26 e
example : tests check_9a302beea501_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第四条（节选）　市、县（市）区人民政府应当将农村供水纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6c3174938729_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "农村供水"⟩
theorem rule_6c3174938729_4 (e : Evidence) :
    review check_6c3174938729_4 e = .missing ↔ gap check_6c3174938729_4 e :=
  gap_iff check_6c3174938729_4 e
example : tests check_6c3174938729_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第十八条（节选）　供水单位应当制定供水应急方案，
制定文件
-/
def check_6c3174938729_18 : Rule := ⟨.formulate, "供水单位", "供水应急方案"⟩
theorem rule_6c3174938729_18 (e : Evidence) :
    review check_6c3174938729_18 e = .missing ↔ gap check_6c3174938729_18 e :=
  gap_iff check_6c3174938729_18 e
example : tests check_6c3174938729_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第六条（节选）　市、县（市）区人民政府应当建立农村环境治理工作目标责任制，
建立或设立事项
-/
def check_b66879de6dcf_6 : Rule := ⟨.establish, "市、县（市）区人民政府", "农村环境治理工作目标责任制"⟩
theorem rule_b66879de6dcf_6 (e : Evidence) :
    review check_b66879de6dcf_6 e = .missing ↔ gap check_b66879de6dcf_6 e :=
  gap_iff check_b66879de6dcf_6 e
example : tests check_b66879de6dcf_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十九条（节选）　县(市)区有关部门、乡（镇）人民政府、街道办事处应当建立监督举报制度，
建立或设立事项
-/
def check_b66879de6dcf_19 : Rule := ⟨.establish, "县(市)区有关部门、乡（镇）人民政府、街道办事处", "监督举报制度"⟩
theorem rule_b66879de6dcf_19 (e : Evidence) :
    review check_b66879de6dcf_19 e = .missing ↔ gap check_b66879de6dcf_19 e :=
  gap_iff check_b66879de6dcf_19 e
example : tests check_b66879de6dcf_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第十九条（节选）　工业企业自行利用、处置本单位同一厂区内产生的危险废物，应当建立健全内部转运管理制度，
建立与健全事项
-/
def check_2f418fe841d4_19 : Rule := ⟨.both, "工业企业自行利用、处置本单位同一厂区内产生的危险废物，", "内部转运管理制度"⟩
theorem rule_2f418fe841d4_19 (e : Evidence) :
    review check_2f418fe841d4_19 e = .missing ↔ gap check_2f418fe841d4_19 e :=
  gap_iff check_2f418fe841d4_19 e
example : tests check_2f418fe841d4_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第八条（节选）　市、县（市）区人民政府应当将历史文化名城保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_f7ea3c4dc2b8_8 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市）区人民政府", "历史文化名城保护工作"⟩
theorem rule_f7ea3c4dc2b8_8 (e : Evidence) :
    review check_f7ea3c4dc2b8_8 e = .missing ↔ gap check_f7ea3c4dc2b8_8 e :=
  gap_iff check_f7ea3c4dc2b8_8 e
example : tests check_f7ea3c4dc2b8_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第八条（节选）　市、县（市）区人民政府应当建立房屋征收与补偿工作协调机制，
建立或设立事项
-/
def check_71d2fef7b361_8 : Rule := ⟨.establish, "市、县（市）区人民政府", "房屋征收与补偿工作协调机制"⟩
theorem rule_71d2fef7b361_8 (e : Evidence) :
    review check_71d2fef7b361_8 e = .missing ↔ gap check_71d2fef7b361_8 e :=
  gap_iff check_71d2fef7b361_8 e
example : tests check_71d2fef7b361_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第二十九条（节选）　市、县（市）、双阳区、九台区人民政府应当制定补助和奖励办法，
制定文件
-/
def check_71d2fef7b361_29 : Rule := ⟨.formulate, "市、县（市）、双阳区、九台区人民政府", "补助和奖励办法"⟩
theorem rule_71d2fef7b361_29 (e : Evidence) :
    review check_71d2fef7b361_29 e = .missing ↔ gap check_71d2fef7b361_29 e :=
  gap_iff check_71d2fef7b361_29 e
example : tests check_71d2fef7b361_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第十二条（节选）　市、县（市）区人民政府、开发区管理机构负责项目审批的部门，应当将抗震设防要求纳入建设工程可行性研究报告的审查内容。
纳入或列入事项
-/
def check_2a6b89065aaa_12 : Rule := ⟨.includeIn "建设工程可行性研究报告的审查内容", "市、县（市）区人民政府、开发区管理机构负责项目审批的部门，", "抗震设防要求"⟩
theorem rule_2a6b89065aaa_12 (e : Evidence) :
    review check_2a6b89065aaa_12 e = .missing ↔ gap check_2a6b89065aaa_12 e :=
  gap_iff check_2a6b89065aaa_12 e
example : tests check_2a6b89065aaa_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第二十一条（节选）　市、县（市）区人民政府应当健全社区志愿服务体系，
健全或完善事项
-/
def check_913c11d90d70_21 : Rule := ⟨.improve, "市、县（市）区人民政府", "社区志愿服务体系"⟩
theorem rule_913c11d90d70_21 (e : Evidence) :
    review check_913c11d90d70_21 e = .missing ↔ gap check_913c11d90d70_21 e :=
  gap_iff check_913c11d90d70_21 e
example : tests check_913c11d90d70_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第三十六条（节选）　城市社区应当建立定期协商、信息反馈、挂牌公示等制度，
建立或设立事项
-/
def check_913c11d90d70_36 : Rule := ⟨.establish, "城市社区", "定期协商、信息反馈、挂牌公示等制度"⟩
theorem rule_913c11d90d70_36 (e : Evidence) :
    review check_913c11d90d70_36 e = .missing ↔ gap check_913c11d90d70_36 e :=
  gap_iff check_913c11d90d70_36 e
example : tests check_913c11d90d70_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第四十一条（节选）　市、县（市）区人民政府应当将城市社区工作者队伍建设纳入本级人才发展规划，
纳入或列入事项
-/
def check_913c11d90d70_41 : Rule := ⟨.includeIn "本级人才发展规划", "市、县（市）区人民政府", "城市社区工作者队伍建设"⟩
theorem rule_913c11d90d70_41 (e : Evidence) :
    review check_913c11d90d70_41 e = .missing ↔ gap check_913c11d90d70_41 e :=
  gap_iff check_913c11d90d70_41 e
example : tests check_913c11d90d70_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第四条（节选）　市、县（市）、区人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_5152916e18a2_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（市）、区人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_5152916e18a2_4 (e : Evidence) :
    review check_5152916e18a2_4 e = .missing ↔ gap check_5152916e18a2_4 e :=
  gap_iff check_5152916e18a2_4 e
example : tests check_5152916e18a2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第五条（节选）　市、县（市）和镇、乡应当制定城市规划和镇、乡规划。
制定文件
-/
def check_5152916e18a2_5 : Rule := ⟨.formulate, "市、县（市）和镇、乡", "城市规划和镇、乡规划"⟩
theorem rule_5152916e18a2_5 (e : Evidence) :
    review check_5152916e18a2_5 e = .missing ↔ gap check_5152916e18a2_5 e :=
  gap_iff check_5152916e18a2_5 e
example : tests check_5152916e18a2_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第五条（节选）　市、县（市）、双阳区、九台区人民政府应当将城市公共汽电车客运事业发展资金纳入本级财政预算，
纳入或列入事项
-/
def check_73c706626289_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（市）、双阳区、九台区人民政府", "城市公共汽电车客运事业发展资金"⟩
theorem rule_73c706626289_5 (e : Evidence) :
    review check_73c706626289_5 e = .missing ↔ gap check_73c706626289_5 e :=
  gap_iff check_73c706626289_5 e
example : tests check_73c706626289_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第二十八条（节选）　出租汽车管理办公室和出租汽车经营企业应当建立投诉受理监督制度，
建立或设立事项
-/
def check_8fad988accee_28 : Rule := ⟨.establish, "出租汽车管理办公室和出租汽车经营企业", "投诉受理监督制度"⟩
theorem rule_8fad988accee_28 (e : Evidence) :
    review check_8fad988accee_28 e = .missing ↔ gap check_8fad988accee_28 e :=
  gap_iff check_8fad988accee_28 e
example : tests check_8fad988accee_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第二十一条（节选）　市、县（市）、双阳区、九台区人民政府应当将城建档案信息化纳入信息化发展规划，
纳入或列入事项
-/
def check_36271675561a_21 : Rule := ⟨.includeIn "信息化发展规划", "市、县（市）、双阳区、九台区人民政府", "城建档案信息化"⟩
theorem rule_36271675561a_21 (e : Evidence) :
    review check_36271675561a_21 e = .missing ↔ gap check_36271675561a_21 e :=
  gap_iff check_36271675561a_21 e
example : tests check_36271675561a_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第二十四条（节选）　受托方应当建立档案服务管理制度，
建立或设立事项
-/
def check_36271675561a_24 : Rule := ⟨.establish, "受托方", "档案服务管理制度"⟩
theorem rule_36271675561a_24 (e : Evidence) :
    review check_36271675561a_24 e = .missing ↔ gap check_36271675561a_24 e :=
  gap_iff check_36271675561a_24 e
example : tests check_36271675561a_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第二十六条（节选）　城建档案形成单位，应当建立健全档案管理制度，
建立与健全事项
-/
def check_36271675561a_26 : Rule := ⟨.both, "城建档案形成单位，", "档案管理制度"⟩
theorem rule_36271675561a_26 (e : Evidence) :
    review check_36271675561a_26 e = .missing ↔ gap check_36271675561a_26 e :=
  gap_iff check_36271675561a_26 e
example : tests check_36271675561a_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十九条（节选）　从事房地产中介服务业务，应当设立相应的房地产中介服务机构。
建立或设立事项
-/
def check_264a0976f5e9_39 : Rule := ⟨.establish, "从事房地产中介服务业务，", "相应的房地产中介服务机构"⟩
theorem rule_264a0976f5e9_39 (e : Evidence) :
    review check_264a0976f5e9_39 e = .missing ↔ gap check_264a0976f5e9_39 e :=
  gap_iff check_264a0976f5e9_39 e
example : tests check_264a0976f5e9_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第五条（节选）　市、区人民政府应当将城市管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0b4d06f02c98_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "城市管理工作"⟩
theorem rule_0b4d06f02c98_5 (e : Evidence) :
    review check_0b4d06f02c98_5 e = .missing ↔ gap check_0b4d06f02c98_5 e :=
  gap_iff check_0b4d06f02c98_5 e
example : tests check_0b4d06f02c98_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第四十三条（节选）　市、区人民政府应当建立健全城市管理的监督检查、绩效考核和责任追究制度，
建立与健全事项
-/
def check_0b4d06f02c98_43 : Rule := ⟨.both, "市、区人民政府", "城市管理的监督检查、绩效考核和责任追究制度"⟩
theorem rule_0b4d06f02c98_43 (e : Evidence) :
    review check_0b4d06f02c98_43 e = .missing ↔ gap check_0b4d06f02c98_43 e :=
  gap_iff check_0b4d06f02c98_43 e
example : tests check_0b4d06f02c98_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第五条（节选）　市、区人民政府应当将城市绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_6bf7c35e6774_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "城市绿化建设"⟩
theorem rule_6bf7c35e6774_5 (e : Evidence) :
    review check_6bf7c35e6774_5 e = .missing ↔ gap check_6bf7c35e6774_5 e :=
  gap_iff check_6bf7c35e6774_5 e
example : tests check_6bf7c35e6774_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第八条（节选）　市、区人民政府应当建立城市绿化市场化运行机制和激励机制，
建立或设立事项
-/
def check_6bf7c35e6774_8 : Rule := ⟨.establish, "市、区人民政府", "城市绿化市场化运行机制和激励机制"⟩
theorem rule_6bf7c35e6774_8 (e : Evidence) :
    review check_6bf7c35e6774_8 e = .missing ↔ gap check_6bf7c35e6774_8 e :=
  gap_iff check_6bf7c35e6774_8 e
example : tests check_6bf7c35e6774_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第十八条（节选）　各工业用水企业，应当把节约用水技术改造纳入企业技术改造计划。
纳入或列入事项
-/
def check_fcab172d4a99_18 : Rule := ⟨.includeIn "企业技术改造计划", "各工业用水企业，", "节约用水技术改造"⟩
theorem rule_fcab172d4a99_18 (e : Evidence) :
    review check_fcab172d4a99_18 e = .missing ↔ gap check_fcab172d4a99_18 e :=
  gap_iff check_fcab172d4a99_18 e
example : tests check_fcab172d4a99_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第七条（节选）　市、县（市）区妇女联合会和人民法院、人民检察院、公安机关、司法行政部门等应当建立和完善妇女权益保护协同工作机制，
建立与健全事项
-/
def check_9f45e7c83c59_7 : Rule := ⟨.both, "市、县（市）区妇女联合会和人民法院、人民检察院、公安机关、司法行政部门等", "妇女权益保护协同工作机制"⟩
theorem rule_9f45e7c83c59_7 (e : Evidence) :
    review check_9f45e7c83c59_7 e = .missing ↔ gap check_9f45e7c83c59_7 e :=
  gap_iff check_9f45e7c83c59_7 e
example : tests check_9f45e7c83c59_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十六条（节选）　幼儿园、学校、校外培训机构、残疾儿童康复机构、托育机构等密切接触女性未成年人的单位应当建立有效预防和科学处置性骚扰、性侵害的工作制度，
建立或设立事项
-/
def check_9f45e7c83c59_16 : Rule := ⟨.establish, "幼儿园、学校、校外培训机构、残疾儿童康复机构、托育机构等密切接触女性未成年人的单位", "有效预防和科学处置性骚扰、性侵害的工作制度"⟩
theorem rule_9f45e7c83c59_16 (e : Evidence) :
    review check_9f45e7c83c59_16 e = .missing ↔ gap check_9f45e7c83c59_16 e :=
  gap_iff check_9f45e7c83c59_16 e
example : tests check_9f45e7c83c59_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十九条（节选）　市、县（市）区人民政府应当建立覆盖城乡、功能完善的心理咨询服务网络，
建立或设立事项
-/
def check_9f45e7c83c59_19 : Rule := ⟨.establish, "市、县（市）区人民政府", "覆盖城乡、功能完善的心理咨询服务网络"⟩
theorem rule_9f45e7c83c59_19 (e : Evidence) :
    review check_9f45e7c83c59_19 e = .missing ↔ gap check_9f45e7c83c59_19 e :=
  gap_iff check_9f45e7c83c59_19 e
example : tests check_9f45e7c83c59_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十三条（节选）　市、县（市）区人民政府应当健全全民终身学习体系，
健全或完善事项
-/
def check_9f45e7c83c59_23 : Rule := ⟨.improve, "市、县（市）区人民政府", "全民终身学习体系"⟩
theorem rule_9f45e7c83c59_23 (e : Evidence) :
    review check_9f45e7c83c59_23 e = .missing ↔ gap check_9f45e7c83c59_23 e :=
  gap_iff check_9f45e7c83c59_23 e
example : tests check_9f45e7c83c59_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第十八条（节选）　幼儿园应当建立健全安全管理制度，
建立与健全事项
-/
def check_d9106782bc39_18 : Rule := ⟨.both, "幼儿园", "安全管理制度"⟩
theorem rule_d9106782bc39_18 (e : Evidence) :
    review check_d9106782bc39_18 e = .missing ↔ gap check_d9106782bc39_18 e :=
  gap_iff check_d9106782bc39_18 e
example : tests check_d9106782bc39_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三十五条（节选）　市、县（市）区人民政府应当建立学前教育资助制度，
建立或设立事项
-/
def check_d9106782bc39_35 : Rule := ⟨.establish, "市、县（市）区人民政府", "学前教育资助制度"⟩
theorem rule_d9106782bc39_35 (e : Evidence) :
    review check_d9106782bc39_35 e = .missing ↔ gap check_d9106782bc39_35 e :=
  gap_iff check_d9106782bc39_35 e
example : tests check_d9106782bc39_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第七条（节选）　市、县（市）区人民政府应当将安全生产监督管理的业务（事业）经费列入同级财政预算。
纳入或列入事项
-/
def check_df78ac8642fc_7 : Rule := ⟨.includeIn "同级财政预算", "市、县（市）区人民政府", "安全生产监督管理的业务（事业）经费"⟩
theorem rule_df78ac8642fc_7 (e : Evidence) :
    review check_df78ac8642fc_7 e = .missing ↔ gap check_df78ac8642fc_7 e :=
  gap_iff check_df78ac8642fc_7 e
example : tests check_df78ac8642fc_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第七条（节选）　市、县（市）、双阳区、九台区人民政府应当将巡游出租汽车综合服务区、停靠点、候客泊位、充（换）电站（桩）等服务设施纳入公共交通专项规划。
纳入或列入事项
-/
def check_b03e8c085231_7 : Rule := ⟨.includeIn "公共交通专项规划", "市、县（市）、双阳区、九台区人民政府", "巡游出租汽车综合服务区、停靠点、候客泊位、充（换）电站（桩）等服务设施"⟩
theorem rule_b03e8c085231_7 (e : Evidence) :
    review check_b03e8c085231_7 e = .missing ↔ gap check_b03e8c085231_7 e :=
  gap_iff check_b03e8c085231_7 e
example : tests check_b03e8c085231_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第四十一条（节选）　交通运输主管部门应当制定行业管理规范，
制定文件
-/
def check_b03e8c085231_41 : Rule := ⟨.formulate, "交通运输主管部门", "行业管理规范"⟩
theorem rule_b03e8c085231_41 (e : Evidence) :
    review check_b03e8c085231_41 e = .missing ↔ gap check_b03e8c085231_41 e :=
  gap_iff check_b03e8c085231_41 e
example : tests check_b03e8c085231_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第三条（节选）　市、县（市）区人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_19bd959a2791_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "市容和环境卫生事业"⟩
theorem rule_19bd959a2791_3 (e : Evidence) :
    review check_19bd959a2791_3 e = .missing ↔ gap check_19bd959a2791_3 e :=
  gap_iff check_19bd959a2791_3 e
example : tests check_19bd959a2791_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第九条（节选）　城市新区开发和旧区改造，应当把国土空间规划确定的市政设施建设项目纳入综合开发计划，
纳入或列入事项
-/
def check_232aed0c9b24_9 : Rule := ⟨.includeIn "综合开发计划", "城市新区开发和旧区改造，", "国土空间规划确定的市政设施建设项目"⟩
theorem rule_232aed0c9b24_9 (e : Evidence) :
    review check_232aed0c9b24_9 e = .missing ↔ gap check_232aed0c9b24_9 e :=
  gap_iff check_232aed0c9b24_9 e
example : tests check_232aed0c9b24_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第六条（节选）　市、县（市）人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_5308d29a92f2_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市）人民政府", "文物保护事业"⟩
theorem rule_5308d29a92f2_6 (e : Evidence) :
    review check_5308d29a92f2_6 e = .missing ↔ gap check_5308d29a92f2_6 e :=
  gap_iff check_5308d29a92f2_6 e
example : tests check_5308d29a92f2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第四十九条（节选）　市、县（市）区人民政府负责本行政区域内的旅游安全工作，应当将旅游应急管理纳入政府应急管理体系，
纳入或列入事项
-/
def check_a355a167776d_49 : Rule := ⟨.includeIn "政府应急管理体系", "市、县（市）区人民政府负责本行政区域内的旅游安全工作，", "旅游应急管理"⟩
theorem rule_a355a167776d_49 (e : Evidence) :
    review check_a355a167776d_49 e = .missing ↔ gap check_a355a167776d_49 e :=
  gap_iff check_a355a167776d_49 e
example : tests check_a355a167776d_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第九条（节选）　市、县（市）、区各类档案馆，机关、团体、企业事业单位和其他社会组织的档案机构，应当建立健全档案安全保护制度，
建立与健全事项
-/
def check_9ee2f44c6a15_9 : Rule := ⟨.both, "市、县（市）、区各类档案馆，机关、团体、企业事业单位和其他社会组织的档案机构，", "档案安全保护制度"⟩
theorem rule_9ee2f44c6a15_9 (e : Evidence) :
    review check_9ee2f44c6a15_9 e = .missing ↔ gap check_9ee2f44c6a15_9 e :=
  gap_iff check_9ee2f44c6a15_9 e
example : tests check_9ee2f44c6a15_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第七条（节选）　学校应当将气象灾害防御知识纳入教育内容，
纳入或列入事项
-/
def check_496f77c7568f_7 : Rule := ⟨.includeIn "教育内容", "学校", "气象灾害防御知识"⟩
theorem rule_496f77c7568f_7 (e : Evidence) :
    review check_496f77c7568f_7 e = .missing ↔ gap check_496f77c7568f_7 e :=
  gap_iff check_496f77c7568f_7 e
example : tests check_496f77c7568f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第六条（节选）　市、县（市）、双阳区人民政府应当制定水资源开发利用和保护规划，
制定文件
-/
def check_16ca5008cc00_6 : Rule := ⟨.formulate, "市、县（市）、双阳区人民政府", "水资源开发利用和保护规划"⟩
theorem rule_16ca5008cc00_6 (e : Evidence) :
    review check_16ca5008cc00_6 e = .missing ↔ gap check_16ca5008cc00_6 e :=
  gap_iff check_16ca5008cc00_6 e
example : tests check_16ca5008cc00_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十六条（节选）　取水人必须建立健全取水、供水、用水、退水水量和水质状况统计制度，
建立与健全事项
-/
def check_16ca5008cc00_26 : Rule := ⟨.both, "取水人", "取水、供水、用水、退水水量和水质状况统计制度"⟩
theorem rule_16ca5008cc00_26 (e : Evidence) :
    review check_16ca5008cc00_26 e = .missing ↔ gap check_16ca5008cc00_26 e :=
  gap_iff check_16ca5008cc00_26 e
example : tests check_16ca5008cc00_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十九条（节选）　水行政主管部门应当建立和完善水政监察制度，
建立与健全事项
-/
def check_16ca5008cc00_29 : Rule := ⟨.both, "水行政主管部门", "水政监察制度"⟩
theorem rule_16ca5008cc00_29 (e : Evidence) :
    review check_16ca5008cc00_29 e = .missing ↔ gap check_16ca5008cc00_29 e :=
  gap_iff check_16ca5008cc00_29 e
example : tests check_16ca5008cc00_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第四条（节选）　市、县（市）区人民政府应当将海绵城市建设管理工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_8538a111b5d9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（市）区人民政府", "海绵城市建设管理工作"⟩
theorem rule_8538a111b5d9_4 (e : Evidence) :
    review check_8538a111b5d9_4 e = .missing ↔ gap check_8538a111b5d9_4 e :=
  gap_iff check_8538a111b5d9_4 e
example : tests check_8538a111b5d9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第十九条（节选）　城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市公园绿地当中的湿地、湿塘等设置有海绵城市设施的区域，海绵城市设施的运行维护责任人应当制定应急处理措施预案，
制定文件
-/
def check_8538a111b5d9_19 : Rule := ⟨.formulate, "城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市公园绿地当中的湿地、湿塘等设置有海绵城市设施的区域，海绵城市设施的运行维护责任人", "应急处理措施预案"⟩
theorem rule_8538a111b5d9_19 (e : Evidence) :
    review check_8538a111b5d9_19 e = .missing ↔ gap check_8538a111b5d9_19 e :=
  gap_iff check_8538a111b5d9_19 e
example : tests check_8538a111b5d9_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第二十二条（节选）　市、县（市）区人民政府应当将海绵城市控制指标和相关要求纳入建设项目监督管理。
纳入或列入事项
-/
def check_8538a111b5d9_22 : Rule := ⟨.includeIn "建设项目监督管理", "市、县（市）区人民政府", "海绵城市控制指标和相关要求"⟩
theorem rule_8538a111b5d9_22 (e : Evidence) :
    review check_8538a111b5d9_22 e = .missing ↔ gap check_8538a111b5d9_22 e :=
  gap_iff check_8538a111b5d9_22 e
example : tests check_8538a111b5d9_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第二十五条（节选）　市、县（市）区人民政府应当设立海绵城市专家咨询委员会，
建立或设立事项
-/
def check_8538a111b5d9_25 : Rule := ⟨.establish, "市、县（市）区人民政府", "海绵城市专家咨询委员会"⟩
theorem rule_8538a111b5d9_25 (e : Evidence) :
    review check_8538a111b5d9_25 e = .missing ↔ gap check_8538a111b5d9_25 e :=
  gap_iff check_8538a111b5d9_25 e
example : tests check_8538a111b5d9_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第十条（节选）　市和双阳区、九台区人民政府应当建立健全燃气应急储备制度，
建立与健全事项
-/
def check_efdbfeede6b7_10 : Rule := ⟨.both, "市和双阳区、九台区人民政府", "燃气应急储备制度"⟩
theorem rule_efdbfeede6b7_10 (e : Evidence) :
    review check_efdbfeede6b7_10 e = .missing ↔ gap check_efdbfeede6b7_10 e :=
  gap_iff check_efdbfeede6b7_10 e
example : tests check_efdbfeede6b7_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第四十三条（节选）　燃气燃烧器具安装、维修企业应当建立健全管理制度和规范化服务标准，
建立与健全事项
-/
def check_efdbfeede6b7_43 : Rule := ⟨.both, "燃气燃烧器具安装、维修企业", "管理制度和规范化服务标准"⟩
theorem rule_efdbfeede6b7_43 (e : Evidence) :
    review check_efdbfeede6b7_43 e = .missing ↔ gap check_efdbfeede6b7_43 e :=
  gap_iff check_efdbfeede6b7_43 e
example : tests check_efdbfeede6b7_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第五十五条（节选）　燃气经营企业应当建立健全燃气安全评估和风险管理体系，
建立与健全事项
-/
def check_efdbfeede6b7_55 : Rule := ⟨.both, "燃气经营企业", "燃气安全评估和风险管理体系"⟩
theorem rule_efdbfeede6b7_55 (e : Evidence) :
    review check_efdbfeede6b7_55 e = .missing ↔ gap check_efdbfeede6b7_55 e :=
  gap_iff check_efdbfeede6b7_55 e
example : tests check_efdbfeede6b7_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四十六条（节选）　市、县（市）区城市管理主管部门应当建立生活垃圾分类收集、运输和处置服务企业的信用档案，
建立或设立事项
-/
def check_37a5d2476fb6_46 : Rule := ⟨.establish, "市、县（市）区城市管理主管部门", "生活垃圾分类收集、运输和处置服务企业的信用档案"⟩
theorem rule_37a5d2476fb6_46 (e : Evidence) :
    review check_37a5d2476fb6_46 e = .missing ↔ gap check_37a5d2476fb6_46 e :=
  gap_iff check_37a5d2476fb6_46 e
example : tests check_37a5d2476fb6_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第四十四条（节选）　电梯使用管理单位、维护保养单位应当制定电梯事故应急专项预案，
制定文件
-/
def check_e17ad2032e30_44 : Rule := ⟨.formulate, "电梯使用管理单位、维护保养单位", "电梯事故应急专项预案"⟩
theorem rule_e17ad2032e30_44 (e : Evidence) :
    review check_e17ad2032e30_44 e = .missing ↔ gap check_e17ad2032e30_44 e :=
  gap_iff check_e17ad2032e30_44 e
example : tests check_e17ad2032e30_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第九条（节选）　本市应当建立健全知识产权保护体系，
建立与健全事项
-/
def check_1aab154be14b_9 : Rule := ⟨.both, "本市", "知识产权保护体系"⟩
theorem rule_1aab154be14b_9 (e : Evidence) :
    review check_1aab154be14b_9 e = .missing ↔ gap check_1aab154be14b_9 e :=
  gap_iff check_1aab154be14b_9 e
example : tests check_1aab154be14b_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第二十五条（节选）　市、县（市）区人民政府应当建立健全激励保障机制，
建立与健全事项
-/
def check_1aab154be14b_25 : Rule := ⟨.both, "市、县（市）区人民政府", "激励保障机制"⟩
theorem rule_1aab154be14b_25 (e : Evidence) :
    review check_1aab154be14b_25 e = .missing ↔ gap check_1aab154be14b_25 e :=
  gap_iff check_1aab154be14b_25 e
example : tests check_1aab154be14b_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第三十七条（节选）　市、县（市）区人民政府应当建立和完善知识产权人才的引进、培养、评价、激励机制。
建立与健全事项
-/
def check_1aab154be14b_37 : Rule := ⟨.both, "市、县（市）区人民政府", "知识产权人才的引进、培养、评价、激励机制"⟩
theorem rule_1aab154be14b_37 (e : Evidence) :
    review check_1aab154be14b_37 e = .missing ↔ gap check_1aab154be14b_37 e :=
  gap_iff check_1aab154be14b_37 e
example : tests check_1aab154be14b_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第五条（节选）　市、县（市）区人民政府应当将社会急救医疗事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ce4d30c74586_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "社会急救医疗事业"⟩
theorem rule_ce4d30c74586_5 (e : Evidence) :
    review check_ce4d30c74586_5 e = .missing ↔ gap check_ce4d30c74586_5 e :=
  gap_iff check_ce4d30c74586_5 e
example : tests check_ce4d30c74586_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第八条（节选）　卫生健康主管部门应当完善院前医疗急救机构与相关医疗机构之间的衔接机制，
健全或完善事项
-/
def check_ce4d30c74586_8 : Rule := ⟨.improve, "卫生健康主管部门", "院前医疗急救机构与相关医疗机构之间的衔接机制"⟩
theorem rule_ce4d30c74586_8 (e : Evidence) :
    review check_ce4d30c74586_8 e = .missing ↔ gap check_ce4d30c74586_8 e :=
  gap_iff check_ce4d30c74586_8 e
example : tests check_ce4d30c74586_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第十七条（节选）　急救中心应当建立调度员、院前医疗急救人员培训考核制度，
建立或设立事项
-/
def check_ce4d30c74586_17 : Rule := ⟨.establish, "急救中心", "调度员、院前医疗急救人员培训考核制度"⟩
theorem rule_ce4d30c74586_17 (e : Evidence) :
    review check_ce4d30c74586_17 e = .missing ↔ gap check_ce4d30c74586_17 e :=
  gap_iff check_ce4d30c74586_17 e
example : tests check_ce4d30c74586_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四十五条（节选）　市、县（市）区人民政府应当建立符合人才成长规律长期稳定的青年科技人才支持和培养机制，
建立或设立事项
-/
def check_61cff7ee9619_45 : Rule := ⟨.establish, "市、县（市）区人民政府", "符合人才成长规律长期稳定的青年科技人才支持和培养机制"⟩
theorem rule_61cff7ee9619_45 (e : Evidence) :
    review check_61cff7ee9619_45 e = .missing ↔ gap check_61cff7ee9619_45 e :=
  gap_iff check_61cff7ee9619_45 e
example : tests check_61cff7ee9619_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十六条（节选）　市、县（市）区人民政府应当建立和完善技术经纪（理）人制度，
建立与健全事项
-/
def check_61cff7ee9619_56 : Rule := ⟨.both, "市、县（市）区人民政府", "技术经纪（理）人制度"⟩
theorem rule_61cff7ee9619_56 (e : Evidence) :
    review check_61cff7ee9619_56 e = .missing ↔ gap check_61cff7ee9619_56 e :=
  gap_iff check_61cff7ee9619_56 e
example : tests check_61cff7ee9619_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十四条（节选）　市、县（市）区人民政府应当建立健全科技企业多层次资本市场扶持制度，
建立与健全事项
-/
def check_61cff7ee9619_64 : Rule := ⟨.both, "市、县（市）区人民政府", "科技企业多层次资本市场扶持制度"⟩
theorem rule_61cff7ee9619_64 (e : Evidence) :
    review check_61cff7ee9619_64 e = .missing ↔ gap check_61cff7ee9619_64 e :=
  gap_iff check_61cff7ee9619_64 e
example : tests check_61cff7ee9619_64 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第六条（节选）　市、县（市）区人民政府应当将精神卫生工作纳入国民经济和社会发展规划；
纳入或列入事项
-/
def check_8107e6000256_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "精神卫生工作"⟩
theorem rule_8107e6000256_6 (e : Evidence) :
    review check_8107e6000256_6 e = .missing ↔ gap check_8107e6000256_6 e :=
  gap_iff check_8107e6000256_6 e
example : tests check_8107e6000256_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第八条（节选）　市、县（市）区人民政府应当制定突发公共事件心理危机干预应急预案，
制定文件
-/
def check_8107e6000256_8 : Rule := ⟨.formulate, "市、县（市）区人民政府", "突发公共事件心理危机干预应急预案"⟩
theorem rule_8107e6000256_8 (e : Evidence) :
    review check_8107e6000256_8 e = .missing ↔ gap check_8107e6000256_8 e :=
  gap_iff check_8107e6000256_8 e
example : tests check_8107e6000256_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第三十五条（节选）　市、县（市）区人民政府应当将老龄产业列入扶持行业目录，
纳入或列入事项
-/
def check_9463d9cc8fa7_35 : Rule := ⟨.includeIn "扶持行业目录", "市、县（市）区人民政府", "老龄产业"⟩
theorem rule_9463d9cc8fa7_35 (e : Evidence) :
    review check_9463d9cc8fa7_35 e = .missing ↔ gap check_9463d9cc8fa7_35 e :=
  gap_iff check_9463d9cc8fa7_35 e
example : tests check_9463d9cc8fa7_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第五条（节选）　市、县（市）区人民政府应当将节约用水工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_3cc866b87cd9_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（市）区人民政府", "节约用水工作"⟩
theorem rule_3cc866b87cd9_5 (e : Evidence) :
    review check_3cc866b87cd9_5 e = .missing ↔ gap check_3cc866b87cd9_5 e :=
  gap_iff check_3cc866b87cd9_5 e
example : tests check_3cc866b87cd9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十九条（节选）　市、县（市）区人民政府应当建立健全节约用水投入机制。
建立与健全事项
-/
def check_3cc866b87cd9_39 : Rule := ⟨.both, "市、县（市）区人民政府", "节约用水投入机制"⟩
theorem rule_3cc866b87cd9_39 (e : Evidence) :
    review check_3cc866b87cd9_39 e = .missing ↔ gap check_3cc866b87cd9_39 e :=
  gap_iff check_3cc866b87cd9_39 e
example : tests check_3cc866b87cd9_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第四十二条（节选）　市、县（市）和双阳区、九台区水行政主管部门和城市节约用水主管部门应当建立健全用水信息公开制度，
建立与健全事项
-/
def check_3cc866b87cd9_42 : Rule := ⟨.both, "市、县（市）和双阳区、九台区水行政主管部门和城市节约用水主管部门", "用水信息公开制度"⟩
theorem rule_3cc866b87cd9_42 (e : Evidence) :
    review check_3cc866b87cd9_42 e = .missing ↔ gap check_3cc866b87cd9_42 e :=
  gap_iff check_3cc866b87cd9_42 e
example : tests check_3cc866b87cd9_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十一条（节选）　街道办事处应当健全内部工作机制，
健全或完善事项
-/
def check_f05c7bb461dc_11 : Rule := ⟨.improve, "街道办事处", "内部工作机制"⟩
theorem rule_f05c7bb461dc_11 (e : Evidence) :
    review check_f05c7bb461dc_11 e = .missing ↔ gap check_f05c7bb461dc_11 e :=
  gap_iff check_f05c7bb461dc_11 e
example : tests check_f05c7bb461dc_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十八条（节选）　街道办事处应当健全突发公共卫生事件防控体系，
健全或完善事项
-/
def check_f05c7bb461dc_28 : Rule := ⟨.improve, "街道办事处", "突发公共卫生事件防控体系"⟩
theorem rule_f05c7bb461dc_28 (e : Evidence) :
    review check_f05c7bb461dc_28 e = .missing ↔ gap check_f05c7bb461dc_28 e :=
  gap_iff check_f05c7bb461dc_28 e
example : tests check_f05c7bb461dc_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十四条（节选）　街道办事处应当健全基层民主协商机制，
健全或完善事项
-/
def check_f05c7bb461dc_34 : Rule := ⟨.improve, "街道办事处", "基层民主协商机制"⟩
theorem rule_f05c7bb461dc_34 (e : Evidence) :
    review check_f05c7bb461dc_34 e = .missing ↔ gap check_f05c7bb461dc_34 e :=
  gap_iff check_f05c7bb461dc_34 e
example : tests check_f05c7bb461dc_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第四十四条（节选）　县（市）区人民政府应当建立健全街道办事处工作考核激励制度，
建立与健全事项
-/
def check_f05c7bb461dc_44 : Rule := ⟨.both, "县（市）区人民政府", "街道办事处工作考核激励制度"⟩
theorem rule_f05c7bb461dc_44 (e : Evidence) :
    review check_f05c7bb461dc_44 e = .missing ↔ gap check_f05c7bb461dc_44 e :=
  gap_iff check_f05c7bb461dc_44 e
example : tests check_f05c7bb461dc_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第二十一条（节选）　市邮政管理部门应当建立信息管理系统，
建立或设立事项
-/
def check_ecc38452e79c_21 : Rule := ⟨.establish, "市邮政管理部门", "信息管理系统"⟩
theorem rule_ecc38452e79c_21 (e : Evidence) :
    review check_ecc38452e79c_21 e = .missing ↔ gap check_ecc38452e79c_21 e :=
  gap_iff check_ecc38452e79c_21 e
example : tests check_ecc38452e79c_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第八条（节选）　市、县（市）区、乡（镇）人民政府、街道办事处应当将预防和制止家庭暴力法治宣传教育列入普法工作规划，
纳入或列入事项
-/
def check_b285b05dbf89_8 : Rule := ⟨.includeIn "普法工作规划", "市、县（市）区、乡（镇）人民政府、街道办事处", "预防和制止家庭暴力法治宣传教育"⟩
theorem rule_b285b05dbf89_8 (e : Evidence) :
    review check_b285b05dbf89_8 e = .missing ↔ gap check_b285b05dbf89_8 e :=
  gap_iff check_b285b05dbf89_8 e
example : tests check_b285b05dbf89_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第十条（节选）　司法机关、公安、民政、司法行政、卫生健康、工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会，应当将预防和制止家庭暴力有关知识列入业务培训范围，
纳入或列入事项
-/
def check_b285b05dbf89_10 : Rule := ⟨.includeIn "业务培训范围", "司法机关、公安、民政、司法行政、卫生健康、工会、共产主义青年团、妇女联合会、残疾人联合会、老龄工作委员会，", "预防和制止家庭暴力有关知识"⟩
theorem rule_b285b05dbf89_10 (e : Evidence) :
    review check_b285b05dbf89_10 e = .missing ↔ gap check_b285b05dbf89_10 e :=
  gap_iff check_b285b05dbf89_10 e
example : tests check_b285b05dbf89_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十条（节选）　收到人民法院送达的人身安全保护令的公安机关以及居民委员会、村民委员会等有关组织应当制定协助执行工作方案，
制定文件
-/
def check_b285b05dbf89_30 : Rule := ⟨.formulate, "收到人民法院送达的人身安全保护令的公安机关以及居民委员会、村民委员会等有关组织", "协助执行工作方案"⟩
theorem rule_b285b05dbf89_30 (e : Evidence) :
    review check_b285b05dbf89_30 e = .missing ↔ gap check_b285b05dbf89_30 e :=
  gap_iff check_b285b05dbf89_30 e
example : tests check_b285b05dbf89_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第五条（节选）　市、县（市）区人民政府应当将饮用水水源保护规划纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5c11ad1a5271_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "饮用水水源保护规划"⟩
theorem rule_5c11ad1a5271_5 (e : Evidence) :
    review check_5c11ad1a5271_5 e = .missing ↔ gap check_5c11ad1a5271_5 e :=
  gap_iff check_5c11ad1a5271_5 e
example : tests check_5c11ad1a5271_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第三十条（节选）　保护区、准保护区和保护范围内可能发生水污染事故的企业事业单位应当制定水污染事故应急预案。
制定文件
-/
def check_5c11ad1a5271_30 : Rule := ⟨.formulate, "保护区、准保护区和保护范围内可能发生水污染事故的企业事业单位", "水污染事故应急预案"⟩
theorem rule_5c11ad1a5271_30 (e : Evidence) :
    review check_5c11ad1a5271_30 e = .missing ↔ gap check_5c11ad1a5271_30 e :=
  gap_iff check_5c11ad1a5271_30 e
example : tests check_5c11ad1a5271_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十七条（节选）　汽开区管委会应当完善投资服务体系，
健全或完善事项
-/
def check_9a4f77c01dfc_17 : Rule := ⟨.improve, "汽开区管委会", "投资服务体系"⟩
theorem rule_9a4f77c01dfc_17 (e : Evidence) :
    review check_9a4f77c01dfc_17 e = .missing ↔ gap check_9a4f77c01dfc_17 e :=
  gap_iff check_9a4f77c01dfc_17 e
example : tests check_9a4f77c01dfc_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
