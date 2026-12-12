import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第六条（节选）　市、县（区）人民政府应当加强科技型企业梯次培育工作，
加强工作
-/
def check_7ff552eea3f1_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "科技型企业梯次培育工作"⟩
theorem rule_7ff552eea3f1_6 (e : Evidence) :
    review check_7ff552eea3f1_6 e = .missing ↔ gap check_7ff552eea3f1_6 e :=
  gap_iff check_7ff552eea3f1_6 e
example : tests check_7ff552eea3f1_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
原文节选
第九条（节选）　市、县（区）人民政府应当加强科技人才工作，
加强工作
-/
def check_7ff552eea3f1_9 : Rule := ⟨"市、县（区）人民政府", .strengthen, "科技人才工作"⟩
theorem rule_7ff552eea3f1_9 (e : Evidence) :
    review check_7ff552eea3f1_9 e = .missing ↔ gap check_7ff552eea3f1_9 e :=
  gap_iff check_7ff552eea3f1_9 e
example : tests check_7ff552eea3f1_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第四条（节选）　市、县（区）人民政府应当加强对地下管线建设和管理工作的组织领导，
加强工作
-/
def check_d8dcdb765c55_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对地下管线建设和管理工作的组织领导"⟩
theorem rule_d8dcdb765c55_4 (e : Evidence) :
    review check_d8dcdb765c55_4 e = .missing ↔ gap check_d8dcdb765c55_4 e :=
  gap_iff check_d8dcdb765c55_4 e
example : tests check_d8dcdb765c55_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
