import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第四条（节选）　市、县（市、区）人民政府（含十堰经济技术开发区管理委员会、武当山旅游经济特区管理委员会）应当将住宅小区物业服务与管理纳入现代服务业发展规划和社会治理体系，
纳入或列入事项
-/
def check_2c1429b4073b_4 : Rule := ⟨.includeIn "现代服务业发展规划和社会治理体系", "市、县（市、区）人民政府（含十堰经济技术开发区管理委员会、武当山旅游经济特区管理委员会）", "住宅小区物业服务与管理"⟩
theorem rule_2c1429b4073b_4 (e : Evidence) :
    review check_2c1429b4073b_4 e = .missing ↔ gap check_2c1429b4073b_4 e :=
  gap_iff check_2c1429b4073b_4 e
example : tests check_2c1429b4073b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当将农业面源污染防治纳入考核评价，
纳入或列入事项
-/
def check_2fa121d39c19_24 : Rule := ⟨.includeIn "考核评价", "市、县（市、区）人民政府", "农业面源污染防治"⟩
theorem rule_2fa121d39c19_24 (e : Evidence) :
    review check_2fa121d39c19_24 e = .missing ↔ gap check_2fa121d39c19_24 e :=
  gap_iff check_2fa121d39c19_24 e
example : tests check_2fa121d39c19_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第十四条（节选）　鼓励合法利用恐龙地质遗迹开展科学研究、科学普及、文化交流和宣传教育等活动，活动承办者应当制定保护方案，
制定文件
-/
def check_3641c42cccde_14 : Rule := ⟨.formulate, "鼓励合法利用恐龙地质遗迹开展科学研究、科学普及、文化交流和宣传教育等活动，活动承办者", "保护方案"⟩
theorem rule_3641c42cccde_14 (e : Evidence) :
    review check_3641c42cccde_14 e = .missing ↔ gap check_3641c42cccde_14 e :=
  gap_iff check_3641c42cccde_14 e
example : tests check_3641c42cccde_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_5a029a726531_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_5a029a726531_4 (e : Evidence) :
    review check_5a029a726531_4 e = .missing ↔ gap check_5a029a726531_4 e :=
  gap_iff check_5a029a726531_4 e
example : tests check_5a029a726531_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十四条（节选）　市、县（市、区）精神文明建设工作机构应当建立健全文明行为促进工作目标责任制和考核评价制度，
建立与健全事项
-/
def check_5a029a726531_34 : Rule := ⟨.both, "市、县（市、区）精神文明建设工作机构", "文明行为促进工作目标责任制和考核评价制度"⟩
theorem rule_5a029a726531_34 (e : Evidence) :
    review check_5a029a726531_34 e = .missing ↔ gap check_5a029a726531_34 e :=
  gap_iff check_5a029a726531_34 e
example : tests check_5a029a726531_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第六条（节选）　市、县（市、区）人民政府应当把生态文明建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c55f873407d4_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "生态文明建设"⟩
theorem rule_c55f873407d4_6 (e : Evidence) :
    review check_c55f873407d4_6 e = .missing ↔ gap check_c55f873407d4_6 e :=
  gap_iff check_c55f873407d4_6 e
example : tests check_c55f873407d4_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当建立生态环境监测系统，
建立或设立事项
-/
def check_c55f873407d4_51 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生态环境监测系统"⟩
theorem rule_c55f873407d4_51 (e : Evidence) :
    review check_c55f873407d4_51 e = .missing ↔ gap check_c55f873407d4_51 e :=
  gap_iff check_c55f873407d4_51 e
example : tests check_c55f873407d4_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
