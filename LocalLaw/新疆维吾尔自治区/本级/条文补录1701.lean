import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第五十五条（节选）　自治区人民政府统计、科学技术等有关部门和机构应当加强科技统计工作，
加强工作
-/
def check_a983a44f3999_55 : Rule := ⟨"自治区人民政府统计、科学技术等有关部门和机构", .strengthen, "科技统计工作"⟩
theorem rule_a983a44f3999_55 (e : Evidence) :
    review check_a983a44f3999_55 e = .missing ↔ gap check_a983a44f3999_55 e :=
  gap_iff check_a983a44f3999_55 e
example : tests check_a983a44f3999_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
