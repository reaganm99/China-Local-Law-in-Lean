import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第十九条（节选）　旅游文化、市场监督管理等主管部门应当加强对东坡文化资源、文化产业、文创产品的知识产权保护。
加强工作
-/
def check_8065ca860bdc_19 : Rule := ⟨"旅游文化、市场监督管理等主管部门", .strengthen, "对东坡文化资源、文化产业、文创产品的知识产权保护"⟩
theorem rule_8065ca860bdc_19 (e : Evidence) :
    review check_8065ca860bdc_19 e = .missing ↔ gap check_8065ca860bdc_19 e :=
  gap_iff check_8065ca860bdc_19 e
example : tests check_8065ca860bdc_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第二十条（节选）　自然资源、生态环境、水行政、应急管理、综合行政执法等部门应当加强对矿山生态修复情况的监督检查，
加强工作
-/
def check_8287cffa24ff_20 : Rule := ⟨"自然资源、生态环境、水行政、应急管理、综合行政执法等部门", .strengthen, "对矿山生态修复情况的监督检查"⟩
theorem rule_8287cffa24ff_20 (e : Evidence) :
    review check_8287cffa24ff_20 e = .missing ↔ gap check_8287cffa24ff_20 e :=
  gap_iff check_8287cffa24ff_20 e
example : tests check_8287cffa24ff_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
