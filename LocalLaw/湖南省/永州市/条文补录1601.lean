import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第二十八条（节选）　市、县（市、区）精神文明建设指导委员会及其工作机构，市、县（市、区）人民政府及其有关部门应当完善文明行为促进的相关工作制度和机制，
健全或完善事项
-/
def check_3ac8cd2d41a5_28 : Rule := ⟨.improve, "市、县（市、区）精神文明建设指导委员会及其工作机构，市、县（市、区）人民政府及其有关部门", "文明行为促进的相关工作制度和机制"⟩
theorem rule_3ac8cd2d41a5_28 (e : Evidence) :
    review check_3ac8cd2d41a5_28 e = .missing ↔ gap check_3ac8cd2d41a5_28 e :=
  gap_iff check_3ac8cd2d41a5_28 e
example : tests check_3ac8cd2d41a5_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第二十三条（节选）　教育部门和学校应当将生活垃圾减量和分类知识纳入幼儿园、中小学校教育内容，
纳入或列入事项
-/
def check_e5618af11904_23 : Rule := ⟨.includeIn "幼儿园、中小学校教育内容", "教育部门和学校", "生活垃圾减量和分类知识"⟩
theorem rule_e5618af11904_23 (e : Evidence) :
    review check_e5618af11904_23 e = .missing ↔ gap check_e5618af11904_23 e :=
  gap_iff check_e5618af11904_23 e
example : tests check_e5618af11904_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第六条（节选）　永州市、宁远县人民政府应当将舜帝陵保护、管理和文化传承利用纳入本级国民经济和社会发展规划。
纳入或列入事项
-/
def check_cf17ff6df55b_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "永州市、宁远县人民政府", "舜帝陵保护、管理和文化传承利用"⟩
theorem rule_cf17ff6df55b_6 (e : Evidence) :
    review check_cf17ff6df55b_6 e = .missing ↔ gap check_cf17ff6df55b_6 e :=
  gap_iff check_cf17ff6df55b_6 e
example : tests check_cf17ff6df55b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
