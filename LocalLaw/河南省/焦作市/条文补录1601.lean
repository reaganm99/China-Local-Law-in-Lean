import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第十九条（节选）　学校应当建立健全安全管理制度和工作责任制，
建立与健全事项
-/
def check_f3cca04da104_19 : Rule := ⟨.both, "学校", "安全管理制度和工作责任制"⟩
theorem rule_f3cca04da104_19 (e : Evidence) :
    review check_f3cca04da104_19 e = .missing ↔ gap check_f3cca04da104_19 e :=
  gap_iff check_f3cca04da104_19 e
example : tests check_f3cca04da104_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第四条（节选）　市、县（市、区）人民政府应当将公园事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d5c8356ed507_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "公园事业"⟩
theorem rule_d5c8356ed507_4 (e : Evidence) :
    review check_d5c8356ed507_4 e = .missing ↔ gap check_d5c8356ed507_4 e :=
  gap_iff check_d5c8356ed507_4 e
example : tests check_d5c8356ed507_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第十九条（节选）　有条件的公园应当设立志愿服务站，
建立或设立事项
-/
def check_d5c8356ed507_19 : Rule := ⟨.establish, "有条件的公园", "志愿服务站"⟩
theorem rule_d5c8356ed507_19 (e : Evidence) :
    review check_d5c8356ed507_19 e = .missing ↔ gap check_d5c8356ed507_19 e :=
  gap_iff check_d5c8356ed507_19 e
example : tests check_d5c8356ed507_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十一条（节选）　市、县（市、区）公园主管部门应当建立综合服务管理数字平台，
建立或设立事项
-/
def check_d5c8356ed507_21 : Rule := ⟨.establish, "市、县（市、区）公园主管部门", "综合服务管理数字平台"⟩
theorem rule_d5c8356ed507_21 (e : Evidence) :
    review check_d5c8356ed507_21 e = .missing ↔ gap check_d5c8356ed507_21 e :=
  gap_iff check_d5c8356ed507_21 e
example : tests check_d5c8356ed507_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当建立健全区域养老服务合作机制，
建立与健全事项
-/
def check_fcbba564cc12_31 : Rule := ⟨.both, "市、县（市）、区人民政府", "区域养老服务合作机制"⟩
theorem rule_fcbba564cc12_31 (e : Evidence) :
    review check_fcbba564cc12_31 e = .missing ↔ gap check_fcbba564cc12_31 e :=
  gap_iff check_fcbba564cc12_31 e
example : tests check_fcbba564cc12_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当建立老年人关爱服务机制，
建立或设立事项
-/
def check_fcbba564cc12_32 : Rule := ⟨.establish, "乡镇人民政府、街道办事处", "老年人关爱服务机制"⟩
theorem rule_fcbba564cc12_32 (e : Evidence) :
    review check_fcbba564cc12_32 e = .missing ↔ gap check_fcbba564cc12_32 e :=
  gap_iff check_fcbba564cc12_32 e
example : tests check_fcbba564cc12_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第九条（节选）　县（市）、区人民政府应当建立健全农村公路安全隐患排查治理机制，
建立与健全事项
-/
def check_80e786fd73f1_9 : Rule := ⟨.both, "县（市）、区人民政府", "农村公路安全隐患排查治理机制"⟩
theorem rule_80e786fd73f1_9 (e : Evidence) :
    review check_80e786fd73f1_9 e = .missing ↔ gap check_80e786fd73f1_9 e :=
  gap_iff check_80e786fd73f1_9 e
example : tests check_80e786fd73f1_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第七条（节选）　市、相关县（市）、区人民政府应当将北山生态环境保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_1083206f7556_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、相关县（市）、区人民政府", "北山生态环境保护工作"⟩
theorem rule_1083206f7556_7 (e : Evidence) :
    review check_1083206f7556_7 e = .missing ↔ gap check_1083206f7556_7 e :=
  gap_iff check_1083206f7556_7 e
example : tests check_1083206f7556_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三十八条（节选）　市、县（市）人民政府及其有关部门应当建立和完善国土空间规划常态化监管机制、行政执法联动机制、违法建设查处的信息共享机制，
建立与健全事项
-/
def check_ad3f4c51018f_38 : Rule := ⟨.both, "市、县（市）人民政府及其有关部门", "国土空间规划常态化监管机制、行政执法联动机制、违法建设查处的信息共享机制"⟩
theorem rule_ad3f4c51018f_38 (e : Evidence) :
    review check_ad3f4c51018f_38 e = .missing ↔ gap check_ad3f4c51018f_38 e :=
  gap_iff check_ad3f4c51018f_38 e
example : tests check_ad3f4c51018f_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第四条（节选）　市、县（市）、区人民政府应当将城乡社区治理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0adaa575d7d1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "城乡社区治理"⟩
theorem rule_0adaa575d7d1_4 (e : Evidence) :
    review check_0adaa575d7d1_4 e = .missing ↔ gap check_0adaa575d7d1_4 e :=
  gap_iff check_0adaa575d7d1_4 e
example : tests check_0adaa575d7d1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十六条（节选）　村（居）民委员会应当建立健全村（居）法律顾问制度，
建立与健全事项
-/
def check_0adaa575d7d1_26 : Rule := ⟨.both, "村（居）民委员会", "村（居）法律顾问制度"⟩
theorem rule_0adaa575d7d1_26 (e : Evidence) :
    review check_0adaa575d7d1_26 e = .missing ↔ gap check_0adaa575d7d1_26 e :=
  gap_iff check_0adaa575d7d1_26 e
example : tests check_0adaa575d7d1_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十八条（节选）　市、县（市）、区有关部门，乡镇人民政府、街道办事处应当健全城乡社区志愿服务体系，
健全或完善事项
-/
def check_0adaa575d7d1_28 : Rule := ⟨.improve, "市、县（市）、区有关部门，乡镇人民政府、街道办事处", "城乡社区志愿服务体系"⟩
theorem rule_0adaa575d7d1_28 (e : Evidence) :
    review check_0adaa575d7d1_28 e = .missing ↔ gap check_0adaa575d7d1_28 e :=
  gap_iff check_0adaa575d7d1_28 e
example : tests check_0adaa575d7d1_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第二十九条（节选）　市、县（市）、区有关部门应当将社会心理服务纳入城乡社区公共服务体系，
纳入或列入事项
-/
def check_0adaa575d7d1_29 : Rule := ⟨.includeIn "城乡社区公共服务体系", "市、县（市）、区有关部门", "社会心理服务"⟩
theorem rule_0adaa575d7d1_29 (e : Evidence) :
    review check_0adaa575d7d1_29 e = .missing ↔ gap check_0adaa575d7d1_29 e :=
  gap_iff check_0adaa575d7d1_29 e
example : tests check_0adaa575d7d1_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十七条（节选）　市、县（市）市容环境卫生行政主管部门应当编制城市夜景照明专项规划，
编制文件
-/
def check_207f9aafe634_27 : Rule := ⟨.compile, "市、县（市）市容环境卫生行政主管部门", "城市夜景照明专项规划"⟩
theorem rule_207f9aafe634_27 (e : Evidence) :
    review check_207f9aafe634_27 e = .missing ↔ gap check_207f9aafe634_27 e :=
  gap_iff check_207f9aafe634_27 e
example : tests check_207f9aafe634_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十八条（节选）　市、县（市）市容环境卫生行政主管部门应当编制环境卫生设施专项规划和建设计划，
编制文件
-/
def check_207f9aafe634_28 : Rule := ⟨.compile, "市、县（市）市容环境卫生行政主管部门", "环境卫生设施专项规划和建设计划"⟩
theorem rule_207f9aafe634_28 (e : Evidence) :
    review check_207f9aafe634_28 e = .missing ↔ gap check_207f9aafe634_28 e :=
  gap_iff check_207f9aafe634_28 e
example : tests check_207f9aafe634_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第三条（节选）　市、县（市、区）人民政府应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_49d37d16ddd2_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市绿化建设"⟩
theorem rule_49d37d16ddd2_3 (e : Evidence) :
    review check_49d37d16ddd2_3 e = .missing ↔ gap check_49d37d16ddd2_3 e :=
  gap_iff check_49d37d16ddd2_3 e
example : tests check_49d37d16ddd2_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当将城市绿化纳入城市数字化管理平台，
纳入或列入事项
-/
def check_49d37d16ddd2_31 : Rule := ⟨.includeIn "城市数字化管理平台", "市、县（市、区）人民政府", "城市绿化"⟩
theorem rule_49d37d16ddd2_31 (e : Evidence) :
    review check_49d37d16ddd2_31 e = .missing ↔ gap check_49d37d16ddd2_31 e :=
  gap_iff check_49d37d16ddd2_31 e
example : tests check_49d37d16ddd2_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第五条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0abe56a7124d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_0abe56a7124d_5 (e : Evidence) :
    review check_0abe56a7124d_5 e = .missing ↔ gap check_0abe56a7124d_5 e :=
  gap_iff check_0abe56a7124d_5 e
example : tests check_0abe56a7124d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第三十九条（节选）　市、沿河县（区）人民政府应当制定大沙河保护区突发事件应急预案。
制定文件
-/
def check_dbc64dfbe1ad_39 : Rule := ⟨.formulate, "市、沿河县（区）人民政府", "大沙河保护区突发事件应急预案"⟩
theorem rule_dbc64dfbe1ad_39 (e : Evidence) :
    review check_dbc64dfbe1ad_39 e = .missing ↔ gap check_dbc64dfbe1ad_39 e :=
  gap_iff check_dbc64dfbe1ad_39 e
example : tests check_dbc64dfbe1ad_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第二十二条（节选）　国家机关、企业事业单位和社会组织应当将文明行为规范纳入本单位职业规范要求、岗位培训和考核内容。
纳入或列入事项
-/
def check_9d349b93e0eb_22 : Rule := ⟨.includeIn "本单位职业规范要求、岗位培训和考核内容", "国家机关、企业事业单位和社会组织", "文明行为规范"⟩
theorem rule_9d349b93e0eb_22 (e : Evidence) :
    review check_9d349b93e0eb_22 e = .missing ↔ gap check_9d349b93e0eb_22 e :=
  gap_iff check_9d349b93e0eb_22 e
example : tests check_9d349b93e0eb_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第三十八条（节选）　教育部门应当将生活垃圾分类知识纳入幼儿园、中小学校、高等院校教育内容，
纳入或列入事项
-/
def check_a155eacb85eb_38 : Rule := ⟨.includeIn "幼儿园、中小学校、高等院校教育内容", "教育部门", "生活垃圾分类知识"⟩
theorem rule_a155eacb85eb_38 (e : Evidence) :
    review check_a155eacb85eb_38 e = .missing ↔ gap check_a155eacb85eb_38 e :=
  gap_iff check_a155eacb85eb_38 e
example : tests check_a155eacb85eb_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第四十五条（节选）　市、县（市、区）环境卫生主管部门，乡镇人民政府、街道办事处应当建立生活垃圾分类监督检查制度，
建立或设立事项
-/
def check_a155eacb85eb_45 : Rule := ⟨.establish, "市、县（市、区）环境卫生主管部门，乡镇人民政府、街道办事处", "生活垃圾分类监督检查制度"⟩
theorem rule_a155eacb85eb_45 (e : Evidence) :
    review check_a155eacb85eb_45 e = .missing ↔ gap check_a155eacb85eb_45 e :=
  gap_iff check_a155eacb85eb_45 e
example : tests check_a155eacb85eb_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
