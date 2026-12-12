import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当加强活禽交易市场的分类管理，
加强工作
-/
def check_d3719e2a9378_33 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "活禽交易市场的分类管理"⟩
theorem rule_d3719e2a9378_33 (e : Evidence) :
    review check_d3719e2a9378_33 e = .missing ↔ gap check_d3719e2a9378_33 e :=
  gap_iff check_d3719e2a9378_33 e
example : tests check_d3719e2a9378_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十五条（节选）　市、县（市、区）人民政府（管委会）水行政主管部门应当组织建立健全水利工程信息档案。
组织活动
-/
def check_100dfc0d8cc8_15 : Rule := ⟨"市、县（市、区）人民政府（管委会）水行政主管部门", .organize, "建立健全水利工程信息档案"⟩
theorem rule_100dfc0d8cc8_15 (e : Evidence) :
    review check_100dfc0d8cc8_15 e = .missing ↔ gap check_100dfc0d8cc8_15 e :=
  gap_iff check_100dfc0d8cc8_15 e
example : tests check_100dfc0d8cc8_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
