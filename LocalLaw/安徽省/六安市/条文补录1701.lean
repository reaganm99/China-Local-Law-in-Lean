import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_82f56865cb01_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_82f56865cb01_4 (e : Evidence) :
    review check_82f56865cb01_4 e = .missing ↔ gap check_82f56865cb01_4 e :=
  gap_iff check_82f56865cb01_4 e
example : tests check_82f56865cb01_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第八条（节选）　市、县住房和城乡建设部门应当组织编制海绵城市专项规划和年度建设计划，
组织活动
-/
def check_f5a665315370_8 : Rule := ⟨"市、县住房和城乡建设部门", .organize, "编制海绵城市专项规划和年度建设计划"⟩
theorem rule_f5a665315370_8 (e : Evidence) :
    review check_f5a665315370_8 e = .missing ↔ gap check_f5a665315370_8 e :=
  gap_iff check_f5a665315370_8 e
example : tests check_f5a665315370_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第三条（节选）　市、县（区）人民政府应当加强对电梯使用安全工作的领导，
加强工作
-/
def check_20a50979c7ae_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对电梯使用安全工作的领导"⟩
theorem rule_20a50979c7ae_3 (e : Evidence) :
    review check_20a50979c7ae_3 e = .missing ↔ gap check_20a50979c7ae_3 e :=
  gap_iff check_20a50979c7ae_3 e
example : tests check_20a50979c7ae_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
