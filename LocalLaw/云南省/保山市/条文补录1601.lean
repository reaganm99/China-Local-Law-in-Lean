import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第四条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当建立政府投入、村集体支持、受益主体付费、社会资金参与的乡村清洁经费多元投入机制。
建立或设立事项
-/
def check_84cd01a5f514_4 : Rule := ⟨.establish, "市、县（市、区）、乡（镇）人民政府、街道办事处", "政府投入、村集体支持、受益主体付费、社会资金参与的乡村清洁经费多元投入机制"⟩
theorem rule_84cd01a5f514_4 (e : Evidence) :
    review check_84cd01a5f514_4 e = .missing ↔ gap check_84cd01a5f514_4 e :=
  gap_iff check_84cd01a5f514_4 e
example : tests check_84cd01a5f514_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立健全向社会购买养老服务的制度，
建立与健全事项
-/
def check_a71f237d9f2d_33 : Rule := ⟨.both, "市、县（市、区）人民政府", "向社会购买养老服务的制度"⟩
theorem rule_a71f237d9f2d_33 (e : Evidence) :
    review check_a71f237d9f2d_33 e = .missing ↔ gap check_a71f237d9f2d_33 e :=
  gap_iff check_a71f237d9f2d_33 e
example : tests check_a71f237d9f2d_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第十五条（节选）　确因保护需要，无法按照消防技术标准和规范设置的，腾冲市人民政府应急主管部门应当制定相应的防火安全保障方案。
制定文件
-/
def check_28c0b26859f3_15 : Rule := ⟨.formulate, "确因保护需要，无法按照消防技术标准和规范设置的，腾冲市人民政府应急主管部门", "相应的防火安全保障方案"⟩
theorem rule_28c0b26859f3_15 (e : Evidence) :
    review check_28c0b26859f3_15 e = .missing ↔ gap check_28c0b26859f3_15 e :=
  gap_iff check_28c0b26859f3_15 e
example : tests check_28c0b26859f3_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_124ce75c09d8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_124ce75c09d8_4 (e : Evidence) :
    review check_124ce75c09d8_4 e = .missing ↔ gap check_124ce75c09d8_4 e :=
  gap_iff check_124ce75c09d8_4 e
example : tests check_124ce75c09d8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第二十七条（节选）　窗口服务行业应当将文明行为规范纳入职业规范要求和岗位培训内容，
纳入或列入事项
-/
def check_124ce75c09d8_27 : Rule := ⟨.includeIn "职业规范要求和岗位培训内容", "窗口服务行业", "文明行为规范"⟩
theorem rule_124ce75c09d8_27 (e : Evidence) :
    review check_124ce75c09d8_27 e = .missing ↔ gap check_124ce75c09d8_27 e :=
  gap_iff check_124ce75c09d8_27 e
example : tests check_124ce75c09d8_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
