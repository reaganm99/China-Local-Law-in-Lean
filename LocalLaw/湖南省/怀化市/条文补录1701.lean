import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第六条（节选）　城市管理主管部门、新闻、教育、文化、卫生等部门和街道办事处、乡镇人民政府应当加强市容环境卫生法律、法规以及科学知识的宣传教育，
加强工作
-/
def check_4aadcdb051c4_6 : Rule := ⟨"城市管理主管部门、新闻、教育、文化、卫生等部门和街道办事处、乡镇人民政府", .strengthen, "市容环境卫生法律、法规以及科学知识的宣传教育"⟩
theorem rule_4aadcdb051c4_6 (e : Evidence) :
    review check_4aadcdb051c4_6 e = .missing ↔ gap check_4aadcdb051c4_6 e :=
  gap_iff check_4aadcdb051c4_6 e
example : tests check_4aadcdb051c4_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第七条（节选）　城市管理主管部门应当加强智慧城管建设，
加强工作
-/
def check_4aadcdb051c4_7 : Rule := ⟨"城市管理主管部门", .strengthen, "智慧城管建设"⟩
theorem rule_4aadcdb051c4_7 (e : Evidence) :
    review check_4aadcdb051c4_7 e = .missing ↔ gap check_4aadcdb051c4_7 e :=
  gap_iff check_4aadcdb051c4_7 e
example : tests check_4aadcdb051c4_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当组织整合扬尘污染防治工作监管信息，
组织活动
-/
def check_0abd37a36a3b_23 : Rule := ⟨"市、县（市、区）人民政府", .organize, "整合扬尘污染防治工作监管信息"⟩
theorem rule_0abd37a36a3b_23 (e : Evidence) :
    review check_0abd37a36a3b_23 e = .missing ↔ gap check_0abd37a36a3b_23 e :=
  gap_iff check_0abd37a36a3b_23 e
example : tests check_0abd37a36a3b_23 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文节选
第四条（节选）　市、县（市、区）人民政府农业农村主管部门应当组织开展柑橘种质资源系统性调查和评价，
组织开展活动
-/
def check_a863abc8dabb_4 : Rule := ⟨"市、县（市、区）人民政府农业农村主管部门", .organizeConduct, "柑橘种质资源系统性调查和评价"⟩
theorem rule_a863abc8dabb_4 (e : Evidence) :
    review check_a863abc8dabb_4 e = .missing ↔ gap check_a863abc8dabb_4 e :=
  gap_iff check_a863abc8dabb_4 e
example : tests check_a863abc8dabb_4 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加强对民族民间药材流通全过程的质量管理和监督检查，
加强工作
-/
def check_64dc73caf45f_13 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对民族民间药材流通全过程的质量管理和监督检查"⟩
theorem rule_64dc73caf45f_13 (e : Evidence) :
    review check_64dc73caf45f_13 e = .missing ↔ gap check_64dc73caf45f_13 e :=
  gap_iff check_64dc73caf45f_13 e
example : tests check_64dc73caf45f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强革命文物保护利用专业队伍建设，
加强工作
-/
def check_632cbe3493c1_9 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "革命文物保护利用专业队伍建设"⟩
theorem rule_632cbe3493c1_9 (e : Evidence) :
    review check_632cbe3493c1_9 e = .missing ↔ gap check_632cbe3493c1_9 e :=
  gap_iff check_632cbe3493c1_9 e
example : tests check_632cbe3493c1_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
