import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十条（节选）　主席团常务主席的职责是：（一）召集并主持主席团会议;（二）向主席团提出属于主席团职责范围内的建议；（三）根据市人民代表大会会议进展情况，对会议日程安排作必要调整;（四）召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；（五）就重大的专门性问题召集有关代表进行讨论，并将讨论的情况和意见向主席团报告；（六）根据主席团授权，处理主席团职责范围内的其他事项。
职责清单中适用项目的记录
-/
def check_d51fe30272d4_20 : Rule :=
  ⟨"主席团常务主席的职责是：", .role, ["召集并主持主席团会议", "向主席团提出属于主席团职责范围内的建议", "根据市人民代表大会会议进展情况，对会议日程安排作必要调整", "召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", "就重大的专门性问题召集有关代表进行讨论，并将讨论的情况和意见向主席团报告", "根据主席团授权，处理主席团职责范围内的其他事项"]⟩
theorem rule_d51fe30272d4_20 (e : Evidence) :
    confirmed check_d51fe30272d4_20 e = true ↔ e.sameCase = true ∧ e.common check_d51fe30272d4_20.head = .yes ∧
      (∃ s ∈ check_d51fe30272d4_20.items, matched check_d51fe30272d4_20 e s = true) ∧
      (requiresAll check_d51fe30272d4_20.mode = true → ∀ s ∈ check_d51fe30272d4_20.items, accounted check_d51fe30272d4_20 e s = true) :=
  confirmed_iff check_d51fe30272d4_20 e
set_option maxRecDepth 4096 in
example : tests check_d51fe30272d4_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第九条（节选）　按照成渝地区双城经济圈建设国家战略，本市与四川省协同推进以下优化营商环境工作：（一）加强毗邻地区合作，支持共建区域发展功能平台，探索经济区与行政区适度分离，促进要素自由流动，提高资源配置效率；（二）推进政务服务标准统一、异地通办、监管联合、数据共享、证照互认；（三）加强公共法律服务、多元化纠纷解决机制协作；（四）完善执法联动响应和协作机制，实现违法线索互联、处理结果互认；（五）完善司法协作机制，推进高水平司法服务和保障；（六）其他协商确定的合作事项。
列举事项的分项归属
-/
def check_f5a18c8da102_9 : Rule :=
  ⟨"按照成渝地区双城经济圈建设国家战略，本市与四川省协同推进以下优化营商环境工作：", .candidate, ["加强毗邻地区合作，支持共建区域发展功能平台，探索经济区与行政区适度分离，促进要素自由流动，提高资源配置效率", "推进政务服务标准统一、异地通办、监管联合、数据共享、证照互认", "加强公共法律服务、多元化纠纷解决机制协作", "完善执法联动响应和协作机制，实现违法线索互联、处理结果互认", "完善司法协作机制，推进高水平司法服务和保障", "其他协商确定的合作事项"]⟩
theorem rule_f5a18c8da102_9 (e : Evidence) :
    confirmed check_f5a18c8da102_9 e = true ↔ e.sameCase = true ∧ e.common check_f5a18c8da102_9.head = .yes ∧
      (∃ s ∈ check_f5a18c8da102_9.items, matched check_f5a18c8da102_9 e s = true) ∧
      (requiresAll check_f5a18c8da102_9.mode = true → ∀ s ∈ check_f5a18c8da102_9.items, accounted check_f5a18c8da102_9 e s = true) :=
  confirmed_iff check_f5a18c8da102_9 e
set_option maxRecDepth 4096 in
example : tests check_f5a18c8da102_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第二十六条（节选）　人民代表大会常务委员会受理下列信访事项：（一）对人民代表大会及其常务委员会颁布的地方性法规，通过的决议、决定的建议、意见；（二）对本级人民政府制定的规章或者规范性文件的建议、意见；（三）对本级人民代表大会常务委员会工作的批评、建议、意见；（四）对本级人民政府、监察委员会、人民法院、人民检察院工作的建议、意见；（五）对本级人民代表大会及其常务委员会选举、任命、决定任命、批准任命的国家工作人员违法失职行为的申诉和意见；（六）对本级人民代表大会代表以及人民代表大会常务委员会机关工作人员违法失职行为的申诉和意见；（七）依法应当由人民代表大会常务委员会受理的其他信访事项。
列举事项的分项归属
-/
def check_1c2cf33144fc_26 : Rule :=
  ⟨"人民代表大会常务委员会受理下列信访事项：", .candidate, ["对人民代表大会及其常务委员会颁布的地方性法规，通过的决议、决定的建议、意见", "对本级人民政府制定的规章或者规范性文件的建议、意见", "对本级人民代表大会常务委员会工作的批评、建议、意见", "对本级人民政府、监察委员会、人民法院、人民检察院工作的建议、意见", "对本级人民代表大会及其常务委员会选举、任命、决定任命、批准任命的国家工作人员违法失职行为的申诉和意见", "对本级人民代表大会代表以及人民代表大会常务委员会机关工作人员违法失职行为的申诉和意见", "依法应当由人民代表大会常务委员会受理的其他信访事项"]⟩
theorem rule_1c2cf33144fc_26 (e : Evidence) :
    confirmed check_1c2cf33144fc_26 e = true ↔ e.sameCase = true ∧ e.common check_1c2cf33144fc_26.head = .yes ∧
      (∃ s ∈ check_1c2cf33144fc_26.items, matched check_1c2cf33144fc_26 e s = true) ∧
      (requiresAll check_1c2cf33144fc_26.mode = true → ∀ s ∈ check_1c2cf33144fc_26.items, accounted check_1c2cf33144fc_26 e s = true) :=
  confirmed_iff check_1c2cf33144fc_26 e
set_option maxRecDepth 4096 in
example : tests check_1c2cf33144fc_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第二十九条（节选）　人民政府及其工作部门受理下列信访事项：（一）对本行政区域的经济、文化和社会事业的建议、意见；（二）对行政机关执行法律、法规、规章和本级人民代表大会及其常务委员会的决议、决定以及上级行政机关决定、命令的建议、意见；（三）对本级人民政府及其工作部门作出的决定、制定的规范性文件的建议、意见；（四）对本级人民政府及其工作部门或者工作人员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求；（五）对法律、法规授权的具有管理公共事务职能的组织及其工作人员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求；（六）对提供公共服务的企业、事业单位及其工作人员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求；（七）对社会团体或者其他企业、事业单位中由国家行政机关任命、派出的人员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求；（八）对村（居）民委员会及其成员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求；（九）对本级人民政府及其工作部门职权范围内应当予以解决的合法、合理投诉请求；（十）依法应当由人民政府及其工作部门受理的其他信访事项。
列举事项的分项归属
-/
def check_1c2cf33144fc_29 : Rule :=
  ⟨"人民政府及其工作部门受理下列信访事项：", .candidate, ["对本行政区域的经济、文化和社会事业的建议、意见", "对行政机关执行法律、法规、规章和本级人民代表大会及其常务委员会的决议、决定以及上级行政机关决定、命令的建议、意见", "对本级人民政府及其工作部门作出的决定、制定的规范性文件的建议、意见", "对本级人民政府及其工作部门或者工作人员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求", "对法律、法规授权的具有管理公共事务职能的组织及其工作人员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求", "对提供公共服务的企业、事业单位及其工作人员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求", "对社会团体或者其他企业、事业单位中由国家行政机关任命、派出的人员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求", "对村（居）民委员会及其成员的批评、建议、申诉、控告、检举或者不服其职务行为的投诉请求", "对本级人民政府及其工作部门职权范围内应当予以解决的合法、合理投诉请求", "依法应当由人民政府及其工作部门受理的其他信访事项"]⟩
theorem rule_1c2cf33144fc_29 (e : Evidence) :
    confirmed check_1c2cf33144fc_29 e = true ↔ e.sameCase = true ∧ e.common check_1c2cf33144fc_29.head = .yes ∧
      (∃ s ∈ check_1c2cf33144fc_29.items, matched check_1c2cf33144fc_29 e s = true) ∧
      (requiresAll check_1c2cf33144fc_29.mode = true → ∀ s ∈ check_1c2cf33144fc_29.items, accounted check_1c2cf33144fc_29 e s = true) :=
  confirmed_iff check_1c2cf33144fc_29 e
set_option maxRecDepth 4096 in
example : tests check_1c2cf33144fc_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第三十八条（节选）　人民检察院受理下列信访事项：（一）对人民检察院工作的批评、建议、意见；（二）对人民检察院工作人员的违法失职行为的控告检举；（三）对司法工作人员利用职权实施的非法拘禁、刑讯逼供、非法搜查等侵犯公民权利、损害司法公正的控告检举；（四）不服人民检察院处理决定的申诉；（五）对诉讼活动违法行为的控告；（六）不服人民法院生效判决、裁定的申诉；（七）对判决、裁定等生效法律文书执行违法行为的控告；（八）对监狱、看守所违法行为的控告；（九）依法请求人民检察院提起公益诉讼的；（十）依法应当由人民检察院受理的其他信访事项。
列举事项的分项归属
-/
def check_1c2cf33144fc_38 : Rule :=
  ⟨"人民检察院受理下列信访事项：", .candidate, ["对人民检察院工作的批评、建议、意见", "对人民检察院工作人员的违法失职行为的控告检举", "对司法工作人员利用职权实施的非法拘禁、刑讯逼供、非法搜查等侵犯公民权利、损害司法公正的控告检举", "不服人民检察院处理决定的申诉", "对诉讼活动违法行为的控告", "不服人民法院生效判决、裁定的申诉", "对判决、裁定等生效法律文书执行违法行为的控告", "对监狱、看守所违法行为的控告", "依法请求人民检察院提起公益诉讼的", "依法应当由人民检察院受理的其他信访事项"]⟩
theorem rule_1c2cf33144fc_38 (e : Evidence) :
    confirmed check_1c2cf33144fc_38 e = true ↔ e.sameCase = true ∧ e.common check_1c2cf33144fc_38.head = .yes ∧
      (∃ s ∈ check_1c2cf33144fc_38.items, matched check_1c2cf33144fc_38 e s = true) ∧
      (requiresAll check_1c2cf33144fc_38.mode = true → ∀ s ∈ check_1c2cf33144fc_38.items, accounted check_1c2cf33144fc_38 e s = true) :=
  confirmed_iff check_1c2cf33144fc_38 e
set_option maxRecDepth 4096 in
example : tests check_1c2cf33144fc_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
