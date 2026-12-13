import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十一条（节选）　自治州、县（市）、乡（镇）人民政府应当组织开展多种形式的野生鸟类保护和科普宣传教育，
组织开展活动
-/
def check_5ae52315fb27_11 : Rule := ⟨"自治州、县（市）、乡（镇）人民政府", .organizeConduct, "多种形式的野生鸟类保护和科普宣传教育"⟩
theorem rule_5ae52315fb27_11 (e : Evidence) :
    review check_5ae52315fb27_11 e = .missing ↔ gap check_5ae52315fb27_11 e :=
  gap_iff check_5ae52315fb27_11 e
example : tests check_5ae52315fb27_11 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
