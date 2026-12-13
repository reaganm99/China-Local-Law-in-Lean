import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十九条（节选）　自治州和从江县、榕江县人民政府有关部门应当加强梯田保护区范围内的农业面源污染防治，
加强工作
-/
def check_97375c274624_19 : Rule := ⟨"自治州和从江县、榕江县人民政府有关部门", .strengthen, "梯田保护区范围内的农业面源污染防治"⟩
theorem rule_97375c274624_19 (e : Evidence) :
    review check_97375c274624_19 e = .missing ↔ gap check_97375c274624_19 e :=
  gap_iff check_97375c274624_19 e
example : tests check_97375c274624_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
