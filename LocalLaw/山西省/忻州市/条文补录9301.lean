import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十二条（节选）　村庄实行垃圾清扫、投放责任人制度，责任人依照下列规定确定：（一）村民的宅基地、承包地和院落，村（居）民本人为责任人；（二）道路、河道、沟塘等公共区域，村委会为责任人；（三）集镇、农贸市场，管理者为责任人；（四）旅游、餐饮、娱乐等经营场所，经营者为责任人；（五）公园、广场、公共绿地等公共场所，管理者为责任人；（六）机关、企事业单位、社会团体以及其他组织的办公和生产场所，该单位为责任人；（七）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_e42f7b6b9aee_22 : Rule :=
  ⟨"村庄实行垃圾清扫、投放责任人制度，责任人依照下列规定确定：", .standard, ["村民的宅基地、承包地和院落，村（居）民本人为责任人", "道路、河道、沟塘等公共区域，村委会为责任人", "集镇、农贸市场，管理者为责任人", "旅游、餐饮、娱乐等经营场所，经营者为责任人", "公园、广场、公共绿地等公共场所，管理者为责任人", "机关、企事业单位、社会团体以及其他组织的办公和生产场所，该单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_e42f7b6b9aee_22 (i : Nat) (e : Evidence) :
    review check_e42f7b6b9aee_22 i e = positive check_e42f7b6b9aee_22.mode ↔
    e.scope check_e42f7b6b9aee_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e42f7b6b9aee_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e42f7b6b9aee_22 i e
example : tests check_e42f7b6b9aee_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第十五条（节选）　常务委员会举行会议时，可以邀请下列人员列席会议：（一）市人民代表大会代表和本市选出的省人民代表大会代表；（二）各县（市、区）人民代表大会常务委员会负责人；（三）与会议议程相关的其他人员。
按项核对可选方式
-/
def check_8c9aadab148a_15 : Rule :=
  ⟨"常务委员会举行会议时，可以邀请下列人员列席会议：", .option, ["市人民代表大会代表和本市选出的省人民代表大会代表", "各县（市、区）人民代表大会常务委员会负责人", "与会议议程相关的其他人员"]⟩
theorem rule_8c9aadab148a_15 (i : Nat) (e : Evidence) :
    review check_8c9aadab148a_15 i e = positive check_8c9aadab148a_15.mode ↔
    e.scope check_8c9aadab148a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c9aadab148a_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8c9aadab148a_15 i e
example : tests check_8c9aadab148a_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十三条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）市人民政府关于本年度国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）市人民政府关于上一年度市级财政决算报告，关于上一年度市级预算执行和其他财政收支情况的审计工作报告，关于上一年度市级预算执行和其他财政收支审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于国有资产管理情况的报告；（五）市人民政府关于地方政府债务管理情况的报告；（六）市人民政府关于地方金融工作有关情况的报告；（七）市人民政府关于民生实事办理情况的报告；（八）专门委员会、常务委员会工作机构关于市人民代表大会会议主席团交付的代表议案审议结果或者处理意见的报告；（九）常务委员会代表工作机构和有关机关关于市人民代表大会代表建议、批评和意见办理情况的报告；（十）常务委员会法制工作机构关于备案审查工作情况的报告；（十一）其他报告。
按项核对审议与决定事项
-/
def check_8c9aadab148a_33 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["市人民政府关于本年度国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "市人民政府关于上一年度市级财政决算报告，关于上一年度市级预算执行和其他财政收支情况的审计工作报告，关于上一年度市级预算执行和其他财政收支审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于国有资产管理情况的报告", "市人民政府关于地方政府债务管理情况的报告", "市人民政府关于地方金融工作有关情况的报告", "市人民政府关于民生实事办理情况的报告", "专门委员会、常务委员会工作机构关于市人民代表大会会议主席团交付的代表议案审议结果或者处理意见的报告", "常务委员会代表工作机构和有关机关关于市人民代表大会代表建议、批评和意见办理情况的报告", "常务委员会法制工作机构关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_8c9aadab148a_33 (i : Nat) (e : Evidence) :
    review check_8c9aadab148a_33 i e = positive check_8c9aadab148a_33.mode ↔
    e.scope check_8c9aadab148a_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c9aadab148a_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8c9aadab148a_33 i e
example : tests check_8c9aadab148a_33 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
