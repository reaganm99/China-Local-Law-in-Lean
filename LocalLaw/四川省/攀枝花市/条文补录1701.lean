import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第九条（节选）　市、县人民政府应当加强声环境功能区分类管理，
加强工作
-/
def check_c131f019448e_9 : Rule := ⟨"市、县人民政府", .strengthen, "声环境功能区分类管理"⟩
theorem rule_c131f019448e_9 (e : Evidence) :
    review check_c131f019448e_9 e = .missing ↔ gap check_c131f019448e_9 e :=
  gap_iff check_c131f019448e_9 e
example : tests check_c131f019448e_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第三十八条（节选）　安宁河流域县级以上地方人民政府应当加强对新污染物的管控、治理，
加强工作
-/
def check_bfeb50896226_38 : Rule := ⟨"安宁河流域县级以上地方人民政府", .strengthen, "对新污染物的管控、治理"⟩
theorem rule_bfeb50896226_38 (e : Evidence) :
    review check_bfeb50896226_38 e = .missing ↔ gap check_bfeb50896226_38 e :=
  gap_iff check_bfeb50896226_38 e
example : tests check_bfeb50896226_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
