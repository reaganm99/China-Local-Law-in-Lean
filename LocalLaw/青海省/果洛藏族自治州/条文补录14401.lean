import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十条（节选）　州、县人民政府应当加强同省内外各级人民政府之间的交流合作，
加强工作
-/
def check_ce04c12af57f_40 : Rule := ⟨"州、县人民政府", .strengthen, "同省内外各级人民政府之间的交流合作"⟩
theorem rule_ce04c12af57f_40 (e : Evidence) :
    review check_ce04c12af57f_40 e = .missing ↔ gap check_ce04c12af57f_40 e :=
  gap_iff check_ce04c12af57f_40 e
example : tests check_ce04c12af57f_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
