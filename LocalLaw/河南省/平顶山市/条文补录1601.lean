import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第三十五条（节选）　市、县（市）、区人民政府应当建立优化营商环境工作奖惩机制，
建立或设立事项
-/
def check_06d138934ef5_35 : Rule := ⟨.establish, "市、县（市）、区人民政府", "优化营商环境工作奖惩机制"⟩
theorem rule_06d138934ef5_35 (e : Evidence) :
    review check_06d138934ef5_35 e = .missing ↔ gap check_06d138934ef5_35 e :=
  gap_iff check_06d138934ef5_35 e
example : tests check_06d138934ef5_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第四条（节选）　市、县（市）、区人民政府应当将传统村落保护经费列入本级财政预算，
纳入或列入事项
-/
def check_de5ed7ab6582_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（市）、区人民政府", "传统村落保护经费"⟩
theorem rule_de5ed7ab6582_4 (e : Evidence) :
    review check_de5ed7ab6582_4 e = .missing ↔ gap check_de5ed7ab6582_4 e :=
  gap_iff check_de5ed7ab6582_4 e
example : tests check_de5ed7ab6582_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第二十条（节选）　市、县（市）、区人民政府应当将传统村落纳入本地旅游发展规划和乡村旅游规划，
纳入或列入事项
-/
def check_de5ed7ab6582_20 : Rule := ⟨.includeIn "本地旅游发展规划和乡村旅游规划", "市、县（市）、区人民政府", "传统村落"⟩
theorem rule_de5ed7ab6582_20 (e : Evidence) :
    review check_de5ed7ab6582_20 e = .missing ↔ gap check_de5ed7ab6582_20 e :=
  gap_iff check_de5ed7ab6582_20 e
example : tests check_de5ed7ab6582_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第二十二条（节选）　市、县（市）、区人民政府住房城乡建设主管部门应当建立传统村落常态化监督管理机制，
建立或设立事项
-/
def check_de5ed7ab6582_22 : Rule := ⟨.establish, "市、县（市）、区人民政府住房城乡建设主管部门", "传统村落常态化监督管理机制"⟩
theorem rule_de5ed7ab6582_22 (e : Evidence) :
    review check_de5ed7ab6582_22 e = .missing ↔ gap check_de5ed7ab6582_22 e :=
  gap_iff check_de5ed7ab6582_22 e
example : tests check_de5ed7ab6582_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第十九条（节选）　县（市）、区人民政府住房城乡建设、人力资源和社会保障主管部门应当建立乡村建设工匠培养制度，
建立或设立事项
-/
def check_c797a636dfcc_19 : Rule := ⟨.establish, "县（市）、区人民政府住房城乡建设、人力资源和社会保障主管部门", "乡村建设工匠培养制度"⟩
theorem rule_c797a636dfcc_19 (e : Evidence) :
    review check_c797a636dfcc_19 e = .missing ↔ gap check_c797a636dfcc_19 e :=
  gap_iff check_c797a636dfcc_19 e
example : tests check_c797a636dfcc_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第二十条（节选）　县（市）、区人民政府农业农村、自然资源和规划、住房城乡建设等部门和乡镇人民政府应当建立农村违法自建住房举报制度，
建立或设立事项
-/
def check_c797a636dfcc_20 : Rule := ⟨.establish, "县（市）、区人民政府农业农村、自然资源和规划、住房城乡建设等部门和乡镇人民政府", "农村违法自建住房举报制度"⟩
theorem rule_c797a636dfcc_20 (e : Evidence) :
    review check_c797a636dfcc_20 e = .missing ↔ gap check_c797a636dfcc_20 e :=
  gap_iff check_c797a636dfcc_20 e
example : tests check_c797a636dfcc_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第十九条（节选）　区人民政府、管委会应当建立违法建设责任制和日常巡查制度，
建立或设立事项
-/
def check_fc9e81568cf3_19 : Rule := ⟨.establish, "区人民政府、管委会", "违法建设责任制和日常巡查制度"⟩
theorem rule_fc9e81568cf3_19 (e : Evidence) :
    review check_fc9e81568cf3_19 e = .missing ↔ gap check_fc9e81568cf3_19 e :=
  gap_iff check_fc9e81568cf3_19 e
example : tests check_fc9e81568cf3_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第三十二条（节选）　市、县（市）、石龙区人民政府应当建立健全城市公共汽车客运补贴、补偿制度和成本监审办法，
建立与健全事项
-/
def check_010104d99d63_32 : Rule := ⟨.both, "市、县（市）、石龙区人民政府", "城市公共汽车客运补贴、补偿制度和成本监审办法"⟩
theorem rule_010104d99d63_32 (e : Evidence) :
    review check_010104d99d63_32 e = .missing ↔ gap check_010104d99d63_32 e :=
  gap_iff check_010104d99d63_32 e
example : tests check_010104d99d63_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第十五条（节选）　建设工程项目应当将附属绿化工程费用纳入投资预算。
纳入或列入事项
-/
def check_64d87ce544c6_15 : Rule := ⟨.includeIn "投资预算", "建设工程项目", "附属绿化工程费用"⟩
theorem rule_64d87ce544c6_15 (e : Evidence) :
    review check_64d87ce544c6_15 e = .missing ↔ gap check_64d87ce544c6_15 e :=
  gap_iff check_64d87ce544c6_15 e
example : tests check_64d87ce544c6_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第三十五条（节选）　市、县（市）、石龙区城市绿化行政主管部门，应当建立古树名木和古树后续资源档案，
建立或设立事项
-/
def check_64d87ce544c6_35 : Rule := ⟨.establish, "市、县（市）、石龙区城市绿化行政主管部门，", "古树名木和古树后续资源档案"⟩
theorem rule_64d87ce544c6_35 (e : Evidence) :
    review check_64d87ce544c6_35 e = .missing ↔ gap check_64d87ce544c6_35 e :=
  gap_iff check_64d87ce544c6_35 e
example : tests check_64d87ce544c6_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第十八条（节选）　乡镇人民政府应当将公共消防设施纳入消防安全网格化管理范围，
纳入或列入事项
-/
def check_9665922ead78_18 : Rule := ⟨.includeIn "消防安全网格化管理范围", "乡镇人民政府", "公共消防设施"⟩
theorem rule_9665922ead78_18 (e : Evidence) :
    review check_9665922ead78_18 e = .missing ↔ gap check_9665922ead78_18 e :=
  gap_iff check_9665922ead78_18 e
example : tests check_9665922ead78_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第二十一条（节选）　自然资源和规划部门应当将电动车充电车位的配建纳入新建居民住宅区规划。
纳入或列入事项
-/
def check_9665922ead78_21 : Rule := ⟨.includeIn "新建居民住宅区规划", "自然资源和规划部门", "电动车充电车位的配建"⟩
theorem rule_9665922ead78_21 (e : Evidence) :
    review check_9665922ead78_21 e = .missing ↔ gap check_9665922ead78_21 e :=
  gap_iff check_9665922ead78_21 e
example : tests check_9665922ead78_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门办理政务服务事项，应当制定文明服务规范，
制定文件
-/
def check_050614f793e3_9 : Rule := ⟨.formulate, "市、县（市、区）人民政府及其有关部门办理政务服务事项，", "文明服务规范"⟩
theorem rule_050614f793e3_9 (e : Evidence) :
    review check_050614f793e3_9 e = .missing ↔ gap check_050614f793e3_9 e :=
  gap_iff check_050614f793e3_9 e
example : tests check_050614f793e3_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第十条（节选）　公共服务行业、单位应当制定文明服务规范，
制定文件
-/
def check_050614f793e3_10 : Rule := ⟨.formulate, "公共服务行业、单位", "文明服务规范"⟩
theorem rule_050614f793e3_10 (e : Evidence) :
    review check_050614f793e3_10 e = .missing ↔ gap check_050614f793e3_10 e :=
  gap_iff check_050614f793e3_10 e
example : tests check_050614f793e3_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_050614f793e3_27 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_050614f793e3_27 (e : Evidence) :
    review check_050614f793e3_27 e = .missing ↔ gap check_050614f793e3_27 e :=
  gap_iff check_050614f793e3_27 e
example : tests check_050614f793e3_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立文明行为先进人物的帮扶和礼遇制度，
建立或设立事项
-/
def check_050614f793e3_34 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文明行为先进人物的帮扶和礼遇制度"⟩
theorem rule_050614f793e3_34 (e : Evidence) :
    review check_050614f793e3_34 e = .missing ↔ gap check_050614f793e3_34 e :=
  gap_iff check_050614f793e3_34 e
example : tests check_050614f793e3_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十五条（节选）　公安、交通运输、城市管理、生态环境、市场监管、卫生健康、民政、文化旅游等部门，应当建立健全日常检查制度，
建立与健全事项
-/
def check_050614f793e3_35 : Rule := ⟨.both, "公安、交通运输、城市管理、生态环境、市场监管、卫生健康、民政、文化旅游等部门，", "日常检查制度"⟩
theorem rule_050614f793e3_35 (e : Evidence) :
    review check_050614f793e3_35 e = .missing ↔ gap check_050614f793e3_35 e :=
  gap_iff check_050614f793e3_35 e
example : tests check_050614f793e3_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十六条（节选）　市、县（市、区）人民政府、精神文明建设指导委员会及其办事机构应当建立、健全文明行为促进目标责任制和考评制度，
建立与健全事项
-/
def check_050614f793e3_36 : Rule := ⟨.both, "市、县（市、区）人民政府、精神文明建设指导委员会及其办事机构", "文明行为促进目标责任制和考评制度"⟩
theorem rule_050614f793e3_36 (e : Evidence) :
    review check_050614f793e3_36 e = .missing ↔ gap check_050614f793e3_36 e :=
  gap_iff check_050614f793e3_36 e
example : tests check_050614f793e3_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当制定汝瓷文化人才培养、引进政策，
制定文件
-/
def check_501c16c9925d_21 : Rule := ⟨.formulate, "市、县（市）、区人民政府", "汝瓷文化人才培养、引进政策"⟩
theorem rule_501c16c9925d_21 (e : Evidence) :
    review check_501c16c9925d_21 e = .missing ↔ gap check_501c16c9925d_21 e :=
  gap_iff check_501c16c9925d_21 e
example : tests check_501c16c9925d_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第二十四条（节选）　市、县（市）、石龙区人民政府应当制定支持汝瓷产业集聚发展措施，
制定文件
-/
def check_501c16c9925d_24 : Rule := ⟨.formulate, "市、县（市）、石龙区人民政府", "支持汝瓷产业集聚发展措施"⟩
theorem rule_501c16c9925d_24 (e : Evidence) :
    review check_501c16c9925d_24 e = .missing ↔ gap check_501c16c9925d_24 e :=
  gap_iff check_501c16c9925d_24 e
example : tests check_501c16c9925d_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十七条（节选）　县（市、区）人民政府应当建立河道日常保洁、养护管理制度和河道保洁常态化巡查制度，
建立或设立事项
-/
def check_64c74ade5b74_17 : Rule := ⟨.establish, "县（市、区）人民政府", "河道日常保洁、养护管理制度和河道保洁常态化巡查制度"⟩
theorem rule_64c74ade5b74_17 (e : Evidence) :
    review check_64c74ade5b74_17 e = .missing ↔ gap check_64c74ade5b74_17 e :=
  gap_iff check_64c74ade5b74_17 e
example : tests check_64c74ade5b74_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第四条（节选）　市、县（市、区）人民政府应当将节约用水工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e66fd5f03f7b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "节约用水工作"⟩
theorem rule_e66fd5f03f7b_4 (e : Evidence) :
    review check_e66fd5f03f7b_4 e = .missing ↔ gap check_e66fd5f03f7b_4 e :=
  gap_iff check_e66fd5f03f7b_4 e
example : tests check_e66fd5f03f7b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第十九条（节选）　新建、改建、扩建的建设项目，应当制定节水措施方案，
制定文件
-/
def check_e66fd5f03f7b_19 : Rule := ⟨.formulate, "新建、改建、扩建的建设项目，", "节水措施方案"⟩
theorem rule_e66fd5f03f7b_19 (e : Evidence) :
    review check_e66fd5f03f7b_19 e = .missing ↔ gap check_e66fd5f03f7b_19 e :=
  gap_iff check_e66fd5f03f7b_19 e
example : tests check_e66fd5f03f7b_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
