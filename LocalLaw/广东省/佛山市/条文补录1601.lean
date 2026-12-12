import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第七条（节选）　街道办事处、镇人民政府应当将辖区内物业管理工作纳入基层社会治理体系，
纳入或列入事项
-/
def check_d79d5dd38fd4_7 : Rule := ⟨.includeIn "基层社会治理体系", "街道办事处、镇人民政府", "辖区内物业管理工作"⟩
theorem rule_d79d5dd38fd4_7 (e : Evidence) :
    review check_d79d5dd38fd4_7 e = .missing ↔ gap check_d79d5dd38fd4_7 e :=
  gap_iff check_d79d5dd38fd4_7 e
example : tests check_d79d5dd38fd4_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第二十二条（节选）　市、区人民政府民政部门应当建立本级居家养老服务指导中心，
建立或设立事项
-/
def check_cb2e96c044b7_22 : Rule := ⟨.establish, "市、区人民政府民政部门", "本级居家养老服务指导中心"⟩
theorem rule_cb2e96c044b7_22 (e : Evidence) :
    review check_cb2e96c044b7_22 e = .missing ↔ gap check_cb2e96c044b7_22 e :=
  gap_iff check_cb2e96c044b7_22 e
example : tests check_cb2e96c044b7_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第二十四条（节选）　居家社区养老服务组织开展养老服务期间，应当建立健全规章制度，
建立与健全事项
-/
def check_cb2e96c044b7_24 : Rule := ⟨.both, "居家社区养老服务组织开展养老服务期间，", "规章制度"⟩
theorem rule_cb2e96c044b7_24 (e : Evidence) :
    review check_cb2e96c044b7_24 e = .missing ↔ gap check_cb2e96c044b7_24 e :=
  gap_iff check_cb2e96c044b7_24 e
example : tests check_cb2e96c044b7_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十四条（节选）　区人民政府民政部门、区居家养老服务指导中心应当建立包括巡访标准、巡访频次、巡访方式等内容的巡访制度，
建立或设立事项
-/
def check_cb2e96c044b7_34 : Rule := ⟨.establish, "区人民政府民政部门、区居家养老服务指导中心", "包括巡访标准、巡访频次、巡访方式等内容的巡访制度"⟩
theorem rule_cb2e96c044b7_34 (e : Evidence) :
    review check_cb2e96c044b7_34 e = .missing ↔ gap check_cb2e96c044b7_34 e :=
  gap_iff check_cb2e96c044b7_34 e
example : tests check_cb2e96c044b7_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第六十七条（节选）　市、区人民政府应当建立健全市、区、镇（街道）、居（村）四级老年教育体系；
建立与健全事项
-/
def check_cb2e96c044b7_67 : Rule := ⟨.both, "市、区人民政府", "市、区、镇（街道）、居（村）四级老年教育体系"⟩
theorem rule_cb2e96c044b7_67 (e : Evidence) :
    review check_cb2e96c044b7_67 e = .missing ↔ gap check_cb2e96c044b7_67 e :=
  gap_iff check_cb2e96c044b7_67 e
example : tests check_cb2e96c044b7_67 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第十条（节选）　市人民政府应当建立历史文化保护信息管理和查询系统，
建立或设立事项
-/
def check_998ca2410280_10 : Rule := ⟨.establish, "市人民政府", "历史文化保护信息管理和查询系统"⟩
theorem rule_998ca2410280_10 (e : Evidence) :
    review check_998ca2410280_10 e = .missing ↔ gap check_998ca2410280_10 e :=
  gap_iff check_998ca2410280_10 e
example : tests check_998ca2410280_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第四条（节选）　市、区人民政府应当建立市场主体服务工作统筹协调机制，
建立或设立事项
-/
def check_72e00d8bb50e_4 : Rule := ⟨.establish, "市、区人民政府", "市场主体服务工作统筹协调机制"⟩
theorem rule_72e00d8bb50e_4 (e : Evidence) :
    review check_72e00d8bb50e_4 e = .missing ↔ gap check_72e00d8bb50e_4 e :=
  gap_iff check_72e00d8bb50e_4 e
example : tests check_72e00d8bb50e_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第七条（节选）　市、区人民政府应当制定市场主体最多只需要到综合性实体服务大厅办理一次的政务服务事项清单，
制定文件
-/
def check_72e00d8bb50e_7 : Rule := ⟨.formulate, "市、区人民政府", "市场主体最多只需要到综合性实体服务大厅办理一次的政务服务事项清单"⟩
theorem rule_72e00d8bb50e_7 (e : Evidence) :
    review check_72e00d8bb50e_7 e = .missing ↔ gap check_72e00d8bb50e_7 e :=
  gap_iff check_72e00d8bb50e_7 e
example : tests check_72e00d8bb50e_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第五条（节选）　市、区人民政府及其有关部门应当建立健全老字号保护传承和创新发展的长效机制；
建立与健全事项
-/
def check_f4ce1ba99966_5 : Rule := ⟨.both, "市、区人民政府及其有关部门", "老字号保护传承和创新发展的长效机制"⟩
theorem rule_f4ce1ba99966_5 (e : Evidence) :
    review check_f4ce1ba99966_5 e = .missing ↔ gap check_f4ce1ba99966_5 e :=
  gap_iff check_f4ce1ba99966_5 e
example : tests check_f4ce1ba99966_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第十一条（节选）　监理单位应当将监理扬尘治理情况纳入日常工作，
纳入或列入事项
-/
def check_c1a3000fc9b2_11 : Rule := ⟨.includeIn "日常工作", "监理单位", "监理扬尘治理情况"⟩
theorem rule_c1a3000fc9b2_11 (e : Evidence) :
    review check_c1a3000fc9b2_11 e = .missing ↔ gap check_c1a3000fc9b2_11 e :=
  gap_iff check_c1a3000fc9b2_11 e
example : tests check_c1a3000fc9b2_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第四条（节选）　市、区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8449a2a20fc1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "文明行为促进工作"⟩
theorem rule_8449a2a20fc1_4 (e : Evidence) :
    review check_8449a2a20fc1_4 e = .missing ↔ gap check_8449a2a20fc1_4 e :=
  gap_iff check_8449a2a20fc1_4 e
example : tests check_8449a2a20fc1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四条（节选）　市、区人民政府应当将残疾人事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ad368ed28607_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "残疾人事业"⟩
theorem rule_ad368ed28607_4 (e : Evidence) :
    review check_ad368ed28607_4 e = .missing ↔ gap check_ad368ed28607_4 e :=
  gap_iff check_ad368ed28607_4 e
example : tests check_ad368ed28607_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十八条（节选）　市、区人民政府应当将特殊教育纳入教育事业发展总体规划，
纳入或列入事项
-/
def check_ad368ed28607_18 : Rule := ⟨.includeIn "教育事业发展总体规划", "市、区人民政府", "特殊教育"⟩
theorem rule_ad368ed28607_18 (e : Evidence) :
    review check_ad368ed28607_18 e = .missing ↔ gap check_ad368ed28607_18 e :=
  gap_iff check_ad368ed28607_18 e
example : tests check_ad368ed28607_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第九条（节选）　市、区人民政府应当建立完善河涌水生态环境保护目标责任制和考核评价制度，
建立与健全事项
-/
def check_a0cb29cc9591_9 : Rule := ⟨.both, "市、区人民政府", "河涌水生态环境保护目标责任制和考核评价制度"⟩
theorem rule_a0cb29cc9591_9 (e : Evidence) :
    review check_a0cb29cc9591_9 e = .missing ↔ gap check_a0cb29cc9591_9 e :=
  gap_iff check_a0cb29cc9591_9 e
example : tests check_a0cb29cc9591_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第四条（节选）　市、区人民政府应当将海绵城市建设纳入国民经济和社会发展规划；
纳入或列入事项
-/
def check_8bd2d2edc5cc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "海绵城市建设"⟩
theorem rule_8bd2d2edc5cc_4 (e : Evidence) :
    review check_8bd2d2edc5cc_4 e = .missing ↔ gap check_8bd2d2edc5cc_4 e :=
  gap_iff check_8bd2d2edc5cc_4 e
example : tests check_8bd2d2edc5cc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第七条（节选）　镇人民政府、街道办事处应当建立矛盾纠纷多元化解制度，
建立或设立事项
-/
def check_2c8d2bc94a76_7 : Rule := ⟨.establish, "镇人民政府、街道办事处", "矛盾纠纷多元化解制度"⟩
theorem rule_2c8d2bc94a76_7 (e : Evidence) :
    review check_2c8d2bc94a76_7 e = .missing ↔ gap check_2c8d2bc94a76_7 e :=
  gap_iff check_2c8d2bc94a76_7 e
example : tests check_2c8d2bc94a76_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第二十二条（节选）　各级人民政府应当将经营性自建房使用安全监督管理工作经费纳入本级财政预算，
纳入或列入事项
-/
def check_e9b4d559a1b3_22 : Rule := ⟨.includeIn "本级财政预算", "各级人民政府", "经营性自建房使用安全监督管理工作经费"⟩
theorem rule_e9b4d559a1b3_22 (e : Evidence) :
    review check_e9b4d559a1b3_22 e = .missing ↔ gap check_e9b4d559a1b3_22 e :=
  gap_iff check_e9b4d559a1b3_22 e
example : tests check_e9b4d559a1b3_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
