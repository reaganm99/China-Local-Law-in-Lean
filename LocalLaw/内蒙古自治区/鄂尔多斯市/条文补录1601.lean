import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十条（节选）　市、旗区人民政府自然资源部门应当将停车场专项规划纳入城市国土空间规划，
纳入或列入事项
-/
def check_445459cded0a_10 : Rule := ⟨.includeIn "城市国土空间规划", "市、旗区人民政府自然资源部门", "停车场专项规划"⟩
theorem rule_445459cded0a_10 (e : Evidence) :
    review check_445459cded0a_10 e = .missing ↔ gap check_445459cded0a_10 e :=
  gap_iff check_445459cded0a_10 e
example : tests check_445459cded0a_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四条（节选）　市、旗区人民政府应当将养老服务业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9f28d338bd12_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗区人民政府", "养老服务业发展"⟩
theorem rule_9f28d338bd12_4 (e : Evidence) :
    review check_9f28d338bd12_4 e = .missing ↔ gap check_9f28d338bd12_4 e :=
  gap_iff check_9f28d338bd12_4 e
example : tests check_9f28d338bd12_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第十五条（节选）　苏木乡镇人民政府、街道办事处应当建立重点独居老年人定期巡访制度。
建立或设立事项
-/
def check_9f28d338bd12_15 : Rule := ⟨.establish, "苏木乡镇人民政府、街道办事处", "重点独居老年人定期巡访制度"⟩
theorem rule_9f28d338bd12_15 (e : Evidence) :
    review check_9f28d338bd12_15 e = .missing ↔ gap check_9f28d338bd12_15 e :=
  gap_iff check_9f28d338bd12_15 e
example : tests check_9f28d338bd12_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第二十三条（节选）　苏木乡镇人民政府、街道办事处应当健全农村牧区留守老年人关爱服务体系。
健全或完善事项
-/
def check_9f28d338bd12_23 : Rule := ⟨.improve, "苏木乡镇人民政府、街道办事处", "农村牧区留守老年人关爱服务体系"⟩
theorem rule_9f28d338bd12_23 (e : Evidence) :
    review check_9f28d338bd12_23 e = .missing ↔ gap check_9f28d338bd12_23 e :=
  gap_iff check_9f28d338bd12_23 e
example : tests check_9f28d338bd12_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第三十七条（节选）　医疗机构应当建立家庭医生签约服务机制，
建立或设立事项
-/
def check_9f28d338bd12_37 : Rule := ⟨.establish, "医疗机构", "家庭医生签约服务机制"⟩
theorem rule_9f28d338bd12_37 (e : Evidence) :
    review check_9f28d338bd12_37 e = .missing ↔ gap check_9f28d338bd12_37 e :=
  gap_iff check_9f28d338bd12_37 e
example : tests check_9f28d338bd12_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四十二条（节选）　市、旗区人民政府应当建立健全政府购买养老服务制度，
建立与健全事项
-/
def check_9f28d338bd12_42 : Rule := ⟨.both, "市、旗区人民政府", "政府购买养老服务制度"⟩
theorem rule_9f28d338bd12_42 (e : Evidence) :
    review check_9f28d338bd12_42 e = .missing ↔ gap check_9f28d338bd12_42 e :=
  gap_iff check_9f28d338bd12_42 e
example : tests check_9f28d338bd12_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四十三条（节选）　市、旗区人民政府应当建立健全老年人救助制度，
建立与健全事项
-/
def check_9f28d338bd12_43 : Rule := ⟨.both, "市、旗区人民政府", "老年人救助制度"⟩
theorem rule_9f28d338bd12_43 (e : Evidence) :
    review check_9f28d338bd12_43 e = .missing ↔ gap check_9f28d338bd12_43 e :=
  gap_iff check_9f28d338bd12_43 e
example : tests check_9f28d338bd12_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四十八条（节选）　市、旗区人民政府应当建立养老服务信息平台，
建立或设立事项
-/
def check_9f28d338bd12_48 : Rule := ⟨.establish, "市、旗区人民政府", "养老服务信息平台"⟩
theorem rule_9f28d338bd12_48 (e : Evidence) :
    review check_9f28d338bd12_48 e = .missing ↔ gap check_9f28d338bd12_48 e :=
  gap_iff check_9f28d338bd12_48 e
example : tests check_9f28d338bd12_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十三条（节选）　市、旗区人民政府应当完善养老服务信用评价体系，
健全或完善事项
-/
def check_9f28d338bd12_53 : Rule := ⟨.improve, "市、旗区人民政府", "养老服务信用评价体系"⟩
theorem rule_9f28d338bd12_53 (e : Evidence) :
    review check_9f28d338bd12_53 e = .missing ↔ gap check_9f28d338bd12_53 e :=
  gap_iff check_9f28d338bd12_53 e
example : tests check_9f28d338bd12_53 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第六条（节选）　教育主管部门应当把人居环境治理的法律法规和生活垃圾源头减量、分类、回收利用和无害化处理等知识纳入学校、幼儿园的教育和社会实践内容。
纳入或列入事项
-/
def check_1a31f5ffe9b1_6 : Rule := ⟨.includeIn "学校、幼儿园的教育和社会实践内容", "教育主管部门", "人居环境治理的法律法规和生活垃圾源头减量、分类、回收利用和无害化处理等知识"⟩
theorem rule_1a31f5ffe9b1_6 (e : Evidence) :
    review check_1a31f5ffe9b1_6 e = .missing ↔ gap check_1a31f5ffe9b1_6 e :=
  gap_iff check_1a31f5ffe9b1_6 e
example : tests check_1a31f5ffe9b1_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第十六条（节选）　旗区人民政府应当建立科学合理的农村牧区人居环境治理绩效考核体系，
建立或设立事项
-/
def check_1a31f5ffe9b1_16 : Rule := ⟨.establish, "旗区人民政府", "科学合理的农村牧区人居环境治理绩效考核体系"⟩
theorem rule_1a31f5ffe9b1_16 (e : Evidence) :
    review check_1a31f5ffe9b1_16 e = .missing ↔ gap check_1a31f5ffe9b1_16 e :=
  gap_iff check_1a31f5ffe9b1_16 e
example : tests check_1a31f5ffe9b1_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第十四条（节选）　化工园区应当制定总体规划和产业规划，
制定文件
-/
def check_7a0f5ab5fc11_14 : Rule := ⟨.formulate, "化工园区", "总体规划和产业规划"⟩
theorem rule_7a0f5ab5fc11_14 (e : Evidence) :
    review check_7a0f5ab5fc11_14 e = .missing ↔ gap check_7a0f5ab5fc11_14 e :=
  gap_iff check_7a0f5ab5fc11_14 e
example : tests check_7a0f5ab5fc11_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第四条（节选）　市、旗区人民政府应当把城市园林绿化纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0e45be31b32d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗区人民政府", "城市园林绿化"⟩
theorem rule_0e45be31b32d_4 (e : Evidence) :
    review check_0e45be31b32d_4 e = .missing ↔ gap check_0e45be31b32d_4 e :=
  gap_iff check_0e45be31b32d_4 e
example : tests check_0e45be31b32d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第六条（节选）　市、旗区人民政府应当将本行政区域内大气环境质量改善目标、大气污染防治重点任务完成情况纳入政府绩效考核，
纳入或列入事项
-/
def check_b092dfed780c_6 : Rule := ⟨.includeIn "政府绩效考核", "市、旗区人民政府", "本行政区域内大气环境质量改善目标、大气污染防治重点任务完成情况"⟩
theorem rule_b092dfed780c_6 (e : Evidence) :
    review check_b092dfed780c_6 e = .missing ↔ gap check_b092dfed780c_6 e :=
  gap_iff check_b092dfed780c_6 e
example : tests check_b092dfed780c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第十一条（节选）　重点区域所在旗区人民政府应当制定区域大气污染限期治理规划。
制定文件
-/
def check_b092dfed780c_11 : Rule := ⟨.formulate, "重点区域所在旗区人民政府", "区域大气污染限期治理规划"⟩
theorem rule_b092dfed780c_11 (e : Evidence) :
    review check_b092dfed780c_11 e = .missing ↔ gap check_b092dfed780c_11 e :=
  gap_iff check_b092dfed780c_11 e
example : tests check_b092dfed780c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第十八条（节选）　市、旗区人民政府应当将消防设施改造纳入老旧小区改造等城市更新范围，
纳入或列入事项
-/
def check_15495d608bd7_18 : Rule := ⟨.includeIn "老旧小区改造等城市更新范围", "市、旗区人民政府", "消防设施改造"⟩
theorem rule_15495d608bd7_18 (e : Evidence) :
    review check_15495d608bd7_18 e = .missing ↔ gap check_15495d608bd7_18 e :=
  gap_iff check_15495d608bd7_18 e
example : tests check_15495d608bd7_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第六条（节选）　市、旗区人民政府应当将平安建设工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3d709e33ad1e_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗区人民政府", "平安建设工作"⟩
theorem rule_3d709e33ad1e_6 (e : Evidence) :
    review check_3d709e33ad1e_6 e = .missing ↔ gap check_3d709e33ad1e_6 e :=
  gap_iff check_3d709e33ad1e_6 e
example : tests check_3d709e33ad1e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第十条（节选）　市、旗区平安建设组织协调机构应当建立健全基层平安创建工作机制，
建立与健全事项
-/
def check_3d709e33ad1e_10 : Rule := ⟨.both, "市、旗区平安建设组织协调机构", "基层平安创建工作机制"⟩
theorem rule_3d709e33ad1e_10 (e : Evidence) :
    review check_3d709e33ad1e_10 e = .missing ↔ gap check_3d709e33ad1e_10 e :=
  gap_iff check_3d709e33ad1e_10 e
example : tests check_3d709e33ad1e_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十三条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织应当建立健全矛盾风险隐患排查、监测、预警、处置和反馈制度，
建立与健全事项
-/
def check_3d709e33ad1e_33 : Rule := ⟨.both, "国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织", "矛盾风险隐患排查、监测、预警、处置和反馈制度"⟩
theorem rule_3d709e33ad1e_33 (e : Evidence) :
    review check_3d709e33ad1e_33 e = .missing ↔ gap check_3d709e33ad1e_33 e :=
  gap_iff check_3d709e33ad1e_33 e
example : tests check_3d709e33ad1e_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第三十六条（节选）　市、旗区平安建设组织协调机构应当健全矛盾纠纷多元化解综合协调工作体系，
健全或完善事项
-/
def check_3d709e33ad1e_36 : Rule := ⟨.improve, "市、旗区平安建设组织协调机构", "矛盾纠纷多元化解综合协调工作体系"⟩
theorem rule_3d709e33ad1e_36 (e : Evidence) :
    review check_3d709e33ad1e_36 e = .missing ↔ gap check_3d709e33ad1e_36 e :=
  gap_iff check_3d709e33ad1e_36 e
example : tests check_3d709e33ad1e_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第四条（节选）　市、旗区人民政府应当将库布其沙漠毛乌素沙地治理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d1405020d9d6_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗区人民政府", "库布其沙漠毛乌素沙地治理"⟩
theorem rule_d1405020d9d6_4 (e : Evidence) :
    review check_d1405020d9d6_4 e = .missing ↔ gap check_d1405020d9d6_4 e :=
  gap_iff check_d1405020d9d6_4 e
example : tests check_d1405020d9d6_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第二十九条（节选）　旗区人民政府应当建立健全植被管护制度，
建立与健全事项
-/
def check_d1405020d9d6_29 : Rule := ⟨.both, "旗区人民政府", "植被管护制度"⟩
theorem rule_d1405020d9d6_29 (e : Evidence) :
    review check_d1405020d9d6_29 e = .missing ↔ gap check_d1405020d9d6_29 e :=
  gap_iff check_d1405020d9d6_29 e
example : tests check_d1405020d9d6_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十六条（节选）　市、旗区人民政府应当建立完善林草智慧监管体系，
建立与健全事项
-/
def check_d1405020d9d6_36 : Rule := ⟨.both, "市、旗区人民政府", "林草智慧监管体系"⟩
theorem rule_d1405020d9d6_36 (e : Evidence) :
    review check_d1405020d9d6_36 e = .missing ↔ gap check_d1405020d9d6_36 e :=
  gap_iff check_d1405020d9d6_36 e
example : tests check_d1405020d9d6_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三十九条（节选）　市、旗区人民政府应当建立完善政务服务评价体系，
建立与健全事项
-/
def check_6e673c210492_39 : Rule := ⟨.both, "市、旗区人民政府", "政务服务评价体系"⟩
theorem rule_6e673c210492_39 (e : Evidence) :
    review check_6e673c210492_39 e = .missing ↔ gap check_6e673c210492_39 e :=
  gap_iff check_6e673c210492_39 e
example : tests check_6e673c210492_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第十六条（节选）　市、旗区人民政府应当建立健全智能网联汽车领域人才引育、评价和激励机制，
建立与健全事项
-/
def check_f34818534d4b_16 : Rule := ⟨.both, "市、旗区人民政府", "智能网联汽车领域人才引育、评价和激励机制"⟩
theorem rule_f34818534d4b_16 (e : Evidence) :
    review check_f34818534d4b_16 e = .missing ↔ gap check_f34818534d4b_16 e :=
  gap_iff check_f34818534d4b_16 e
example : tests check_f34818534d4b_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第六条（节选）　市、旗区人民政府统计部门应当建立健全民营经济统计监测制度，
建立与健全事项
-/
def check_031a5ec38e46_6 : Rule := ⟨.both, "市、旗区人民政府统计部门", "民营经济统计监测制度"⟩
theorem rule_031a5ec38e46_6 (e : Evidence) :
    review check_031a5ec38e46_6 e = .missing ↔ gap check_031a5ec38e46_6 e :=
  gap_iff check_031a5ec38e46_6 e
example : tests check_031a5ec38e46_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第九条（节选）　市、旗区人民政府水行政主管部门应当建立用水总量控制指标体系，
建立或设立事项
-/
def check_50b22565abb8_9 : Rule := ⟨.establish, "市、旗区人民政府水行政主管部门", "用水总量控制指标体系"⟩
theorem rule_50b22565abb8_9 (e : Evidence) :
    review check_50b22565abb8_9 e = .missing ↔ gap check_50b22565abb8_9 e :=
  gap_iff check_50b22565abb8_9 e
example : tests check_50b22565abb8_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第十一条（节选）　市、旗区人民政府应当建立水资源联合调度机制，
建立或设立事项
-/
def check_50b22565abb8_11 : Rule := ⟨.establish, "市、旗区人民政府", "水资源联合调度机制"⟩
theorem rule_50b22565abb8_11 (e : Evidence) :
    review check_50b22565abb8_11 e = .missing ↔ gap check_50b22565abb8_11 e :=
  gap_iff check_50b22565abb8_11 e
example : tests check_50b22565abb8_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十二条（节选）　市、旗区人民政府应当编制本行政区域的非常规水利用专业规划，
编制文件
-/
def check_50b22565abb8_32 : Rule := ⟨.compile, "市、旗区人民政府", "本行政区域的非常规水利用专业规划"⟩
theorem rule_50b22565abb8_32 (e : Evidence) :
    review check_50b22565abb8_32 e = .missing ↔ gap check_50b22565abb8_32 e :=
  gap_iff check_50b22565abb8_32 e
example : tests check_50b22565abb8_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第二十一条（节选）　市、旗区人民政府应当建立健全海绵城市建设管理考核制度，
建立与健全事项
-/
def check_3c3d3079b2da_21 : Rule := ⟨.both, "市、旗区人民政府", "海绵城市建设管理考核制度"⟩
theorem rule_3c3d3079b2da_21 (e : Evidence) :
    review check_3c3d3079b2da_21 e = .missing ↔ gap check_3c3d3079b2da_21 e :=
  gap_iff check_3c3d3079b2da_21 e
example : tests check_3c3d3079b2da_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十五条（节选）　市、旗区人民政府市场监督管理部门应当建立电梯安全信用评价制度，
建立或设立事项
-/
def check_7071c553e9c2_35 : Rule := ⟨.establish, "市、旗区人民政府市场监督管理部门", "电梯安全信用评价制度"⟩
theorem rule_7071c553e9c2_35 (e : Evidence) :
    review check_7071c553e9c2_35 e = .missing ↔ gap check_7071c553e9c2_35 e :=
  gap_iff check_7071c553e9c2_35 e
example : tests check_7071c553e9c2_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十六条（节选）　市、旗区人民政府市场监督管理部门应当建立电梯信息动态监督管理系统，
建立或设立事项
-/
def check_7071c553e9c2_36 : Rule := ⟨.establish, "市、旗区人民政府市场监督管理部门", "电梯信息动态监督管理系统"⟩
theorem rule_7071c553e9c2_36 (e : Evidence) :
    review check_7071c553e9c2_36 e = .missing ↔ gap check_7071c553e9c2_36 e :=
  gap_iff check_7071c553e9c2_36 e
example : tests check_7071c553e9c2_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第三十七条（节选）　市、旗区人民政府应当将电梯应急救援纳入本级人民政府突发事件应急救援体系，
纳入或列入事项
-/
def check_7071c553e9c2_37 : Rule := ⟨.includeIn "本级人民政府突发事件应急救援体系", "市、旗区人民政府", "电梯应急救援"⟩
theorem rule_7071c553e9c2_37 (e : Evidence) :
    review check_7071c553e9c2_37 e = .missing ↔ gap check_7071c553e9c2_37 e :=
  gap_iff check_7071c553e9c2_37 e
example : tests check_7071c553e9c2_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第九条（节选）　采矿权人在矿山开采、选矿中应当建立生产全过程能耗核算体系，
建立或设立事项
-/
def check_4a2dd4f781f3_9 : Rule := ⟨.establish, "采矿权人在矿山开采、选矿中", "生产全过程能耗核算体系"⟩
theorem rule_4a2dd4f781f3_9 (e : Evidence) :
    review check_4a2dd4f781f3_9 e = .missing ↔ gap check_4a2dd4f781f3_9 e :=
  gap_iff check_4a2dd4f781f3_9 e
example : tests check_4a2dd4f781f3_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第三十四条（节选）　旗区人民政府应当建立政府、村民代表与企业共同参与的矛盾纠纷化解协调机制；
建立或设立事项
-/
def check_4a2dd4f781f3_34 : Rule := ⟨.establish, "旗区人民政府", "政府、村民代表与企业共同参与的矛盾纠纷化解协调机制"⟩
theorem rule_4a2dd4f781f3_34 (e : Evidence) :
    review check_4a2dd4f781f3_34 e = .missing ↔ gap check_4a2dd4f781f3_34 e :=
  gap_iff check_4a2dd4f781f3_34 e
example : tests check_4a2dd4f781f3_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第三十七条（节选）　市、旗区人民政府应当建立统筹协调、联控联治的区域一体化综合执法体系，
建立或设立事项
-/
def check_4a2dd4f781f3_37 : Rule := ⟨.establish, "市、旗区人民政府", "统筹协调、联控联治的区域一体化综合执法体系"⟩
theorem rule_4a2dd4f781f3_37 (e : Evidence) :
    review check_4a2dd4f781f3_37 e = .missing ↔ gap check_4a2dd4f781f3_37 e :=
  gap_iff check_4a2dd4f781f3_37 e
example : tests check_4a2dd4f781f3_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第二十五条（节选）　市、旗区人民政府应当建立跨区域取水集中式饮用水水源生态保护补偿机制。
建立或设立事项
-/
def check_97982fe04933_25 : Rule := ⟨.establish, "市、旗区人民政府", "跨区域取水集中式饮用水水源生态保护补偿机制"⟩
theorem rule_97982fe04933_25 (e : Evidence) :
    review check_97982fe04933_25 e = .missing ↔ gap check_97982fe04933_25 e :=
  gap_iff check_97982fe04933_25 e
example : tests check_97982fe04933_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第三十四条（节选）　市、旗区人民政府水行政主管部门应当建立河道水闸、泵站、堤防、护岸等水工程设施运行、使用监管制度，
建立或设立事项
-/
def check_149fc2916d13_34 : Rule := ⟨.establish, "市、旗区人民政府水行政主管部门", "河道水闸、泵站、堤防、护岸等水工程设施运行、使用监管制度"⟩
theorem rule_149fc2916d13_34 (e : Evidence) :
    review check_149fc2916d13_34 e = .missing ↔ gap check_149fc2916d13_34 e :=
  gap_iff check_149fc2916d13_34 e
example : tests check_149fc2916d13_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
