import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立健康监测评价制度，
建立或设立事项
-/
def check_e6dcb20bf463_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "健康监测评价制度"⟩
theorem rule_e6dcb20bf463_17 (e : Evidence) :
    review check_e6dcb20bf463_17 e = .missing ↔ gap check_e6dcb20bf463_17 e :=
  gap_iff check_e6dcb20bf463_17 e
example : tests check_e6dcb20bf463_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十三条（节选）　卫生健康主管部门应当建立公众公共卫生服务需求征询制度和公众参与的公共卫生服务考核评价制度，
建立或设立事项
-/
def check_e6dcb20bf463_63 : Rule := ⟨.establish, "卫生健康主管部门", "公众公共卫生服务需求征询制度和公众参与的公共卫生服务考核评价制度"⟩
theorem rule_e6dcb20bf463_63 (e : Evidence) :
    review check_e6dcb20bf463_63 e = .missing ↔ gap check_e6dcb20bf463_63 e :=
  gap_iff check_e6dcb20bf463_63 e
example : tests check_e6dcb20bf463_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第十八条（节选）　市公安局应当建立全市统一的养犬管理信息服务系统，
建立或设立事项
-/
def check_c37eababe586_18 : Rule := ⟨.establish, "市公安局", "全市统一的养犬管理信息服务系统"⟩
theorem rule_c37eababe586_18 (e : Evidence) :
    review check_c37eababe586_18 e = .missing ↔ gap check_c37eababe586_18 e :=
  gap_iff check_c37eababe586_18 e
example : tests check_c37eababe586_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第四十一条（节选）　市、县级人民政府民政部门应当建立养老机构等级评定和养老服务质量监测评估制度，
建立或设立事项
-/
def check_33cafc872240_41 : Rule := ⟨.establish, "市、县级人民政府民政部门", "养老机构等级评定和养老服务质量监测评估制度"⟩
theorem rule_33cafc872240_41 (e : Evidence) :
    review check_33cafc872240_41 e = .missing ↔ gap check_33cafc872240_41 e :=
  gap_iff check_33cafc872240_41 e
example : tests check_33cafc872240_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第四条（节选）　市、县（市、区）人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7b42560fa6aa_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "市容和环境卫生事业"⟩
theorem rule_7b42560fa6aa_4 (e : Evidence) :
    review check_7b42560fa6aa_4 e = .missing ↔ gap check_7b42560fa6aa_4 e :=
  gap_iff check_7b42560fa6aa_4 e
example : tests check_7b42560fa6aa_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第四十四条（节选）　市容和环境卫生行政主管部门应当建立市容和环境卫生诚信评价制度，
建立或设立事项
-/
def check_7b42560fa6aa_44 : Rule := ⟨.establish, "市容和环境卫生行政主管部门", "市容和环境卫生诚信评价制度"⟩
theorem rule_7b42560fa6aa_44 (e : Evidence) :
    review check_7b42560fa6aa_44 e = .missing ↔ gap check_7b42560fa6aa_44 e :=
  gap_iff check_7b42560fa6aa_44 e
example : tests check_7b42560fa6aa_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第五条（节选）　市、县（市、区）人民政府应当将志愿服务事业纳入国民经济和社会发展规划和计划，
纳入或列入事项
-/
def check_17ad3fe628fc_5 : Rule := ⟨.includeIn "国民经济和社会发展规划和计划", "市、县（市、区）人民政府", "志愿服务事业"⟩
theorem rule_17ad3fe628fc_5 (e : Evidence) :
    review check_17ad3fe628fc_5 e = .missing ↔ gap check_17ad3fe628fc_5 e :=
  gap_iff check_17ad3fe628fc_5 e
example : tests check_17ad3fe628fc_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第八条（节选）　市、县级人民政府应当将快递业发展纳入本级国民经济和发展规划，
纳入或列入事项
-/
def check_f974640b952f_8 : Rule := ⟨.includeIn "本级国民经济和发展规划", "市、县级人民政府", "快递业发展"⟩
theorem rule_f974640b952f_8 (e : Evidence) :
    review check_f974640b952f_8 e = .missing ↔ gap check_f974640b952f_8 e :=
  gap_iff check_f974640b952f_8 e
example : tests check_f974640b952f_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第二十二条（节选）　市、县级人民政府应当建立健全闲置教育设施处置利用机制。
建立与健全事项
-/
def check_e347f538f52d_22 : Rule := ⟨.both, "市、县级人民政府", "闲置教育设施处置利用机制"⟩
theorem rule_e347f538f52d_22 (e : Evidence) :
    review check_e347f538f52d_22 e = .missing ↔ gap check_e347f538f52d_22 e :=
  gap_iff check_e347f538f52d_22 e
example : tests check_e347f538f52d_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_f0b9aacd1562_6 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_f0b9aacd1562_6 (e : Evidence) :
    review check_f0b9aacd1562_6 e = .missing ↔ gap check_f0b9aacd1562_6 e :=
  gap_iff check_f0b9aacd1562_6 e
example : tests check_f0b9aacd1562_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立健全文明行为表彰奖励制度和先进人物礼遇、困难帮扶制度。
建立与健全事项
-/
def check_f0b9aacd1562_18 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为表彰奖励制度和先进人物礼遇、困难帮扶制度"⟩
theorem rule_f0b9aacd1562_18 (e : Evidence) :
    review check_f0b9aacd1562_18 e = .missing ↔ gap check_f0b9aacd1562_18 e :=
  gap_iff check_f0b9aacd1562_18 e
example : tests check_f0b9aacd1562_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第二十条（节选）　志愿服务组织应当建立志愿服务记录、评价和时间储蓄制度等志愿服务保障和激励机制。
建立或设立事项
-/
def check_f0b9aacd1562_20 : Rule := ⟨.establish, "志愿服务组织", "志愿服务记录、评价和时间储蓄制度等志愿服务保障和激励机制"⟩
theorem rule_f0b9aacd1562_20 (e : Evidence) :
    review check_f0b9aacd1562_20 e = .missing ↔ gap check_f0b9aacd1562_20 e :=
  gap_iff check_f0b9aacd1562_20 e
example : tests check_f0b9aacd1562_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第八条（节选）　餐饮服务经营者应当建立节约用餐提醒提示制度，
建立或设立事项
-/
def check_c3fdeebea18a_8 : Rule := ⟨.establish, "餐饮服务经营者", "节约用餐提醒提示制度"⟩
theorem rule_c3fdeebea18a_8 (e : Evidence) :
    review check_c3fdeebea18a_8 e = .missing ↔ gap check_c3fdeebea18a_8 e :=
  gap_iff check_c3fdeebea18a_8 e
example : tests check_c3fdeebea18a_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
