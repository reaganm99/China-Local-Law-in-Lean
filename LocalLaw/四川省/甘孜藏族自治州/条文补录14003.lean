import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第十九条（节选）　自治州、县（市）人民政府应当加强集中式饮用水水源保护区、分散式饮用水水源保护区域以及周边城乡环境综合整治，
加强工作
-/
def check_723ccc214c44_19 : Rule := ⟨"自治州、县（市）人民政府", .strengthen, "集中式饮用水水源保护区、分散式饮用水水源保护区域以及周边城乡环境综合整治"⟩
theorem rule_723ccc214c44_19 (e : Evidence) :
    review check_723ccc214c44_19 e = .missing ↔ gap check_723ccc214c44_19 e :=
  gap_iff check_723ccc214c44_19 e
example : tests check_723ccc214c44_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
