import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第六条（节选）　机关、企业事业单位、社会团体、其他组织应当加强节约用水宣传教育工作，
加强工作
-/
def check_6a007f76af87_6 : Rule := ⟨"机关、企业事业单位、社会团体、其他组织", .strengthen, "节约用水宣传教育工作"⟩
theorem rule_6a007f76af87_6 (e : Evidence) :
    review check_6a007f76af87_6 e = .missing ↔ gap check_6a007f76af87_6 e :=
  gap_iff check_6a007f76af87_6 e
example : tests check_6a007f76af87_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
