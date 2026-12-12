import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当完善公共资源交易制度，
健全或完善事项
-/
def check_51c0390a6eaf_17 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "公共资源交易制度"⟩
theorem rule_51c0390a6eaf_17 (e : Evidence) :
    review check_51c0390a6eaf_17 e = .missing ↔ gap check_51c0390a6eaf_17 e :=
  gap_iff check_51c0390a6eaf_17 e
example : tests check_51c0390a6eaf_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当完善经济运行监测长效机制，
健全或完善事项
-/
def check_51c0390a6eaf_27 : Rule := ⟨.improve, "市、县（市、区）人民政府", "经济运行监测长效机制"⟩
theorem rule_51c0390a6eaf_27 (e : Evidence) :
    review check_51c0390a6eaf_27 e = .missing ↔ gap check_51c0390a6eaf_27 e :=
  gap_iff check_51c0390a6eaf_27 e
example : tests check_51c0390a6eaf_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当建立政务服务评价制度，
建立或设立事项
-/
def check_51c0390a6eaf_37 : Rule := ⟨.establish, "市、县（市、区）人民政府", "政务服务评价制度"⟩
theorem rule_51c0390a6eaf_37 (e : Evidence) :
    review check_51c0390a6eaf_37 e = .missing ↔ gap check_51c0390a6eaf_37 e :=
  gap_iff check_51c0390a6eaf_37 e
example : tests check_51c0390a6eaf_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第七条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_66b0fbec1776_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_66b0fbec1776_7 (e : Evidence) :
    review check_66b0fbec1776_7 e = .missing ↔ gap check_66b0fbec1776_7 e :=
  gap_iff check_66b0fbec1776_7 e
example : tests check_66b0fbec1776_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立主管部门和属地政府联合监管机制，
建立或设立事项
-/
def check_461c8651c8b6_31 : Rule := ⟨.establish, "市、县（市、区）人民政府", "主管部门和属地政府联合监管机制"⟩
theorem rule_461c8651c8b6_31 (e : Evidence) :
    review check_461c8651c8b6_31 e = .missing ↔ gap check_461c8651c8b6_31 e :=
  gap_iff check_461c8651c8b6_31 e
example : tests check_461c8651c8b6_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第三十三条（节选）　本市各级行政执法机关、人民法院、人民检察院应当建立大运河岸线保护行政执法和刑事司法衔接机制，
建立或设立事项
-/
def check_461c8651c8b6_33 : Rule := ⟨.establish, "本市各级行政执法机关、人民法院、人民检察院", "大运河岸线保护行政执法和刑事司法衔接机制"⟩
theorem rule_461c8651c8b6_33 (e : Evidence) :
    review check_461c8651c8b6_33 e = .missing ↔ gap check_461c8651c8b6_33 e :=
  gap_iff check_461c8651c8b6_33 e
example : tests check_461c8651c8b6_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第五条（节选）　市、县（市、区）人民政府，济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会应当将文明行为促进工作纳入本辖区经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_cc49fe915bac_5 : Rule := ⟨.includeIn "本辖区经济和社会发展规划及年度计划", "市、县（市、区）人民政府，济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会", "文明行为促进工作"⟩
theorem rule_cc49fe915bac_5 (e : Evidence) :
    review check_cc49fe915bac_5 e = .missing ↔ gap check_cc49fe915bac_5 e :=
  gap_iff check_cc49fe915bac_5 e
example : tests check_cc49fe915bac_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第三十四条（节选）　市、县（市、区）人民政府，济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会和有关部门应当建立健全文明行为表扬奖励制度，
建立与健全事项
-/
def check_cc49fe915bac_34 : Rule := ⟨.both, "市、县（市、区）人民政府，济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会和有关部门", "文明行为表扬奖励制度"⟩
theorem rule_cc49fe915bac_34 (e : Evidence) :
    review check_cc49fe915bac_34 e = .missing ↔ gap check_cc49fe915bac_34 e :=
  gap_iff check_cc49fe915bac_34 e
example : tests check_cc49fe915bac_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文物保护事业纳入国民经济和社会发展规划以及国土空间规划，
纳入或列入事项
-/
def check_7ab21dc29727_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及国土空间规划", "市、县（市、区）人民政府", "文物保护事业"⟩
theorem rule_7ab21dc29727_5 (e : Evidence) :
    review check_7ab21dc29727_5 e = .missing ↔ gap check_7ab21dc29727_5 e :=
  gap_iff check_7ab21dc29727_5 e
example : tests check_7ab21dc29727_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第三十条（节选）　市、县（市、区）人民政府文物行政部门和依法承担文物行政执法职能的机构，应当建立健全文物保护监督检查制度，
建立与健全事项
-/
def check_7ab21dc29727_30 : Rule := ⟨.both, "市、县（市、区）人民政府文物行政部门和依法承担文物行政执法职能的机构，", "文物保护监督检查制度"⟩
theorem rule_7ab21dc29727_30 (e : Evidence) :
    review check_7ab21dc29727_30 e = .missing ↔ gap check_7ab21dc29727_30 e :=
  gap_iff check_7ab21dc29727_30 e
example : tests check_7ab21dc29727_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五条（节选）　市、县（市、区）人民政府应当将建设智慧城市、促进智慧应用、发展智慧经济纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_9749cb09df81_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "建设智慧城市、促进智慧应用、发展智慧经济"⟩
theorem rule_9749cb09df81_5 (e : Evidence) :
    review check_9749cb09df81_5 e = .missing ↔ gap check_9749cb09df81_5 e :=
  gap_iff check_9749cb09df81_5 e
example : tests check_9749cb09df81_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十九条（节选）　市人民政府应当建立智慧城市建设评估体系，
建立或设立事项
-/
def check_9749cb09df81_59 : Rule := ⟨.establish, "市人民政府", "智慧城市建设评估体系"⟩
theorem rule_9749cb09df81_59 (e : Evidence) :
    review check_9749cb09df81_59 e = .missing ↔ gap check_9749cb09df81_59 e :=
  gap_iff check_9749cb09df81_59 e
example : tests check_9749cb09df81_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第六十条（节选）　市、县（市、区）人民政府应当建立智慧城市建设和管理督导检查制度，
建立或设立事项
-/
def check_9749cb09df81_60 : Rule := ⟨.establish, "市、县（市、区）人民政府", "智慧城市建设和管理督导检查制度"⟩
theorem rule_9749cb09df81_60 (e : Evidence) :
    review check_9749cb09df81_60 e = .missing ↔ gap check_9749cb09df81_60 e :=
  gap_iff check_9749cb09df81_60 e
example : tests check_9749cb09df81_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四条（节选）　市、县（市、区）人民政府应当将水环境保护经费纳入财政预算，
纳入或列入事项
-/
def check_037a28b8c8f0_4 : Rule := ⟨.includeIn "财政预算", "市、县（市、区）人民政府", "水环境保护经费"⟩
theorem rule_037a28b8c8f0_4 (e : Evidence) :
    review check_037a28b8c8f0_4 e = .missing ↔ gap check_037a28b8c8f0_4 e :=
  gap_iff check_037a28b8c8f0_4 e
example : tests check_037a28b8c8f0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当制定河湖岸线保护开发利用规划，
制定文件
-/
def check_037a28b8c8f0_24 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "河湖岸线保护开发利用规划"⟩
theorem rule_037a28b8c8f0_24 (e : Evidence) :
    review check_037a28b8c8f0_24 e = .missing ↔ gap check_037a28b8c8f0_24 e :=
  gap_iff check_037a28b8c8f0_24 e
example : tests check_037a28b8c8f0_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第四条（节选）　市、沿河县（市、区）人民政府应当将泗河保护管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e4bb4907277a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、沿河县（市、区）人民政府", "泗河保护管理"⟩
theorem rule_e4bb4907277a_4 (e : Evidence) :
    review check_e4bb4907277a_4 e = .missing ↔ gap check_e4bb4907277a_4 e :=
  gap_iff check_e4bb4907277a_4 e
example : tests check_e4bb4907277a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立湿地保护执法协作、信息通报和数据共享机制，
建立或设立事项
-/
def check_868d250f2187_25 : Rule := ⟨.establish, "市、县（市、区）人民政府", "湿地保护执法协作、信息通报和数据共享机制"⟩
theorem rule_868d250f2187_25 (e : Evidence) :
    review check_868d250f2187_25 e = .missing ↔ gap check_868d250f2187_25 e :=
  gap_iff check_868d250f2187_25 e
example : tests check_868d250f2187_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第四条（节选）　市、县（市、区）人民政府应当将物业管理纳入基层社会治理体系，
纳入或列入事项
-/
def check_c8b7975faa86_4 : Rule := ⟨.includeIn "基层社会治理体系", "市、县（市、区）人民政府", "物业管理"⟩
theorem rule_c8b7975faa86_4 (e : Evidence) :
    review check_c8b7975faa86_4 e = .missing ↔ gap check_c8b7975faa86_4 e :=
  gap_iff check_c8b7975faa86_4 e
example : tests check_c8b7975faa86_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十六条（节选）　物业主管部门应当建立住宅专项维修资金公示和查询制度。
建立或设立事项
-/
def check_c8b7975faa86_56 : Rule := ⟨.establish, "物业主管部门", "住宅专项维修资金公示和查询制度"⟩
theorem rule_c8b7975faa86_56 (e : Evidence) :
    review check_c8b7975faa86_56 e = .missing ↔ gap check_c8b7975faa86_56 e :=
  gap_iff check_c8b7975faa86_56 e
example : tests check_c8b7975faa86_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
