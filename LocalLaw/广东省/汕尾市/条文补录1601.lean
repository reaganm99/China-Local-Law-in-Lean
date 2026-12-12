import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第十六条（节选）　市、县级人民政府应当建立健全乡村振兴示范带产业发展服务机制，
建立与健全事项
-/
def check_39234059e347_16 : Rule := ⟨.both, "市、县级人民政府", "乡村振兴示范带产业发展服务机制"⟩
theorem rule_39234059e347_16 (e : Evidence) :
    review check_39234059e347_16 e = .missing ↔ gap check_39234059e347_16 e :=
  gap_iff check_39234059e347_16 e
example : tests check_39234059e347_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第十七条（节选）　市场信用服务机构、信用服务行业组织以及其他企业事业单位、社会组织应当建立企业市场信用信息异议处理渠道，
建立或设立事项
-/
def check_80f3ed62bca2_17 : Rule := ⟨.establish, "市场信用服务机构、信用服务行业组织以及其他企业事业单位、社会组织", "企业市场信用信息异议处理渠道"⟩
theorem rule_80f3ed62bca2_17 (e : Evidence) :
    review check_80f3ed62bca2_17 e = .missing ↔ gap check_80f3ed62bca2_17 e :=
  gap_iff check_80f3ed62bca2_17 e
example : tests check_80f3ed62bca2_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第十八条（节选）　市、县级人民政府应当建立健全政府部门与市场信用服务机构、信用服务行业组织、金融机构的信息共享机制，
建立与健全事项
-/
def check_80f3ed62bca2_18 : Rule := ⟨.both, "市、县级人民政府", "政府部门与市场信用服务机构、信用服务行业组织、金融机构的信息共享机制"⟩
theorem rule_80f3ed62bca2_18 (e : Evidence) :
    review check_80f3ed62bca2_18 e = .missing ↔ gap check_80f3ed62bca2_18 e :=
  gap_iff check_80f3ed62bca2_18 e
example : tests check_80f3ed62bca2_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第四条（节选）　市、县级人民政府应当健全优化营商环境工作激励机制。
健全或完善事项
-/
def check_485ca466dd1f_4 : Rule := ⟨.improve, "市、县级人民政府", "优化营商环境工作激励机制"⟩
theorem rule_485ca466dd1f_4 (e : Evidence) :
    review check_485ca466dd1f_4 e = .missing ↔ gap check_485ca466dd1f_4 e :=
  gap_iff check_485ca466dd1f_4 e
example : tests check_485ca466dd1f_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第三十五条（节选）　市、县级人民政府及其有关部门、司法机关、仲裁机构应当建立调解、仲裁、行政裁决、行政复议、诉讼等相衔接的多元化纠纷解决机制，
建立或设立事项
-/
def check_485ca466dd1f_35 : Rule := ⟨.establish, "市、县级人民政府及其有关部门、司法机关、仲裁机构", "调解、仲裁、行政裁决、行政复议、诉讼等相衔接的多元化纠纷解决机制"⟩
theorem rule_485ca466dd1f_35 (e : Evidence) :
    review check_485ca466dd1f_35 e = .missing ↔ gap check_485ca466dd1f_35 e :=
  gap_iff check_485ca466dd1f_35 e
example : tests check_485ca466dd1f_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第二十六条（节选）　市、城区人民政府应当建立品清湖生态保护补偿机制，
建立或设立事项
-/
def check_413127287423_26 : Rule := ⟨.establish, "市、城区人民政府", "品清湖生态保护补偿机制"⟩
theorem rule_413127287423_26 (e : Evidence) :
    review check_413127287423_26 e = .missing ↔ gap check_413127287423_26 e :=
  gap_iff check_413127287423_26 e
example : tests check_413127287423_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第四条（节选）　市、县级人民政府应当将城乡生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6bcbf1f710e4_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "城乡生活垃圾分类管理工作"⟩
theorem rule_6bcbf1f710e4_4 (e : Evidence) :
    review check_6bcbf1f710e4_4 e = .missing ↔ gap check_6bcbf1f710e4_4 e :=
  gap_iff check_6bcbf1f710e4_4 e
example : tests check_6bcbf1f710e4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第七条（节选）　镇人民政府、街道办事处应当将城乡生活垃圾分类管理纳入基层社会治理体系，
纳入或列入事项
-/
def check_6bcbf1f710e4_7 : Rule := ⟨.includeIn "基层社会治理体系", "镇人民政府、街道办事处", "城乡生活垃圾分类管理"⟩
theorem rule_6bcbf1f710e4_7 (e : Evidence) :
    review check_6bcbf1f710e4_7 e = .missing ↔ gap check_6bcbf1f710e4_7 e :=
  gap_iff check_6bcbf1f710e4_7 e
example : tests check_6bcbf1f710e4_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第十二条（节选）　镇人民政府、街道办事处应当建立生活垃圾分类投放激励机制，
建立或设立事项
-/
def check_6bcbf1f710e4_12 : Rule := ⟨.establish, "镇人民政府、街道办事处", "生活垃圾分类投放激励机制"⟩
theorem rule_6bcbf1f710e4_12 (e : Evidence) :
    review check_6bcbf1f710e4_12 e = .missing ↔ gap check_6bcbf1f710e4_12 e :=
  gap_iff check_6bcbf1f710e4_12 e
example : tests check_6bcbf1f710e4_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第十八条（节选）　市、县级市容和环境卫生行政主管部门应当建立和完善市容和环境卫生责任区的监督检查制度，
建立与健全事项
-/
def check_54e14f82404f_18 : Rule := ⟨.both, "市、县级市容和环境卫生行政主管部门", "市容和环境卫生责任区的监督检查制度"⟩
theorem rule_54e14f82404f_18 (e : Evidence) :
    review check_54e14f82404f_18 e = .missing ↔ gap check_54e14f82404f_18 e :=
  gap_iff check_54e14f82404f_18 e
example : tests check_54e14f82404f_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第三十一条（节选）　文化旅游经营者应当制定旅游者安全保护制度和应急预案，
制定文件
-/
def check_fb670b6773b9_31 : Rule := ⟨.formulate, "文化旅游经营者", "旅游者安全保护制度和应急预案"⟩
theorem rule_fb670b6773b9_31 (e : Evidence) :
    review check_fb670b6773b9_31 e = .missing ↔ gap check_fb670b6773b9_31 e :=
  gap_iff check_fb670b6773b9_31 e
example : tests check_fb670b6773b9_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第三十九条（节选）　市、县级人民政府应当建立民宿管理的统筹协调工作机制，
建立或设立事项
-/
def check_fb670b6773b9_39 : Rule := ⟨.establish, "市、县级人民政府", "民宿管理的统筹协调工作机制"⟩
theorem rule_fb670b6773b9_39 (e : Evidence) :
    review check_fb670b6773b9_39 e = .missing ↔ gap check_fb670b6773b9_39 e :=
  gap_iff check_fb670b6773b9_39 e
example : tests check_fb670b6773b9_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第十条（节选）　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当制定服务标准，
制定文件
-/
def check_91b5f1221b2f_10 : Rule := ⟨.formulate, "政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等", "服务标准"⟩
theorem rule_91b5f1221b2f_10 (e : Evidence) :
    review check_91b5f1221b2f_10 e = .missing ↔ gap check_91b5f1221b2f_10 e :=
  gap_iff check_91b5f1221b2f_10 e
example : tests check_91b5f1221b2f_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第二十八条（节选）　国家机关、企业事业单位和社会组织应当将文明行为培训纳入本单位入职培训、岗位培训内容。
纳入或列入事项
-/
def check_91b5f1221b2f_28 : Rule := ⟨.includeIn "本单位入职培训、岗位培训内容", "国家机关、企业事业单位和社会组织", "文明行为培训"⟩
theorem rule_91b5f1221b2f_28 (e : Evidence) :
    review check_91b5f1221b2f_28 e = .missing ↔ gap check_91b5f1221b2f_28 e :=
  gap_iff check_91b5f1221b2f_28 e
example : tests check_91b5f1221b2f_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立健全表彰奖励制度，
建立与健全事项
-/
def check_91b5f1221b2f_31 : Rule := ⟨.both, "市、县（市、区）人民政府", "表彰奖励制度"⟩
theorem rule_91b5f1221b2f_31 (e : Evidence) :
    review check_91b5f1221b2f_31 e = .missing ↔ gap check_91b5f1221b2f_31 e :=
  gap_iff check_91b5f1221b2f_31 e
example : tests check_91b5f1221b2f_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第十七条（节选）　市、县级人民政府应当制定饮用水水源水质污染事件应急方案，
制定文件
-/
def check_bf13a5c89a4c_17 : Rule := ⟨.formulate, "市、县级人民政府", "饮用水水源水质污染事件应急方案"⟩
theorem rule_bf13a5c89a4c_17 (e : Evidence) :
    review check_bf13a5c89a4c_17 e = .missing ↔ gap check_bf13a5c89a4c_17 e :=
  gap_iff check_bf13a5c89a4c_17 e
example : tests check_bf13a5c89a4c_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第十六条（节选）　市、沿海县级人民政府及其有关部门应当建立低效用海退出机制。
建立或设立事项
-/
def check_b1902ca1f376_16 : Rule := ⟨.establish, "市、沿海县级人民政府及其有关部门", "低效用海退出机制"⟩
theorem rule_b1902ca1f376_16 (e : Evidence) :
    review check_b1902ca1f376_16 e = .missing ↔ gap check_b1902ca1f376_16 e :=
  gap_iff check_b1902ca1f376_16 e
example : tests check_b1902ca1f376_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第五条（节选）　市、县级人民政府应当将矛盾纠纷预防化解工作纳入国民经济和社会发展规划、法治政府建设内容，
纳入或列入事项
-/
def check_9cb46f0e8a75_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、法治政府建设内容", "市、县级人民政府", "矛盾纠纷预防化解工作"⟩
theorem rule_9cb46f0e8a75_5 (e : Evidence) :
    review check_9cb46f0e8a75_5 e = .missing ↔ gap check_9cb46f0e8a75_5 e :=
  gap_iff check_9cb46f0e8a75_5 e
example : tests check_9cb46f0e8a75_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第十条（节选）　市、县级人民政府及其有关部门应当建立健全重大行政决策社会风险评估机制，
建立与健全事项
-/
def check_9cb46f0e8a75_10 : Rule := ⟨.both, "市、县级人民政府及其有关部门", "重大行政决策社会风险评估机制"⟩
theorem rule_9cb46f0e8a75_10 (e : Evidence) :
    review check_9cb46f0e8a75_10 e = .missing ↔ gap check_9cb46f0e8a75_10 e :=
  gap_iff check_9cb46f0e8a75_10 e
example : tests check_9cb46f0e8a75_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第二十八条（节选）　社会治安综合治理中心应当建立健全排查发现、会商研判、风险预警、应急处置、复盘回溯、督办问责等机制，
建立与健全事项
-/
def check_9cb46f0e8a75_28 : Rule := ⟨.both, "社会治安综合治理中心", "排查发现、会商研判、风险预警、应急处置、复盘回溯、督办问责等机制"⟩
theorem rule_9cb46f0e8a75_28 (e : Evidence) :
    review check_9cb46f0e8a75_28 e = .missing ↔ gap check_9cb46f0e8a75_28 e :=
  gap_iff check_9cb46f0e8a75_28 e
example : tests check_9cb46f0e8a75_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第三十四条（节选）　市、县级人民政府应当将矛盾纠纷预防化解工作所需经费列入财政预算。
纳入或列入事项
-/
def check_9cb46f0e8a75_34 : Rule := ⟨.includeIn "财政预算", "市、县级人民政府", "矛盾纠纷预防化解工作所需经费"⟩
theorem rule_9cb46f0e8a75_34 (e : Evidence) :
    review check_9cb46f0e8a75_34 e = .missing ↔ gap check_9cb46f0e8a75_34 e :=
  gap_iff check_9cb46f0e8a75_34 e
example : tests check_9cb46f0e8a75_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第二十四条（节选）　市、县级文化行政主管部门应当建立红色资源保护责任评估机制，
建立或设立事项
-/
def check_af3e5da15d36_24 : Rule := ⟨.establish, "市、县级文化行政主管部门", "红色资源保护责任评估机制"⟩
theorem rule_af3e5da15d36_24 (e : Evidence) :
    review check_af3e5da15d36_24 e = .missing ↔ gap check_af3e5da15d36_24 e :=
  gap_iff check_af3e5da15d36_24 e
example : tests check_af3e5da15d36_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第二十八条（节选）　教育行政主管部门、各类教育机构应当将红色资源及保护知识纳入教育教学内容，
纳入或列入事项
-/
def check_af3e5da15d36_28 : Rule := ⟨.includeIn "教育教学内容", "教育行政主管部门、各类教育机构", "红色资源及保护知识"⟩
theorem rule_af3e5da15d36_28 (e : Evidence) :
    review check_af3e5da15d36_28 e = .missing ↔ gap check_af3e5da15d36_28 e :=
  gap_iff check_af3e5da15d36_28 e
example : tests check_af3e5da15d36_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
