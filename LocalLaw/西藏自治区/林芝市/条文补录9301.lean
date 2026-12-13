import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十六条（节选）　常务委员会会议听取和审议下列工作报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于全国民族团结进步模范区创建工作情况的报告；（五）市人民政府关于高原经济高质量发展先行区创建工作情况的报告；（六）市人民政府关于国家生态文明高地创建工作情况的报告；（七）市人民政府关于国家固边兴边富民行动示范区创建工作情况的报告；（八）市人民政府关于国有资产管理情况的报告；（九）市人民政府关于债务管理情况的报告；（十）常务委员会执法检查组提出的执法检查报告；（十一）专门委员会关于人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（十二）关于人大代表建议、批评和意见办理情况的报告；（十三）关于备案审查工作情况的报告；（十四）履职评议对象的履职报告；（十五）其他报告。
按项核对审议与决定事项
-/
def check_31051b4ec6b7_26 : Rule :=
  ⟨"常务委员会会议听取和审议下列工作报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于全国民族团结进步模范区创建工作情况的报告", "市人民政府关于高原经济高质量发展先行区创建工作情况的报告", "市人民政府关于国家生态文明高地创建工作情况的报告", "市人民政府关于国家固边兴边富民行动示范区创建工作情况的报告", "市人民政府关于国有资产管理情况的报告", "市人民政府关于债务管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "关于人大代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "履职评议对象的履职报告", "其他报告"]⟩
theorem rule_31051b4ec6b7_26 (i : Nat) (e : Evidence) :
    review check_31051b4ec6b7_26 i e = positive check_31051b4ec6b7_26.mode ↔
    e.scope check_31051b4ec6b7_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31051b4ec6b7_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31051b4ec6b7_26 i e
example : tests check_31051b4ec6b7_26 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第十八条（节选）　主席团第一次会议决定下列事项：（一）推选主席团常务主席；（二）推选代表大会各次全体会议的执行主席；（三）决定大会副秘书长的人选；（四）决定会议日程；（五）决定表决议案的办法；（六）决定代表提出议案的截止日期；（七）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_bbf407120c28_18 : Rule :=
  ⟨"主席团第一次会议决定下列事项：", .agenda, ["推选主席团常务主席", "推选代表大会各次全体会议的执行主席", "决定大会副秘书长的人选", "决定会议日程", "决定表决议案的办法", "决定代表提出议案的截止日期", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_bbf407120c28_18 (i : Nat) (e : Evidence) :
    review check_bbf407120c28_18 i e = positive check_bbf407120c28_18.mode ↔
    e.scope check_bbf407120c28_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bbf407120c28_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bbf407120c28_18 i e
example : tests check_bbf407120c28_18 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：（一）为执行法律、行政法规、自治区地方性法规的规定，需要根据本市的具体情况作出具体规定的事项；（二）属于本市地方性事务，需要制定地方性法规的事项；（三）国家专属立法权以外，国家和自治区尚未制定法律、行政法规和地方性法规的，根据本市的具体情况和实际需要，可以先行制定地方性法规的事项。
按项核对地方立法事项
-/
def check_50e926db5f3d_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规、自治区地方性法规的规定，需要根据本市的具体情况作出具体规定的事项", "属于本市地方性事务，需要制定地方性法规的事项", "国家专属立法权以外，国家和自治区尚未制定法律、行政法规和地方性法规的，根据本市的具体情况和实际需要，可以先行制定地方性法规的事项"]⟩
theorem rule_50e926db5f3d_5 (i : Nat) (e : Evidence) :
    review check_50e926db5f3d_5 i e = positive check_50e926db5f3d_5.mode ↔
    e.scope check_50e926db5f3d_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50e926db5f3d_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_50e926db5f3d_5 i e
example : tests check_50e926db5f3d_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第二十一条（节选）　保护责任人按照下列规定确定：（一）国家所有的，其使用人或者管理人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）个人所有的，其所有人、使用人为保护责任人；（四）权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人，或者由县级人民政府指定专门机构或者专门人员负责管理。
按项核对办理规定
-/
def check_baf2b0814e43_21 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["国家所有的，其使用人或者管理人为保护责任人", "集体所有的，该集体组织为保护责任人", "个人所有的，其所有人、使用人为保护责任人", "权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人，或者由县级人民政府指定专门机构或者专门人员负责管理"]⟩
theorem rule_baf2b0814e43_21 (i : Nat) (e : Evidence) :
    review check_baf2b0814e43_21 i e = positive check_baf2b0814e43_21.mode ↔
    e.scope check_baf2b0814e43_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_baf2b0814e43_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_baf2b0814e43_21 i e
example : tests check_baf2b0814e43_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
