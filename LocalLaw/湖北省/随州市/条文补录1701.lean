import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二十一条（节选）　市、县（市、区）人民政府水行政主管部门应当组织编制府澴河流域水旱灾害以及突发公共水危机事件的水量应急调度预案。
组织活动
-/
def check_df40b98d88bb_21 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .organize, "编制府澴河流域水旱灾害以及突发公共水危机事件的水量应急调度预案"⟩
theorem rule_df40b98d88bb_21 (e : Evidence) :
    review check_df40b98d88bb_21 e = .missing ↔ gap check_df40b98d88bb_21 e :=
  gap_iff check_df40b98d88bb_21 e
example : tests check_df40b98d88bb_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当组织开展岸线生态保护和修复，
组织开展活动
-/
def check_df40b98d88bb_35 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "岸线生态保护和修复"⟩
theorem rule_df40b98d88bb_35 (e : Evidence) :
    review check_df40b98d88bb_35 e = .missing ↔ gap check_df40b98d88bb_35 e :=
  gap_iff check_df40b98d88bb_35 e
example : tests check_df40b98d88bb_35 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当加强对府澴河流域湿地的保护和管理，
加强工作
-/
def check_df40b98d88bb_36 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对府澴河流域湿地的保护和管理"⟩
theorem rule_df40b98d88bb_36 (e : Evidence) :
    review check_df40b98d88bb_36 e = .missing ↔ gap check_df40b98d88bb_36 e :=
  gap_iff check_df40b98d88bb_36 e
example : tests check_df40b98d88bb_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十一条（节选）　公安机关交通管理部门应当加强道路执法，
加强工作
-/
def check_fb02ac69ccf7_21 : Rule := ⟨"公安机关交通管理部门", .strengthen, "道路执法"⟩
theorem rule_fb02ac69ccf7_21 (e : Evidence) :
    review check_fb02ac69ccf7_21 e = .missing ↔ gap check_fb02ac69ccf7_21 e :=
  gap_iff check_fb02ac69ccf7_21 e
example : tests check_fb02ac69ccf7_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
