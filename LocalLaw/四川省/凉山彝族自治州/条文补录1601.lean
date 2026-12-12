import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第二十三条（节选）　自治州、县(市)人民政府司法行政部门应当将涉及民族团结进步方面的法律法规列入普法规划，
纳入或列入事项
-/
def check_663943060dda_23 : Rule := ⟨.includeIn "普法规划", "自治州、县(市)人民政府司法行政部门", "涉及民族团结进步方面的法律法规"⟩
theorem rule_663943060dda_23 (e : Evidence) :
    review check_663943060dda_23 e = .missing ↔ gap check_663943060dda_23 e :=
  gap_iff check_663943060dda_23 e
example : tests check_663943060dda_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第二十五条（节选）　自治州、县（市）人民政府人力资源和社会保障行政部门应当建立健全相关制度，
建立与健全事项
-/
def check_663943060dda_25 : Rule := ⟨.both, "自治州、县（市）人民政府人力资源和社会保障行政部门", "相关制度"⟩
theorem rule_663943060dda_25 (e : Evidence) :
    review check_663943060dda_25 e = .missing ↔ gap check_663943060dda_25 e :=
  gap_iff check_663943060dda_25 e
example : tests check_663943060dda_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第十二条（节选）　自治州、县（市）相关部门应当将艾滋病防治知识纳入各级农民夜校、职业技能培训机构的培训课程。
纳入或列入事项
-/
def check_24060305691a_12 : Rule := ⟨.includeIn "各级农民夜校、职业技能培训机构的培训课程", "自治州、县（市）相关部门", "艾滋病防治知识"⟩
theorem rule_24060305691a_12 (e : Evidence) :
    review check_24060305691a_12 e = .missing ↔ gap check_24060305691a_12 e :=
  gap_iff check_24060305691a_12 e
example : tests check_24060305691a_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
