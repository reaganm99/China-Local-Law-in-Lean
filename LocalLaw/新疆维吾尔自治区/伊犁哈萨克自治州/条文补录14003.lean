import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十七条（节选）　县级以上人民政府农业农村行政部门和其他有关部门应当加强对农村面源污染综合防治，
加强工作
-/
def check_d069bc92b48a_17 : Rule := ⟨"县级以上人民政府农业农村行政部门和其他有关部门", .strengthen, "对农村面源污染综合防治"⟩
theorem rule_d069bc92b48a_17 (e : Evidence) :
    review check_d069bc92b48a_17 e = .missing ↔ gap check_d069bc92b48a_17 e :=
  gap_iff check_d069bc92b48a_17 e
example : tests check_d069bc92b48a_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
