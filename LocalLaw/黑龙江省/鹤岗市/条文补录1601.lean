import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第五条（节选）　市、县（区）人民政府应当将公园广场的保护和管理列入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2908e4d3bf54_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "公园广场的保护和管理"⟩
theorem rule_2908e4d3bf54_5 (e : Evidence) :
    review check_2908e4d3bf54_5 e = .missing ↔ gap check_2908e4d3bf54_5 e :=
  gap_iff check_2908e4d3bf54_5 e
example : tests check_2908e4d3bf54_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第七条（节选）　市、县人民政府应当设立城乡规划委员会。
建立或设立事项
-/
def check_f83da281729f_7 : Rule := ⟨.establish, "市、县人民政府", "城乡规划委员会"⟩
theorem rule_f83da281729f_7 (e : Evidence) :
    review check_f83da281729f_7 e = .missing ↔ gap check_f83da281729f_7 e :=
  gap_iff check_f83da281729f_7 e
example : tests check_f83da281729f_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第五条（节选）　市、县（区）人民政府应当将建筑垃圾管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2c926536c027_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "建筑垃圾管理"⟩
theorem rule_2c926536c027_5 (e : Evidence) :
    review check_2c926536c027_5 e = .missing ↔ gap check_2c926536c027_5 e :=
  gap_iff check_2c926536c027_5 e
example : tests check_2c926536c027_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第十七条（节选）　建筑垃圾处置设施和场所运营单位应当建立建筑垃圾管理台账制度，
建立或设立事项
-/
def check_2c926536c027_17 : Rule := ⟨.establish, "建筑垃圾处置设施和场所运营单位", "建筑垃圾管理台账制度"⟩
theorem rule_2c926536c027_17 (e : Evidence) :
    review check_2c926536c027_17 e = .missing ↔ gap check_2c926536c027_17 e :=
  gap_iff check_2c926536c027_17 e
example : tests check_2c926536c027_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第五条（节选）　市、县（区）人民政府有关部门应当建立投诉举报制度，
建立或设立事项
-/
def check_98797d239613_5 : Rule := ⟨.establish, "市、县（区）人民政府有关部门", "投诉举报制度"⟩
theorem rule_98797d239613_5 (e : Evidence) :
    review check_98797d239613_5 e = .missing ↔ gap check_98797d239613_5 e :=
  gap_iff check_98797d239613_5 e
example : tests check_98797d239613_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
