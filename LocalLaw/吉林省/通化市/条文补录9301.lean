import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二十七条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于国有资产管理情况的报告；（五）市人民政府关于债务管理情况的报告；（六）常务委员会执法检查组提出的执法检查报告；（七）专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（八）关于市人民代表大会会议代表建议、批评和意见办理情况的报告；（九）常务委员会法制工作委员会关于备案审查工作情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_f389d2a4726d_27 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于国有资产管理情况的报告", "市人民政府关于债务管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于市人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "关于市人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_f389d2a4726d_27 (i : Nat) (e : Evidence) :
    review check_f389d2a4726d_27 i e = positive check_f389d2a4726d_27.mode ↔
    e.scope check_f389d2a4726d_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f389d2a4726d_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f389d2a4726d_27 i e
example : tests check_f389d2a4726d_27 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十五条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提交议案的处理办法及截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_cad2e06e1f75_15 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提交议案的处理办法及截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_cad2e06e1f75_15 (i : Nat) (e : Evidence) :
    review check_cad2e06e1f75_15 i e = positive check_cad2e06e1f75_15.mode ↔
    e.scope check_cad2e06e1f75_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cad2e06e1f75_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cad2e06e1f75_15 i e
example : tests check_cad2e06e1f75_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第三十六条（节选）　非住宅房屋被征收人选择产权调换的，市、区人民政府应当按照以下办法结算差价：（一）被征收房屋与产权调换房屋为相同建筑结构，原面积部分不结算结构差价，增加面积部分按照市场价格结算差价；（二）被征收房屋与产权调换房屋为不同建筑结构，原面积按房屋价值结算结构差价，增加面积部分按照市场价格结算差价。
按项核对办理要求
-/
def check_bd5c2bb2fe08_36 : Rule :=
  ⟨"非住宅房屋被征收人选择产权调换的，市、区人民政府应当按照以下办法结算差价：", .duty, ["被征收房屋与产权调换房屋为相同建筑结构，原面积部分不结算结构差价，增加面积部分按照市场价格结算差价", "被征收房屋与产权调换房屋为不同建筑结构，原面积按房屋价值结算结构差价，增加面积部分按照市场价格结算差价"]⟩
theorem rule_bd5c2bb2fe08_36 (i : Nat) (e : Evidence) :
    review check_bd5c2bb2fe08_36 i e = positive check_bd5c2bb2fe08_36.mode ↔
    e.scope check_bd5c2bb2fe08_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd5c2bb2fe08_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd5c2bb2fe08_36 i e
example : tests check_bd5c2bb2fe08_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第三十七条（节选）　因征收房屋产生的搬迁费按照下列规定执行：（一）征收住宅房屋搬迁费，由评估机构评估确定；（二）征收非住宅房屋搬迁费，根据机器设备拆装、运输等费用，由房屋征收部门与被征收人协商确定，协商不成的，可以委托评估机构评估确定；（三）被征收房屋室内电话、有线电视、燃气、互联网等配套设施设备的迁移费及报停费，根据行业收费标准确定。
按项核对办理规定
-/
def check_bd5c2bb2fe08_37 : Rule :=
  ⟨"因征收房屋产生的搬迁费按照下列规定执行：", .standard, ["征收住宅房屋搬迁费，由评估机构评估确定", "征收非住宅房屋搬迁费，根据机器设备拆装、运输等费用，由房屋征收部门与被征收人协商确定，协商不成的，可以委托评估机构评估确定", "被征收房屋室内电话、有线电视、燃气、互联网等配套设施设备的迁移费及报停费，根据行业收费标准确定"]⟩
theorem rule_bd5c2bb2fe08_37 (i : Nat) (e : Evidence) :
    review check_bd5c2bb2fe08_37 i e = positive check_bd5c2bb2fe08_37.mode ↔
    e.scope check_bd5c2bb2fe08_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd5c2bb2fe08_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd5c2bb2fe08_37 i e
example : tests check_bd5c2bb2fe08_37 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十一条（节选）　在房屋征收部门书面通知有关部门暂停办理相关手续前，依法取得营业执照且正在经营并依法纳税的，除按住宅房屋补偿外，对用于经营的建筑面积部分按照下列标准给予房屋所有权人一次性补助：（一）从事商业、服务业等经营活动的，按照房屋评估金额的45%补助；（二）从事办公、生产等经营活动的，按照房屋评估金额的25%补助；（三）从事仓储等其他经营活动的，按照房屋评估金额的15%补助。
按项核对办理规定
-/
def check_bd5c2bb2fe08_41 : Rule :=
  ⟨"在房屋征收部门书面通知有关部门暂停办理相关手续前，依法取得营业执照且正在经营并依法纳税的，除按住宅房屋补偿外，对用于经营的建筑面积部分按照下列标准给予房屋所有权人一次性补助：", .standard, ["从事商业、服务业等经营活动的，按照房屋评估金额的45%补助", "从事办公、生产等经营活动的，按照房屋评估金额的25%补助", "从事仓储等其他经营活动的，按照房屋评估金额的15%补助"]⟩
theorem rule_bd5c2bb2fe08_41 (i : Nat) (e : Evidence) :
    review check_bd5c2bb2fe08_41 i e = positive check_bd5c2bb2fe08_41.mode ↔
    e.scope check_bd5c2bb2fe08_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd5c2bb2fe08_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd5c2bb2fe08_41 i e
example : tests check_bd5c2bb2fe08_41 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
