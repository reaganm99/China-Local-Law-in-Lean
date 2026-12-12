import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第二十二条（节选）　犬只收容救助场所应当建立统一的收容救助犬只信息查询平台，
建立或设立事项
-/
def check_2c9f7054c36e_22 : Rule := ⟨.establish, "犬只收容救助场所", "统一的收容救助犬只信息查询平台"⟩
theorem rule_2c9f7054c36e_22 (e : Evidence) :
    review check_2c9f7054c36e_22 e = .missing ↔ gap check_2c9f7054c36e_22 e :=
  gap_iff check_2c9f7054c36e_22 e
example : tests check_2c9f7054c36e_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第五条（节选）　市、县（区）人民政府应当将农村居民饮水安全工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fa45f9e20bd7_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "农村居民饮水安全工作"⟩
theorem rule_fa45f9e20bd7_5 (e : Evidence) :
    review check_fa45f9e20bd7_5 e = .missing ↔ gap check_fa45f9e20bd7_5 e :=
  gap_iff check_fa45f9e20bd7_5 e
example : tests check_fa45f9e20bd7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第二十四条（节选）　市、县（区）城市排水主管部门应当建立城市排水管理风险评估制度和灾害后评估制度。
建立或设立事项
-/
def check_25738959af5e_24 : Rule := ⟨.establish, "市、县（区）城市排水主管部门", "城市排水管理风险评估制度和灾害后评估制度"⟩
theorem rule_25738959af5e_24 (e : Evidence) :
    review check_25738959af5e_24 e = .missing ↔ gap check_25738959af5e_24 e :=
  gap_iff check_25738959af5e_24 e
example : tests check_25738959af5e_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第四十八条（节选）　市、县（区）人民政府应当将重污染天气应对纳入突发事件应急管理体系，
纳入或列入事项
-/
def check_b5e6b62656eb_48 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、县（区）人民政府", "重污染天气应对"⟩
theorem rule_b5e6b62656eb_48 (e : Evidence) :
    review check_b5e6b62656eb_48 e = .missing ↔ gap check_b5e6b62656eb_48 e :=
  gap_iff check_b5e6b62656eb_48 e
example : tests check_b5e6b62656eb_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第二十四条（节选）　市、县（区）人民政府、同级精神文明建设办公室应当建立健全文明行为促进与治理工作机制，
建立与健全事项
-/
def check_230b6b215b5e_24 : Rule := ⟨.both, "市、县（区）人民政府、同级精神文明建设办公室", "文明行为促进与治理工作机制"⟩
theorem rule_230b6b215b5e_24 (e : Evidence) :
    review check_230b6b215b5e_24 e = .missing ↔ gap check_230b6b215b5e_24 e :=
  gap_iff check_230b6b215b5e_24 e
example : tests check_230b6b215b5e_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第四条（节选）　市、县（区）人民政府是海绵城市建设管理的责任主体，应当将海绵城市建设管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1b6df95c55ff_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府是海绵城市建设管理的责任主体，", "海绵城市建设管理工作"⟩
theorem rule_1b6df95c55ff_4 (e : Evidence) :
    review check_1b6df95c55ff_4 e = .missing ↔ gap check_1b6df95c55ff_4 e :=
  gap_iff check_1b6df95c55ff_4 e
example : tests check_1b6df95c55ff_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二十五条（节选）　市、县（区）住房和城乡建设部门应当建立海绵城市建设管理工作通报制度和信息共享制度，
建立或设立事项
-/
def check_1b6df95c55ff_25 : Rule := ⟨.establish, "市、县（区）住房和城乡建设部门", "海绵城市建设管理工作通报制度和信息共享制度"⟩
theorem rule_1b6df95c55ff_25 (e : Evidence) :
    review check_1b6df95c55ff_25 e = .missing ↔ gap check_1b6df95c55ff_25 e :=
  gap_iff check_1b6df95c55ff_25 e
example : tests check_1b6df95c55ff_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二十七条（节选）　市、县（区）住房和城乡建设、城市管理、水利等部门应当将海绵城市建设内容纳入建设工程质量监督范围，
纳入或列入事项
-/
def check_1b6df95c55ff_27 : Rule := ⟨.includeIn "建设工程质量监督范围", "市、县（区）住房和城乡建设、城市管理、水利等部门", "海绵城市建设内容"⟩
theorem rule_1b6df95c55ff_27 (e : Evidence) :
    review check_1b6df95c55ff_27 e = .missing ↔ gap check_1b6df95c55ff_27 e :=
  gap_iff check_1b6df95c55ff_27 e
example : tests check_1b6df95c55ff_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第九条（节选）　市、县（区）文化主管部门应当编制陕南民歌保护传承发展规划，
编制文件
-/
def check_b5ce8fb7e257_9 : Rule := ⟨.compile, "市、县（区）文化主管部门", "陕南民歌保护传承发展规划"⟩
theorem rule_b5ce8fb7e257_9 (e : Evidence) :
    review check_b5ce8fb7e257_9 e = .missing ↔ gap check_b5ce8fb7e257_9 e :=
  gap_iff check_b5ce8fb7e257_9 e
example : tests check_b5ce8fb7e257_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第五条（节选）　市、县（区）人民政府应当将非物质文化遗产保护、保存工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_3a9cfdb4771e_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "非物质文化遗产保护、保存工作"⟩
theorem rule_3a9cfdb4771e_5 (e : Evidence) :
    review check_3a9cfdb4771e_5 e = .missing ↔ gap check_3a9cfdb4771e_5 e :=
  gap_iff check_3a9cfdb4771e_5 e
example : tests check_3a9cfdb4771e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
