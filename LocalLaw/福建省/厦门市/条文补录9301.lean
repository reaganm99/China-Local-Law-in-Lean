import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十六条（节选）　根据代表建议、批评和意见的内容及有关机关、组织的职责分工，按照下列原则交办：（一）代表对市人民代表大会及其常务委员会工作提出的建议、批评和意见，由市人大有关专门委员会、常委会有关工作机构研究办理；（二）代表对行政机关工作提出的建议、批评和意见，由市人民政府研究办理；（三）代表对监察机关、审判机关、检察机关工作提出的建议、批评和意见，由市监察委员会、市中级人民法院、市人民检察院、厦门海事法院研究办理；（四）代表对其他机关、组织工作提出的建议、批评和意见，由相关机关、组织研究办理。
按项核对办理规定
-/
def check_f8b6c7fc22d6_16 : Rule :=
  ⟨"根据代表建议、批评和意见的内容及有关机关、组织的职责分工，按照下列原则交办：", .standard, ["代表对市人民代表大会及其常务委员会工作提出的建议、批评和意见，由市人大有关专门委员会、常委会有关工作机构研究办理", "代表对行政机关工作提出的建议、批评和意见，由市人民政府研究办理", "代表对监察机关、审判机关、检察机关工作提出的建议、批评和意见，由市监察委员会、市中级人民法院、市人民检察院、厦门海事法院研究办理", "代表对其他机关、组织工作提出的建议、批评和意见，由相关机关、组织研究办理"]⟩
theorem rule_f8b6c7fc22d6_16 (i : Nat) (e : Evidence) :
    review check_f8b6c7fc22d6_16 i e = positive check_f8b6c7fc22d6_16.mode ↔
    e.scope check_f8b6c7fc22d6_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8b6c7fc22d6_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8b6c7fc22d6_16 i e
example : tests check_f8b6c7fc22d6_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第七条（节选）　规定下列事项的法规应当由市人民代表大会通过：（一）法律规定由市人民代表大会规定的事项；（二）属于本市需要制定法规的特别重大事项；（三）规范市人民代表大会活动需要制定法规的事项。
按项核对办理要求
-/
def check_1da5582e4105_7 : Rule :=
  ⟨"规定下列事项的法规应当由市人民代表大会通过：", .duty, ["法律规定由市人民代表大会规定的事项", "属于本市需要制定法规的特别重大事项", "规范市人民代表大会活动需要制定法规的事项"]⟩
theorem rule_1da5582e4105_7 (i : Nat) (e : Evidence) :
    review check_1da5582e4105_7 i e = positive check_1da5582e4105_7.mode ↔
    e.scope check_1da5582e4105_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1da5582e4105_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1da5582e4105_7 i e
example : tests check_1da5582e4105_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第二十六条（节选）　用人单位可以从劳动者的工资中代缴或者代扣下列费用：（一）应当由劳动者个人负担的各种社会保险费和住房公积金；（二）应当由劳动者个人缴纳的工资个人所得税款；（三）协助执行人民法院判决、裁定由劳动者个人负担的费用；（四）法律、法规规定可以由用人单位代缴或者代扣的其他费用。
按项核对可选方式
-/
def check_6a04c9e59538_26 : Rule :=
  ⟨"用人单位可以从劳动者的工资中代缴或者代扣下列费用：", .option, ["应当由劳动者个人负担的各种社会保险费和住房公积金", "应当由劳动者个人缴纳的工资个人所得税款", "协助执行人民法院判决、裁定由劳动者个人负担的费用", "法律、法规规定可以由用人单位代缴或者代扣的其他费用"]⟩
theorem rule_6a04c9e59538_26 (i : Nat) (e : Evidence) :
    review check_6a04c9e59538_26 i e = positive check_6a04c9e59538_26.mode ↔
    e.scope check_6a04c9e59538_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a04c9e59538_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6a04c9e59538_26 i e
example : tests check_6a04c9e59538_26 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第七条（节选）　下列船舶进出港、在港内航行、移泊或者靠离码头时，应当向引航机构申请引航：（一）外国籍船舶；（二）海事机构会同港口行政管理部门报国家交通运输主管部门批准的，应当申请引航的中国籍船舶；（三）法律、法规规定应当申请引航的其他中国籍船舶。
按项核对办理要求
-/
def check_476dde04e2fc_7 : Rule :=
  ⟨"下列船舶进出港、在港内航行、移泊或者靠离码头时，应当向引航机构申请引航：", .duty, ["外国籍船舶", "海事机构会同港口行政管理部门报国家交通运输主管部门批准的，应当申请引航的中国籍船舶", "法律、法规规定应当申请引航的其他中国籍船舶"]⟩
theorem rule_476dde04e2fc_7 (i : Nat) (e : Evidence) :
    review check_476dde04e2fc_7 i e = positive check_476dde04e2fc_7.mode ↔
    e.scope check_476dde04e2fc_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_476dde04e2fc_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_476dde04e2fc_7 i e
example : tests check_476dde04e2fc_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第十二条（节选）　社会保障性住房建设资金应当专项用于下列支出：（一）新建、改建、回购社会保障性住房；（二）收购其他住房用作社会保障性住房；（三）社会保障性住房分配之前所需的维护和管理；（四）偿付社会保障性住房建设融资本息。
按项核对办理要求
-/
def check_8714938a5e45_12 : Rule :=
  ⟨"社会保障性住房建设资金应当专项用于下列支出：", .duty, ["新建、改建、回购社会保障性住房", "收购其他住房用作社会保障性住房", "社会保障性住房分配之前所需的维护和管理", "偿付社会保障性住房建设融资本息"]⟩
theorem rule_8714938a5e45_12 (i : Nat) (e : Evidence) :
    review check_8714938a5e45_12 i e = positive check_8714938a5e45_12.mode ↔
    e.scope check_8714938a5e45_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8714938a5e45_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8714938a5e45_12 i e
example : tests check_8714938a5e45_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
