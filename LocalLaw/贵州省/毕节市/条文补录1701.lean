import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文节选
第六条（节选）　市、县级人民政府应当加强无偿献血工作经费的投入，
加强工作
-/
def check_05b12bb88ba2_6 : Rule := ⟨"市、县级人民政府", .strengthen, "无偿献血工作经费的投入"⟩
theorem rule_05b12bb88ba2_6 (e : Evidence) :
    review check_05b12bb88ba2_6 e = .missing ↔ gap check_05b12bb88ba2_6 e :=
  gap_iff check_05b12bb88ba2_6 e
example : tests check_05b12bb88ba2_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
