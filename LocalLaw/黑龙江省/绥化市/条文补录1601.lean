import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第四条（节选）　应当将城市供水事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_d8e0969f6ada_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "", "城市供水事业"⟩
theorem rule_d8e0969f6ada_4 (e : Evidence) :
    review check_d8e0969f6ada_4 e = .missing ↔ gap check_d8e0969f6ada_4 e :=
  gap_iff check_d8e0969f6ada_4 e
example : tests check_d8e0969f6ada_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立城市供水安全和应急管理协调机制，
建立或设立事项
-/
def check_d8e0969f6ada_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "城市供水安全和应急管理协调机制"⟩
theorem rule_d8e0969f6ada_6 (e : Evidence) :
    review check_d8e0969f6ada_6 e = .missing ↔ gap check_d8e0969f6ada_6 e :=
  gap_iff check_d8e0969f6ada_6 e
example : tests check_d8e0969f6ada_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第四条（节选）　市、县（市）人民政府应当将水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3807ba8aef1f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "水环境保护工作"⟩
theorem rule_3807ba8aef1f_4 (e : Evidence) :
    review check_3807ba8aef1f_4 e = .missing ↔ gap check_3807ba8aef1f_4 e :=
  gap_iff check_3807ba8aef1f_4 e
example : tests check_3807ba8aef1f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第七条（节选）　县（市、区）、乡（镇）人民政府应当建立多主体、多渠道的小型农田水利设施建设投入机制，
建立或设立事项
-/
def check_eb61a839c594_7 : Rule := ⟨.establish, "县（市、区）、乡（镇）人民政府", "多主体、多渠道的小型农田水利设施建设投入机制"⟩
theorem rule_eb61a839c594_7 (e : Evidence) :
    review check_eb61a839c594_7 e = .missing ↔ gap check_eb61a839c594_7 e :=
  gap_iff check_eb61a839c594_7 e
example : tests check_eb61a839c594_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第十三条（节选）　县（市、区）农业农村主管部门应当建立健全小型农田水利设施管护机制，
建立与健全事项
-/
def check_eb61a839c594_13 : Rule := ⟨.both, "县（市、区）农业农村主管部门", "小型农田水利设施管护机制"⟩
theorem rule_eb61a839c594_13 (e : Evidence) :
    review check_eb61a839c594_13 e = .missing ↔ gap check_eb61a839c594_13 e :=
  gap_iff check_eb61a839c594_13 e
example : tests check_eb61a839c594_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第十八条（节选）　畜禽养殖专业户应当建立畜禽养殖污染防治台账，
建立或设立事项
-/
def check_7b4c070c6a9b_18 : Rule := ⟨.establish, "畜禽养殖专业户", "畜禽养殖污染防治台账"⟩
theorem rule_7b4c070c6a9b_18 (e : Evidence) :
    review check_7b4c070c6a9b_18 e = .missing ↔ gap check_7b4c070c6a9b_18 e :=
  gap_iff check_7b4c070c6a9b_18 e
example : tests check_7b4c070c6a9b_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
