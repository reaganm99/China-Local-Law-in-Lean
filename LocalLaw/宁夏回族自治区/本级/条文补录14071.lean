import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十四条（节选）　设区的市和县（市）人民政府应当建立地下管线综合管理信息系统，
建立或设立事项
-/
def check_fbf0b50c0bdb_34 : Rule := ⟨.establish, "设区的市和县（市）人民政府", "地下管线综合管理信息系统"⟩
theorem rule_fbf0b50c0bdb_34 (e : Evidence) :
    review check_fbf0b50c0bdb_34 e = .missing ↔ gap check_fbf0b50c0bdb_34 e :=
  gap_iff check_fbf0b50c0bdb_34 e
example : tests check_fbf0b50c0bdb_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第八条（节选）　学校应当建立健全学生心理健康教育管理制度，
建立与健全事项
-/
def check_8c3e7e9b926d_8 : Rule := ⟨.both, "学校", "学生心理健康教育管理制度"⟩
theorem rule_8c3e7e9b926d_8 (e : Evidence) :
    review check_8c3e7e9b926d_8 e = .missing ↔ gap check_8c3e7e9b926d_8 e :=
  gap_iff check_8c3e7e9b926d_8 e
example : tests check_8c3e7e9b926d_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十一条（节选）　学校、幼儿园应当建立健全食品安全管理制度，
建立与健全事项
-/
def check_8c3e7e9b926d_11 : Rule := ⟨.both, "学校、幼儿园", "食品安全管理制度"⟩
theorem rule_8c3e7e9b926d_11 (e : Evidence) :
    review check_8c3e7e9b926d_11 e = .missing ↔ gap check_8c3e7e9b926d_11 e :=
  gap_iff check_8c3e7e9b926d_11 e
example : tests check_8c3e7e9b926d_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十九条（节选）　县级以上人民政府应当建立健全部门联合执法机制，
建立与健全事项
-/
def check_2bc87f90eaa3_19 : Rule := ⟨.both, "县级以上人民政府", "部门联合执法机制"⟩
theorem rule_2bc87f90eaa3_19 (e : Evidence) :
    review check_2bc87f90eaa3_19 e = .missing ↔ gap check_2bc87f90eaa3_19 e :=
  gap_iff check_2bc87f90eaa3_19 e
example : tests check_2bc87f90eaa3_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十六条（节选）　燃气管理部门应当制定燃气安全年度监督检查计划，
制定文件
-/
def check_31dd8a21a374_46 : Rule := ⟨.formulate, "燃气管理部门", "燃气安全年度监督检查计划"⟩
theorem rule_31dd8a21a374_46 (e : Evidence) :
    review check_31dd8a21a374_46 e = .missing ↔ gap check_31dd8a21a374_46 e :=
  gap_iff check_31dd8a21a374_46 e
example : tests check_31dd8a21a374_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十条（节选）　县级以上人民政府应当把生态环境风险纳入常态化管理，
纳入或列入事项
-/
def check_9caedf8acae3_40 : Rule := ⟨.includeIn "常态化管理", "县级以上人民政府", "生态环境风险"⟩
theorem rule_9caedf8acae3_40 (e : Evidence) :
    review check_9caedf8acae3_40 e = .missing ↔ gap check_9caedf8acae3_40 e :=
  gap_iff check_9caedf8acae3_40 e
example : tests check_9caedf8acae3_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十二条（节选）　县级以上人民政府应当建立健全科技创新人才服务制度，
建立与健全事项
-/
def check_898d4aa30c8c_42 : Rule := ⟨.both, "县级以上人民政府", "科技创新人才服务制度"⟩
theorem rule_898d4aa30c8c_42 (e : Evidence) :
    review check_898d4aa30c8c_42 e = .missing ↔ gap check_898d4aa30c8c_42 e :=
  gap_iff check_898d4aa30c8c_42 e
example : tests check_898d4aa30c8c_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第四条（节选）　县级以上人民政府应当将精神卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_375cf2a653a3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "精神卫生工作"⟩
theorem rule_375cf2a653a3_4 (e : Evidence) :
    review check_375cf2a653a3_4 e = .missing ↔ gap check_375cf2a653a3_4 e :=
  gap_iff check_375cf2a653a3_4 e
example : tests check_375cf2a653a3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
