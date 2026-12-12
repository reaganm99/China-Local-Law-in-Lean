import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第五条（节选）　市、区（县）人民政府应当将地下水资源保护管理工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_ae5f29ab3957_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区（县）人民政府", "地下水资源保护管理工作"⟩
theorem rule_ae5f29ab3957_5 (e : Evidence) :
    review check_ae5f29ab3957_5 e = .missing ↔ gap check_ae5f29ab3957_5 e :=
  gap_iff check_ae5f29ab3957_5 e
example : tests check_ae5f29ab3957_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第四条（节选）　市、高昌区人民政府应当建立艾丁湖湿地保护协调机制，
建立或设立事项
-/
def check_32a54ee923d0_4 : Rule := ⟨.establish, "市、高昌区人民政府", "艾丁湖湿地保护协调机制"⟩
theorem rule_32a54ee923d0_4 (e : Evidence) :
    review check_32a54ee923d0_4 e = .missing ↔ gap check_32a54ee923d0_4 e :=
  gap_iff check_32a54ee923d0_4 e
example : tests check_32a54ee923d0_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
