import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第十八条（节选）　受赠单位应当建立健全受赠款物管理制度，
建立与健全事项
-/
def check_0d49b7259674_18 : Rule := ⟨.both, "受赠单位", "受赠款物管理制度"⟩
theorem rule_0d49b7259674_18 (e : Evidence) :
    review check_0d49b7259674_18 e = .missing ↔ gap check_0d49b7259674_18 e :=
  gap_iff check_0d49b7259674_18 e
example : tests check_0d49b7259674_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第三条（节选）　市、区人民政府应当将生态环境保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_993539fdd7ec_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "生态环境保护"⟩
theorem rule_993539fdd7ec_3 (e : Evidence) :
    review check_993539fdd7ec_3 e = .missing ↔ gap check_993539fdd7ec_3 e :=
  gap_iff check_993539fdd7ec_3 e
example : tests check_993539fdd7ec_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第三十三条（节选）　物业服务企业受市住房保障行政管理部门委托，应当建立社会保障性住房住户、住房档案，
建立或设立事项
-/
def check_8714938a5e45_33 : Rule := ⟨.establish, "物业服务企业受市住房保障行政管理部门委托，", "社会保障性住房住户、住房档案"⟩
theorem rule_8714938a5e45_33 (e : Evidence) :
    review check_8714938a5e45_33 e = .missing ↔ gap check_8714938a5e45_33 e :=
  gap_iff check_8714938a5e45_33 e
example : tests check_8714938a5e45_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第四条（节选）　市、区人民政府应当将节能工作纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_ea9fad361c4a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市、区人民政府", "节能工作"⟩
theorem rule_ea9fad361c4a_4 (e : Evidence) :
    review check_ea9fad361c4a_4 e = .missing ↔ gap check_ea9fad361c4a_4 e :=
  gap_iff check_ea9fad361c4a_4 e
example : tests check_ea9fad361c4a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第四条（节选）　市、区人民政府应当将厦门老字号保护发展纳入本区域国民经济和社会发展规划，
纳入或列入事项
-/
def check_43d34c56fa59_4 : Rule := ⟨.includeIn "本区域国民经济和社会发展规划", "市、区人民政府", "厦门老字号保护发展"⟩
theorem rule_43d34c56fa59_4 (e : Evidence) :
    review check_43d34c56fa59_4 e = .missing ↔ gap check_43d34c56fa59_4 e :=
  gap_iff check_43d34c56fa59_4 e
example : tests check_43d34c56fa59_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二十二条（节选）　获得厦门老字号称号的商事主体应当建立健全厦门老字号使用、管理、保护和传承制度，
建立与健全事项
-/
def check_43d34c56fa59_22 : Rule := ⟨.both, "获得厦门老字号称号的商事主体", "厦门老字号使用、管理、保护和传承制度"⟩
theorem rule_43d34c56fa59_22 (e : Evidence) :
    review check_43d34c56fa59_22 e = .missing ↔ gap check_43d34c56fa59_22 e :=
  gap_iff check_43d34c56fa59_22 e
example : tests check_43d34c56fa59_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
