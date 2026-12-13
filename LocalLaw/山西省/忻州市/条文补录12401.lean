import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第二十三条（节选）　提请批准国民经济和社会发展规划纲要、计划的调整方案、市级预算的调整方案和市级决算的议案，交财政经济委员会审查，也可以同时交其他有关专门委员会审查，由财政经济委员会汇总后向常务委员会提出审查结果的报告。
明列经办方与办理记录
-/
def check_8c9aadab148a_23 : Rule :=
  ⟨"提请批准国民经济和社会发展规划纲要、计划的调整方案、市级预算的调整方案和市级决算的议案，交财政经济委员会审查，也可以同时交其他有关专门委员会审查，", "财政经济委员会", .listed, "汇总后向常务委员会提出审查结果的报告"⟩
theorem rule_8c9aadab148a_23 (e : Evidence) :
    recorded check_8c9aadab148a_23 e = true ↔ e.inScope check_8c9aadab148a_23.context = true ∧
      e.sameMatter = true ∧ required check_8c9aadab148a_23 e :=
  recorded_iff check_8c9aadab148a_23 e
example : tests check_8c9aadab148a_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
