import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第四条（节选）　市、县（区）人民政府应当将城镇供热纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f61ebcd47d51_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城镇供热"⟩
theorem rule_f61ebcd47d51_4 (e : Evidence) :
    review check_f61ebcd47d51_4 e = .missing ↔ gap check_f61ebcd47d51_4 e :=
  gap_iff check_f61ebcd47d51_4 e
example : tests check_f61ebcd47d51_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立健全供热安全应急保障制度，
建立与健全事项
-/
def check_f61ebcd47d51_24 : Rule := ⟨.both, "市、县（区）人民政府", "供热安全应急保障制度"⟩
theorem rule_f61ebcd47d51_24 (e : Evidence) :
    review check_f61ebcd47d51_24 e = .missing ↔ gap check_f61ebcd47d51_24 e :=
  gap_iff check_f61ebcd47d51_24 e
example : tests check_f61ebcd47d51_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第十一条（节选）　岷县当归生产经营者应当建立健全质量管理制度，
建立与健全事项
-/
def check_4ea9200a929a_11 : Rule := ⟨.both, "岷县当归生产经营者", "质量管理制度"⟩
theorem rule_4ea9200a929a_11 (e : Evidence) :
    review check_4ea9200a929a_11 e = .missing ↔ gap check_4ea9200a929a_11 e :=
  gap_iff check_4ea9200a929a_11 e
example : tests check_4ea9200a929a_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第四条（节选）　学校应当把气象灾害防御知识纳入安全教育内容，
纳入或列入事项
-/
def check_4ab5d237a6d7_4 : Rule := ⟨.includeIn "安全教育内容", "学校", "气象灾害防御知识"⟩
theorem rule_4ab5d237a6d7_4 (e : Evidence) :
    review check_4ab5d237a6d7_4 e = .missing ↔ gap check_4ab5d237a6d7_4 e :=
  gap_iff check_4ab5d237a6d7_4 e
example : tests check_4ab5d237a6d7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第二十七条（节选）　市、县（区）红色资源行政主管部门应当建立可移动红色资源共享机制，
建立或设立事项
-/
def check_36b7e20ad8e0_27 : Rule := ⟨.establish, "市、县（区）红色资源行政主管部门", "可移动红色资源共享机制"⟩
theorem rule_36b7e20ad8e0_27 (e : Evidence) :
    review check_36b7e20ad8e0_27 e = .missing ↔ gap check_36b7e20ad8e0_27 e :=
  gap_iff check_36b7e20ad8e0_27 e
example : tests check_36b7e20ad8e0_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第二十三条（节选）　市人民政府、临洮县人民政府的文物主管部门应当建立健全马家窑遗址、辛店遗址和寺洼遗址文物资源共享机制。
建立与健全事项
-/
def check_d193f1f3c781_23 : Rule := ⟨.both, "市人民政府、临洮县人民政府的文物主管部门", "马家窑遗址、辛店遗址和寺洼遗址文物资源共享机制"⟩
theorem rule_d193f1f3c781_23 (e : Evidence) :
    review check_d193f1f3c781_23 e = .missing ↔ gap check_d193f1f3c781_23 e :=
  gap_iff check_d193f1f3c781_23 e
example : tests check_d193f1f3c781_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
