import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第十三条（节选）　自治区和平陆运河沿线设区的市、县级人民政府应当加强平陆运河以及沿线文化遗产保护工作，
加强工作
-/
def check_f953ef1d4022_13 : Rule := ⟨"自治区和平陆运河沿线设区的市、县级人民政府", .strengthen, "平陆运河以及沿线文化遗产保护工作"⟩
theorem rule_f953ef1d4022_13 (e : Evidence) :
    review check_f953ef1d4022_13 e = .missing ↔ gap check_f953ef1d4022_13 e :=
  gap_iff check_f953ef1d4022_13 e
example : tests check_f953ef1d4022_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第三十六条（节选）　县级以上人民政府应当加强塑料污染全链条治理，
加强工作
-/
def check_d8d4949f1a9a_36 : Rule := ⟨"县级以上人民政府", .strengthen, "塑料污染全链条治理"⟩
theorem rule_d8d4949f1a9a_36 (e : Evidence) :
    review check_d8d4949f1a9a_36 e = .missing ↔ gap check_d8d4949f1a9a_36 e :=
  gap_iff check_d8d4949f1a9a_36 e
example : tests check_d8d4949f1a9a_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
