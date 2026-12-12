import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第十条（节选）　市、县（市）区人民政府及有关部门应当制定行政职权权责清单，
制定文件
-/
def check_f0533ce8fba7_10 : Rule := ⟨.formulate, "市、县（市）区人民政府及有关部门", "行政职权权责清单"⟩
theorem rule_f0533ce8fba7_10 (e : Evidence) :
    review check_f0533ce8fba7_10 e = .missing ↔ gap check_f0533ce8fba7_10 e :=
  gap_iff check_f0533ce8fba7_10 e
example : tests check_f0533ce8fba7_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第十四条（节选）　市、县（市）区人民政府及有关部门应当建立保证金目录清单制度。
建立或设立事项
-/
def check_f0533ce8fba7_14 : Rule := ⟨.establish, "市、县（市）区人民政府及有关部门", "保证金目录清单制度"⟩
theorem rule_f0533ce8fba7_14 (e : Evidence) :
    review check_f0533ce8fba7_14 e = .missing ↔ gap check_f0533ce8fba7_14 e :=
  gap_iff check_f0533ce8fba7_14 e
example : tests check_f0533ce8fba7_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第二十条（节选）　市、县（市）区人民政府及有关部门应当建立和完善优化营商环境年度评价奖励制度，
建立与健全事项
-/
def check_f0533ce8fba7_20 : Rule := ⟨.both, "市、县（市）区人民政府及有关部门", "优化营商环境年度评价奖励制度"⟩
theorem rule_f0533ce8fba7_20 (e : Evidence) :
    review check_f0533ce8fba7_20 e = .missing ↔ gap check_f0533ce8fba7_20 e :=
  gap_iff check_f0533ce8fba7_20 e
example : tests check_f0533ce8fba7_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第十一条（节选）　应当建立层次完整的历史文化名城保护规划体系，
建立或设立事项
-/
def check_bfe44ea86808_11 : Rule := ⟨.establish, "", "层次完整的历史文化名城保护规划体系"⟩
theorem rule_bfe44ea86808_11 (e : Evidence) :
    review check_bfe44ea86808_11 e = .missing ↔ gap check_bfe44ea86808_11 e :=
  gap_iff check_bfe44ea86808_11 e
example : tests check_bfe44ea86808_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第十六条（节选）　市、县（市）、镇（乡）人民政府应当建立城乡规划实施情况评估制度，
建立或设立事项
-/
def check_bfe44ea86808_16 : Rule := ⟨.establish, "市、县（市）、镇（乡）人民政府", "城乡规划实施情况评估制度"⟩
theorem rule_bfe44ea86808_16 (e : Evidence) :
    review check_bfe44ea86808_16 e = .missing ↔ gap check_bfe44ea86808_16 e :=
  gap_iff check_bfe44ea86808_16 e
example : tests check_bfe44ea86808_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第五条（节选）　市、县（市）、区人民政府应当将城市市容和环境卫生管理工作纳入城市数字化管理系统，
纳入或列入事项
-/
def check_3e34c64940f9_5 : Rule := ⟨.includeIn "城市数字化管理系统", "市、县（市）、区人民政府", "城市市容和环境卫生管理工作"⟩
theorem rule_3e34c64940f9_5 (e : Evidence) :
    review check_3e34c64940f9_5 e = .missing ↔ gap check_3e34c64940f9_5 e :=
  gap_iff check_3e34c64940f9_5 e
example : tests check_3e34c64940f9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第四条（节选）　市、县（市）区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_94b247d91894_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "文明行为促进工作"⟩
theorem rule_94b247d91894_4 (e : Evidence) :
    review check_94b247d91894_4 e = .missing ↔ gap check_94b247d91894_4 e :=
  gap_iff check_94b247d91894_4 e
example : tests check_94b247d91894_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第二十二条（节选）　市、县（市）区人民政府应当建立健全道德模范等文明行为先进人物的困难帮扶制度。
建立与健全事项
-/
def check_94b247d91894_22 : Rule := ⟨.both, "市、县（市）区人民政府", "道德模范等文明行为先进人物的困难帮扶制度"⟩
theorem rule_94b247d91894_22 (e : Evidence) :
    review check_94b247d91894_22 e = .missing ↔ gap check_94b247d91894_22 e :=
  gap_iff check_94b247d91894_22 e
example : tests check_94b247d91894_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第九条（节选）　市、县（市、区）旅游主管部门应当健全旅游资源管理和动态更新机制，
健全或完善事项
-/
def check_a1555adecda5_9 : Rule := ⟨.improve, "市、县（市、区）旅游主管部门", "旅游资源管理和动态更新机制"⟩
theorem rule_a1555adecda5_9 (e : Evidence) :
    review check_a1555adecda5_9 e = .missing ↔ gap check_a1555adecda5_9 e :=
  gap_iff check_a1555adecda5_9 e
example : tests check_a1555adecda5_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第十三条（节选）　市、县（市、区）人民政府应当设立旅游产业发展专项资金，
建立或设立事项
-/
def check_a1555adecda5_13 : Rule := ⟨.establish, "市、县（市、区）人民政府", "旅游产业发展专项资金"⟩
theorem rule_a1555adecda5_13 (e : Evidence) :
    review check_a1555adecda5_13 e = .missing ↔ gap check_a1555adecda5_13 e :=
  gap_iff check_a1555adecda5_13 e
example : tests check_a1555adecda5_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第十五条（节选）　市、县（市、区）人民政府应当完善综合交通运输体系，
健全或完善事项
-/
def check_a1555adecda5_15 : Rule := ⟨.improve, "市、县（市、区）人民政府", "综合交通运输体系"⟩
theorem rule_a1555adecda5_15 (e : Evidence) :
    review check_a1555adecda5_15 e = .missing ↔ gap check_a1555adecda5_15 e :=
  gap_iff check_a1555adecda5_15 e
example : tests check_a1555adecda5_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全民营经济发展激励制度，
建立与健全事项
-/
def check_ff4d8589746a_8 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "民营经济发展激励制度"⟩
theorem rule_ff4d8589746a_8 (e : Evidence) :
    review check_ff4d8589746a_8 e = .missing ↔ gap check_ff4d8589746a_8 e :=
  gap_iff check_ff4d8589746a_8 e
example : tests check_ff4d8589746a_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第十五条（节选）　市、县（市、区）人民政府应当制定鼓励民营经济创业创新政策，
制定文件
-/
def check_ff4d8589746a_15 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "鼓励民营经济创业创新政策"⟩
theorem rule_ff4d8589746a_15 (e : Evidence) :
    review check_ff4d8589746a_15 e = .missing ↔ gap check_ff4d8589746a_15 e :=
  gap_iff check_ff4d8589746a_15 e
example : tests check_ff4d8589746a_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当将民营经济组织引进的高层次、高学历、高技能以及紧缺人才纳入政府人才政策体系，
纳入或列入事项
-/
def check_ff4d8589746a_18 : Rule := ⟨.includeIn "政府人才政策体系", "市、县（市、区）人民政府及其有关部门", "民营经济组织引进的高层次、高学历、高技能以及紧缺人才"⟩
theorem rule_ff4d8589746a_18 (e : Evidence) :
    review check_ff4d8589746a_18 e = .missing ↔ gap check_ff4d8589746a_18 e :=
  gap_iff check_ff4d8589746a_18 e
example : tests check_ff4d8589746a_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十三条（节选）　市、县（市、区）人民政府有关部门应当建立健全政府性融资担保体系，
建立与健全事项
-/
def check_ff4d8589746a_23 : Rule := ⟨.both, "市、县（市、区）人民政府有关部门", "政府性融资担保体系"⟩
theorem rule_ff4d8589746a_23 (e : Evidence) :
    review check_ff4d8589746a_23 e = .missing ↔ gap check_ff4d8589746a_23 e :=
  gap_iff check_ff4d8589746a_23 e
example : tests check_ff4d8589746a_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当完善拖欠账款常态化预防和清理机制，
健全或完善事项
-/
def check_ff4d8589746a_33 : Rule := ⟨.improve, "市、县（市、区）人民政府", "拖欠账款常态化预防和清理机制"⟩
theorem rule_ff4d8589746a_33 (e : Evidence) :
    review check_ff4d8589746a_33 e = .missing ↔ gap check_ff4d8589746a_33 e :=
  gap_iff check_ff4d8589746a_33 e
example : tests check_ff4d8589746a_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第十六条（节选）　市、水源所在地的县级人民政府应当建立健全饮用水水源生态保护补偿机制，
建立与健全事项
-/
def check_474d8c5b5e06_16 : Rule := ⟨.both, "市、水源所在地的县级人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_474d8c5b5e06_16 (e : Evidence) :
    review check_474d8c5b5e06_16 e = .missing ↔ gap check_474d8c5b5e06_16 e :=
  gap_iff check_474d8c5b5e06_16 e
example : tests check_474d8c5b5e06_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第十七条（节选）　生态环境、水利等部门和水源所在地的县级人民政府应当建立饮用水污染防治监督管理协调机制。
建立或设立事项
-/
def check_474d8c5b5e06_17 : Rule := ⟨.establish, "生态环境、水利等部门和水源所在地的县级人民政府", "饮用水污染防治监督管理协调机制"⟩
theorem rule_474d8c5b5e06_17 (e : Evidence) :
    review check_474d8c5b5e06_17 e = .missing ↔ gap check_474d8c5b5e06_17 e :=
  gap_iff check_474d8c5b5e06_17 e
example : tests check_474d8c5b5e06_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第二十二条（节选）　水源所在地相关重点水污染物排放单位、汤河水库管理单位应当编制本单位水源污染事故应急方案，
编制文件
-/
def check_474d8c5b5e06_22 : Rule := ⟨.compile, "水源所在地相关重点水污染物排放单位、汤河水库管理单位", "本单位水源污染事故应急方案"⟩
theorem rule_474d8c5b5e06_22 (e : Evidence) :
    review check_474d8c5b5e06_22 e = .missing ↔ gap check_474d8c5b5e06_22 e :=
  gap_iff check_474d8c5b5e06_22 e
example : tests check_474d8c5b5e06_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第三十四条（节选）　市、县（市）区人民政府应当建立和完善生活垃圾分类评估、监督检查制度，
建立与健全事项
-/
def check_83e6d764a761_34 : Rule := ⟨.both, "市、县（市）区人民政府", "生活垃圾分类评估、监督检查制度"⟩
theorem rule_83e6d764a761_34 (e : Evidence) :
    review check_83e6d764a761_34 e = .missing ↔ gap check_83e6d764a761_34 e :=
  gap_iff check_83e6d764a761_34 e
example : tests check_83e6d764a761_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
