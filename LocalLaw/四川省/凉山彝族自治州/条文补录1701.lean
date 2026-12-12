import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第十三条（节选）　报刊、杂志、广播、电影电视以及网络、通信行业、公共显示屏等信息服务单位应当开展多种形式的禁毒宣传，
开展活动
-/
def check_baacb5e44359_13 : Rule := ⟨"报刊、杂志、广播、电影电视以及网络、通信行业、公共显示屏等信息服务单位", .conduct, "多种形式的禁毒宣传"⟩
theorem rule_baacb5e44359_13 (e : Evidence) :
    review check_baacb5e44359_13 e = .missing ↔ gap check_baacb5e44359_13 e :=
  gap_iff check_baacb5e44359_13 e
example : tests check_baacb5e44359_13 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
