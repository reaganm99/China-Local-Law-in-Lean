import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第四条（节选）　市、县（区）人民政府应当加强科学技术普及工作，
加强工作
-/
def check_4d6c492a59f3_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "科学技术普及工作"⟩
theorem rule_4d6c492a59f3_4 (e : Evidence) :
    review check_4d6c492a59f3_4 e = .missing ↔ gap check_4d6c492a59f3_4 e :=
  gap_iff check_4d6c492a59f3_4 e
example : tests check_4d6c492a59f3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第三条（节选）　市、县（区）人民政府应当加强大气污染协同防治工作，
加强工作
-/
def check_a1b2cdf143f9_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "大气污染协同防治工作"⟩
theorem rule_a1b2cdf143f9_3 (e : Evidence) :
    review check_a1b2cdf143f9_3 e = .missing ↔ gap check_a1b2cdf143f9_3 e :=
  gap_iff check_a1b2cdf143f9_3 e
example : tests check_a1b2cdf143f9_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第十一条（节选）　市、县（区）人民政府有关部门应当加强餐饮油烟污染协同防治。
加强工作
-/
def check_a1b2cdf143f9_11 : Rule := ⟨"市、县（区）人民政府有关部门", .strengthen, "餐饮油烟污染协同防治"⟩
theorem rule_a1b2cdf143f9_11 (e : Evidence) :
    review check_a1b2cdf143f9_11 e = .missing ↔ gap check_a1b2cdf143f9_11 e :=
  gap_iff check_a1b2cdf143f9_11 e
example : tests check_a1b2cdf143f9_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
