import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第五条（节选）　市、区人民政府负责本辖区内山体保护工作，应当将山体保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a770aac2e55d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府负责本辖区内山体保护工作，", "山体保护工作"⟩
theorem rule_a770aac2e55d_5 (e : Evidence) :
    review check_a770aac2e55d_5 e = .missing ↔ gap check_a770aac2e55d_5 e :=
  gap_iff check_a770aac2e55d_5 e
example : tests check_a770aac2e55d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第十九条（节选）　自然资源和规划、城市管理行政执法等主管部门应当建立山体保护执法通报制度，
建立或设立事项
-/
def check_a770aac2e55d_19 : Rule := ⟨.establish, "自然资源和规划、城市管理行政执法等主管部门", "山体保护执法通报制度"⟩
theorem rule_a770aac2e55d_19 (e : Evidence) :
    review check_a770aac2e55d_19 e = .missing ↔ gap check_a770aac2e55d_19 e :=
  gap_iff check_a770aac2e55d_19 e
example : tests check_a770aac2e55d_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第七条（节选）　市、区人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_c5a06f06bd49_7 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "市容和环境卫生事业"⟩
theorem rule_c5a06f06bd49_7 (e : Evidence) :
    review check_c5a06f06bd49_7 e = .missing ↔ gap check_c5a06f06bd49_7 e :=
  gap_iff check_c5a06f06bd49_7 e
example : tests check_c5a06f06bd49_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当建立健全线上线下企业诉求快速响应机制，
建立与健全事项
-/
def check_e2b28ad575cd_24 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门", "线上线下企业诉求快速响应机制"⟩
theorem rule_e2b28ad575cd_24 (e : Evidence) :
    review check_e2b28ad575cd_24 e = .missing ↔ gap check_e2b28ad575cd_24 e :=
  gap_iff check_e2b28ad575cd_24 e
example : tests check_e2b28ad575cd_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第十五条（节选）　市、县人民政府应当建立健全安岳石刻保护责任评估机制，
建立与健全事项
-/
def check_6ddd552e21a3_15 : Rule := ⟨.both, "市、县人民政府", "安岳石刻保护责任评估机制"⟩
theorem rule_6ddd552e21a3_15 (e : Evidence) :
    review check_6ddd552e21a3_15 e = .missing ↔ gap check_6ddd552e21a3_15 e :=
  gap_iff check_6ddd552e21a3_15 e
example : tests check_6ddd552e21a3_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第八条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8467c397cbfe_8 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_8467c397cbfe_8 (e : Evidence) :
    review check_8467c397cbfe_8 e = .missing ↔ gap check_8467c397cbfe_8 e :=
  gap_iff check_8467c397cbfe_8 e
example : tests check_8467c397cbfe_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第二十三条（节选）　国家机关、企事业单位、社会团体、其他组织应当将文明行为规范纳入本单位（行业）职业规范、岗位培训和考核内容。
纳入或列入事项
-/
def check_8467c397cbfe_23 : Rule := ⟨.includeIn "本单位（行业）职业规范、岗位培训和考核内容", "国家机关、企事业单位、社会团体、其他组织", "文明行为规范"⟩
theorem rule_8467c397cbfe_23 (e : Evidence) :
    review check_8467c397cbfe_23 e = .missing ↔ gap check_8467c397cbfe_23 e :=
  gap_iff check_8467c397cbfe_23 e
example : tests check_8467c397cbfe_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第四条（节选）　市、县（区）人民政府应当将物业管理纳入现代服务业发展规划和社区治理体系，
纳入或列入事项
-/
def check_8a1feecfd901_4 : Rule := ⟨.includeIn "现代服务业发展规划和社区治理体系", "市、县（区）人民政府", "物业管理"⟩
theorem rule_8a1feecfd901_4 (e : Evidence) :
    review check_8a1feecfd901_4 e = .missing ↔ gap check_8a1feecfd901_4 e :=
  gap_iff check_8a1feecfd901_4 e
example : tests check_8a1feecfd901_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
