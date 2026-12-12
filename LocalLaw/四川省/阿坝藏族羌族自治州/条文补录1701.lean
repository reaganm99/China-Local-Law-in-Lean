import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十七条（节选）　教育教研机构应当加强藏语言文字的教育教学研究。
加强工作
-/
def check_13bff76714e9_27 : Rule := ⟨"教育教研机构", .strengthen, "藏语言文字的教育教学研究"⟩
theorem rule_13bff76714e9_27 (e : Evidence) :
    review check_13bff76714e9_27 e = .missing ↔ gap check_13bff76714e9_27 e :=
  gap_iff check_13bff76714e9_27 e
example : tests check_13bff76714e9_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
