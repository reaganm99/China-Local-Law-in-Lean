import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第八条（节选）　县（市）、区人民政府应当将乡村民宿发展纳入当地文化和旅游发展规划，
纳入或列入事项
-/
def check_f379102c28b8_8 : Rule := ⟨.includeIn "当地文化和旅游发展规划", "县（市）、区人民政府", "乡村民宿发展"⟩
theorem rule_f379102c28b8_8 (e : Evidence) :
    review check_f379102c28b8_8 e = .missing ↔ gap check_f379102c28b8_8 e :=
  gap_iff check_f379102c28b8_8 e
example : tests check_f379102c28b8_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十八条（节选）　市、县（市）、区文化和旅游部门应当将乡村民宿纳入年度旅游宣传推广计划，
纳入或列入事项
-/
def check_f379102c28b8_18 : Rule := ⟨.includeIn "年度旅游宣传推广计划", "市、县（市）、区文化和旅游部门", "乡村民宿"⟩
theorem rule_f379102c28b8_18 (e : Evidence) :
    review check_f379102c28b8_18 e = .missing ↔ gap check_f379102c28b8_18 e :=
  gap_iff check_f379102c28b8_18 e
example : tests check_f379102c28b8_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立完善惠企政策直达平台，
建立与健全事项
-/
def check_7cdc6358b6c6_31 : Rule := ⟨.both, "市、县（市、区）人民政府", "惠企政策直达平台"⟩
theorem rule_7cdc6358b6c6_31 (e : Evidence) :
    review check_7cdc6358b6c6_31 e = .missing ↔ gap check_7cdc6358b6c6_31 e :=
  gap_iff check_7cdc6358b6c6_31 e
example : tests check_7cdc6358b6c6_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_85609d084b91_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_85609d084b91_4 (e : Evidence) :
    review check_85609d084b91_4 e = .missing ↔ gap check_85609d084b91_4 e :=
  gap_iff check_85609d084b91_4 e
example : tests check_85609d084b91_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第三十五条（节选）　市、县（市、区）人民政府及有关部门应当健全先进模范人物困难帮扶和礼遇机制，
健全或完善事项
-/
def check_85609d084b91_35 : Rule := ⟨.improve, "市、县（市、区）人民政府及有关部门", "先进模范人物困难帮扶和礼遇机制"⟩
theorem rule_85609d084b91_35 (e : Evidence) :
    review check_85609d084b91_35 e = .missing ↔ gap check_85609d084b91_35 e :=
  gap_iff check_85609d084b91_35 e
example : tests check_85609d084b91_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
