import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第八条（节选）　市、县（区）人民政府水行政主管部门应当加强对河道采砂规划和年度采砂实施方案落实的监督管理。
加强工作
-/
def check_6d735a5fd9fc_8 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .strengthen, "对河道采砂规划和年度采砂实施方案落实的监督管理"⟩
theorem rule_6d735a5fd9fc_8 (e : Evidence) :
    review check_6d735a5fd9fc_8 e = .missing ↔ gap check_6d735a5fd9fc_8 e :=
  gap_iff check_6d735a5fd9fc_8 e
example : tests check_6d735a5fd9fc_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第四条（节选）　市、县（区）人民政府应当加强爱国卫生工作，
加强工作
-/
def check_4811a425e0f0_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "爱国卫生工作"⟩
theorem rule_4811a425e0f0_4 (e : Evidence) :
    review check_4811a425e0f0_4 e = .missing ↔ gap check_4811a425e0f0_4 e :=
  gap_iff check_4811a425e0f0_4 e
example : tests check_4811a425e0f0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第十条（节选）　县人民政府应当组织编制保护名录，
组织活动
-/
def check_eee20221e20c_10 : Rule := ⟨"县人民政府", .organize, "编制保护名录"⟩
theorem rule_eee20221e20c_10 (e : Evidence) :
    review check_eee20221e20c_10 e = .missing ↔ gap check_eee20221e20c_10 e :=
  gap_iff check_eee20221e20c_10 e
example : tests check_eee20221e20c_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
