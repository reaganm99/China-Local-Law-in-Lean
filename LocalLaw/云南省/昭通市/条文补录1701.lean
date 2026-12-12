import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强乡村清洁工作的领导，
加强工作
-/
def check_27e85ef42534_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "乡村清洁工作的领导"⟩
theorem rule_27e85ef42534_4 (e : Evidence) :
    review check_27e85ef42534_4 e = .missing ↔ gap check_27e85ef42534_4 e :=
  gap_iff check_27e85ef42534_4 e
example : tests check_27e85ef42534_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当加强智慧养老建设，
加强工作
-/
def check_0acd04453aeb_43 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "智慧养老建设"⟩
theorem rule_0acd04453aeb_43 (e : Evidence) :
    review check_0acd04453aeb_43 e = .missing ↔ gap check_0acd04453aeb_43 e :=
  gap_iff check_0acd04453aeb_43 e
example : tests check_0acd04453aeb_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当加强养老服务信用评价体系建设，
加强工作
-/
def check_0acd04453aeb_51 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "养老服务信用评价体系建设"⟩
theorem rule_0acd04453aeb_51 (e : Evidence) :
    review check_0acd04453aeb_51 e = .missing ↔ gap check_0acd04453aeb_51 e :=
  gap_iff check_0acd04453aeb_51 e
example : tests check_0acd04453aeb_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第九条（节选）　县（市、区）人民政府应当组织编制城市河道管理和保护专项规划，
组织活动
-/
def check_92702e30a3cb_9 : Rule := ⟨"县（市、区）人民政府", .organize, "编制城市河道管理和保护专项规划"⟩
theorem rule_92702e30a3cb_9 (e : Evidence) :
    review check_92702e30a3cb_9 e = .missing ↔ gap check_92702e30a3cb_9 e :=
  gap_iff check_92702e30a3cb_9 e
example : tests check_92702e30a3cb_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
