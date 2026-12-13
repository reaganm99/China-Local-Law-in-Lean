import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二十六条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）关于决算报告、审计工作报告、审计查出问题整改情况的报告；（三）关于年度生态环境状况和生态环境保护目标完成情况的报告；（四）关于国有资产管理情况的报告；（五）关于地方政府债务管理情况的报告；（六）关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果或者处理情况的报告；（七）关于市人民代表大会代表建议、批评和意见办理情况的报告；（八）关于备案审查工作情况的报告；（九）其他需要定期听取的报告。
按项核对审议与决定事项
-/
def check_75b84e53d7f9_26 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "关于决算报告、审计工作报告、审计查出问题整改情况的报告", "关于年度生态环境状况和生态环境保护目标完成情况的报告", "关于国有资产管理情况的报告", "关于地方政府债务管理情况的报告", "关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果或者处理情况的报告", "关于市人民代表大会代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他需要定期听取的报告"]⟩
theorem rule_75b84e53d7f9_26 (i : Nat) (e : Evidence) :
    review check_75b84e53d7f9_26 i e = positive check_75b84e53d7f9_26.mode ↔
    e.scope check_75b84e53d7f9_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_75b84e53d7f9_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_75b84e53d7f9_26 i e
example : tests check_75b84e53d7f9_26 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第十条（节选）　下列事项应当由市人民代表大会制定法规：（一）规范立法活动的事项；（二）城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面需要制定法规的特别重大事项；（三）规范市人民代表大会议事活动，以及市人民代表大会代表（以下简称市人大代表）履行职务的事项；（四）应当由市人民代表大会规定的其他事项。
按项核对办理要求
-/
def check_c616770fb9e7_10 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定法规：", .duty, ["规范立法活动的事项", "城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面需要制定法规的特别重大事项", "规范市人民代表大会议事活动，以及市人民代表大会代表（以下简称市人大代表）履行职务的事项", "应当由市人民代表大会规定的其他事项"]⟩
theorem rule_c616770fb9e7_10 (i : Nat) (e : Evidence) :
    review check_c616770fb9e7_10 i e = positive check_c616770fb9e7_10.mode ↔
    e.scope check_c616770fb9e7_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c616770fb9e7_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c616770fb9e7_10 i e
example : tests check_c616770fb9e7_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第二十八条（节选）　鼓励电动自行车驾驶人采取下列措施，保护人身和财产安全：（一）佩戴安全头盔；（二）加装定位装置；（三）其他安全措施。
按项核对政策支持
-/
def check_1ccf96265737_28 : Rule :=
  ⟨"鼓励电动自行车驾驶人采取下列措施，保护人身和财产安全：", .support, ["佩戴安全头盔", "加装定位装置", "其他安全措施"]⟩
theorem rule_1ccf96265737_28 (i : Nat) (e : Evidence) :
    review check_1ccf96265737_28 i e = positive check_1ccf96265737_28.mode ↔
    e.scope check_1ccf96265737_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ccf96265737_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1ccf96265737_28 i e
example : tests check_1ccf96265737_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
