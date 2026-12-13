import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第十六条（节选）　鼓励、支持金融机构按照规定做好下列工作：（一）提高对中小企业的贷款比例，加强中小企业首贷支持；（二）对市场前景好、经营诚信但暂时有困难的中小企业，不停贷、压贷、抽贷、断贷；（三）支持开展无还本续贷业务，加大续贷支持力度；（四）创新中小企业中长期金融产品，提高中长期贷款比例；（五）扩大对中小企业信用贷款规模，发展免担保、免抵押的信用贷款业务，为符合条件的小型微型企业提供创业担保贷款支持；（六）运用再贷款、再贴现资金，发行小型微型企业专项金融债券，加大对小型微型企业的信贷支持力度；（七）设立循环授信、分期偿还本金等措施，提高贷款使用率，降低贷款使用成本；（八）依托大数据、云计算、区块链等新兴技术创新金融产品，为中小企业提供线上线下一体化便捷金融服务。
按项核对政策支持
-/
def check_65b7053ef4fc_16 : Rule :=
  ⟨"鼓励、支持金融机构按照规定做好下列工作：", .support, ["提高对中小企业的贷款比例，加强中小企业首贷支持", "对市场前景好、经营诚信但暂时有困难的中小企业，不停贷、压贷、抽贷、断贷", "支持开展无还本续贷业务，加大续贷支持力度", "创新中小企业中长期金融产品，提高中长期贷款比例", "扩大对中小企业信用贷款规模，发展免担保、免抵押的信用贷款业务，为符合条件的小型微型企业提供创业担保贷款支持", "运用再贷款、再贴现资金，发行小型微型企业专项金融债券，加大对小型微型企业的信贷支持力度", "设立循环授信、分期偿还本金等措施，提高贷款使用率，降低贷款使用成本", "依托大数据、云计算、区块链等新兴技术创新金融产品，为中小企业提供线上线下一体化便捷金融服务"]⟩
theorem rule_65b7053ef4fc_16 (i : Nat) (e : Evidence) :
    review check_65b7053ef4fc_16 i e = positive check_65b7053ef4fc_16.mode ↔
    e.scope check_65b7053ef4fc_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65b7053ef4fc_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65b7053ef4fc_16 i e
example : tests check_65b7053ef4fc_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第二十二条（节选）　禁止在乌江流域内发展下列产业：（一）不符合国家产业政策的；（二）不符合生态环境保护要求的；（三）不符合乌江流域综合保护规划的。
按项核对明列禁止
-/
def check_560d0390d2af_22 : Rule :=
  ⟨"禁止在乌江流域内发展下列产业：", .ban, ["不符合国家产业政策的", "不符合生态环境保护要求的", "不符合乌江流域综合保护规划的"]⟩
theorem rule_560d0390d2af_22 (i : Nat) (e : Evidence) :
    review check_560d0390d2af_22 i e = positive check_560d0390d2af_22.mode ↔
    e.scope check_560d0390d2af_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_560d0390d2af_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_560d0390d2af_22 i e
example : tests check_560d0390d2af_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第四条（节选）　下列事项应当提请省人大常委会审议，并由省人大常委会作出相应的决议、决定：（一）保证宪法、法律、行政法规、全国人民代表大会及其常务委员会和省人民代表大会决议、决定在本行政区域内遵守和执行所采取的重大措施；（二）推进改革开放，落实党中央重大改革任务，落实省委重大发展战略、重大决策部署的重大措施；（三）本省国民经济和社会发展规划、计划及省级预算的调整方案、省级决算；（四）推进依法治省，加强社会主义民主与法治建设的重大决策和部署；（五）在对省人民政府、省监察委员会、省高级人民法院、省人民检察院和下一级人民代表大会及其常务委员会实施监督中需要作出决定的重大事项；（六）撤销省人民政府的不适当的决定和命令；（七）撤销下一级人民代表大会及其常务委员会的不适当的决议、决定；（八）省人民代表大会授权省人大常委会审议决定的重大事项；（九）法律、法规规定或者省人大常委会认为需要作出决定的其他事项。
按项核对办理要求
-/
def check_a4ac14d3c07d_4 : Rule :=
  ⟨"下列事项应当提请省人大常委会审议，并由省人大常委会作出相应的决议、决定：", .duty, ["保证宪法、法律、行政法规、全国人民代表大会及其常务委员会和省人民代表大会决议、决定在本行政区域内遵守和执行所采取的重大措施", "推进改革开放，落实党中央重大改革任务，落实省委重大发展战略、重大决策部署的重大措施", "本省国民经济和社会发展规划、计划及省级预算的调整方案、省级决算", "推进依法治省，加强社会主义民主与法治建设的重大决策和部署", "在对省人民政府、省监察委员会、省高级人民法院、省人民检察院和下一级人民代表大会及其常务委员会实施监督中需要作出决定的重大事项", "撤销省人民政府的不适当的决定和命令", "撤销下一级人民代表大会及其常务委员会的不适当的决议、决定", "省人民代表大会授权省人大常委会审议决定的重大事项", "法律、法规规定或者省人大常委会认为需要作出决定的其他事项"]⟩
theorem rule_a4ac14d3c07d_4 (i : Nat) (e : Evidence) :
    review check_a4ac14d3c07d_4 i e = positive check_a4ac14d3c07d_4.mode ↔
    e.scope check_a4ac14d3c07d_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a4ac14d3c07d_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a4ac14d3c07d_4 i e
example : tests check_a4ac14d3c07d_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十八条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）省人民政府关于国有资产管理情况的报告；（五）常务委员会执法检查组提出的执法检查报告；（六）关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（七）关于省人民代表大会代表建议、批评和意见办理情况的报告；（八）关于备案审查工作情况的报告；（九）其他报告。
按项核对审议与决定事项
-/
def check_8e9648ee3ad4_28 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于国有资产管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "关于省人民代表大会代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_8e9648ee3ad4_28 (i : Nat) (e : Evidence) :
    review check_8e9648ee3ad4_28 i e = positive check_8e9648ee3ad4_28.mode ↔
    e.scope check_8e9648ee3ad4_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8e9648ee3ad4_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8e9648ee3ad4_28 i e
example : tests check_8e9648ee3ad4_28 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第六条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，完成下列准备工作：（一）决定会议召开的日期、地点；（二）提出会议议程草案；（三）提出主席团和秘书长名单草案；（四）决定列席会议人员名单；（五）会议的其他准备事项。
按项核对列明工作
-/
def check_98c09cfc92aa_6 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，完成下列准备工作：", .task, ["决定会议召开的日期、地点", "提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_98c09cfc92aa_6 (i : Nat) (e : Evidence) :
    review check_98c09cfc92aa_6 i e = positive check_98c09cfc92aa_6.mode ↔
    e.scope check_98c09cfc92aa_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98c09cfc92aa_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_98c09cfc92aa_6 i e
example : tests check_98c09cfc92aa_6 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第十六条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_98c09cfc92aa_16 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_98c09cfc92aa_16 (i : Nat) (e : Evidence) :
    review check_98c09cfc92aa_16 i e = positive check_98c09cfc92aa_16.mode ↔
    e.scope check_98c09cfc92aa_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98c09cfc92aa_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_98c09cfc92aa_16 i e
example : tests check_98c09cfc92aa_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十七条（节选）　人民调解委员会不得受理调解下列纠纷：（一）法律、法规规定只能由专门机关管辖处理的；（二）国家机关、仲裁机构已经处理或者受理，且未委托人民调解委员会进行调解或者邀请人民调解委员会协助调解的。
按项核对明列禁止
-/
def check_b073536c1d8f_27 : Rule :=
  ⟨"人民调解委员会不得受理调解下列纠纷：", .ban, ["法律、法规规定只能由专门机关管辖处理的", "国家机关、仲裁机构已经处理或者受理，且未委托人民调解委员会进行调解或者邀请人民调解委员会协助调解的"]⟩
theorem rule_b073536c1d8f_27 (i : Nat) (e : Evidence) :
    review check_b073536c1d8f_27 i e = positive check_b073536c1d8f_27.mode ↔
    e.scope check_b073536c1d8f_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b073536c1d8f_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b073536c1d8f_27 i e
example : tests check_b073536c1d8f_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第四十四条（节选）　调解协议不得有下列内容：（一）违反法律、行政法规强制性规定的；（二）侵害国家利益、社会公共利益或者他人合法权益的；（三）违背社会公序良俗的。
按项核对明列禁止
-/
def check_b073536c1d8f_44 : Rule :=
  ⟨"调解协议不得有下列内容：", .ban, ["违反法律、行政法规强制性规定的", "侵害国家利益、社会公共利益或者他人合法权益的", "违背社会公序良俗的"]⟩
theorem rule_b073536c1d8f_44 (i : Nat) (e : Evidence) :
    review check_b073536c1d8f_44 i e = positive check_b073536c1d8f_44.mode ↔
    e.scope check_b073536c1d8f_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b073536c1d8f_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b073536c1d8f_44 i e
example : tests check_b073536c1d8f_44 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第四十六条（节选）　当事人之间就调解协议的履行或者调解协议的内容发生争议的，人民调解委员会应当按照下列情形分别处理：（一）当事人无正当理由不履行调解协议的，应当督促其履行；（二）当事人就调解协议内容发生争议的，在征得双方当事人同意后，可以经再次调解变更原调解协议或者达成新的调解协议；（三）经督促或者再次调解仍不能解决争议的，应当告知当事人可以通过其他法定途径处理。
按项核对办理要求
-/
def check_b073536c1d8f_46 : Rule :=
  ⟨"当事人之间就调解协议的履行或者调解协议的内容发生争议的，人民调解委员会应当按照下列情形分别处理：", .duty, ["当事人无正当理由不履行调解协议的，应当督促其履行", "当事人就调解协议内容发生争议的，在征得双方当事人同意后，可以经再次调解变更原调解协议或者达成新的调解协议", "经督促或者再次调解仍不能解决争议的，应当告知当事人可以通过其他法定途径处理"]⟩
theorem rule_b073536c1d8f_46 (i : Nat) (e : Evidence) :
    review check_b073536c1d8f_46 i e = positive check_b073536c1d8f_46.mode ↔
    e.scope check_b073536c1d8f_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b073536c1d8f_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b073536c1d8f_46 i e
example : tests check_b073536c1d8f_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第五十二条（节选）　基层人民法院可以通过以下方式指导人民调解委员会的调解业务：（一）通过司法确认等审判活动对人民调解工作进行指导，提出意见和建议；（二）协助司法行政部门做好人民调解员培训工作；（三）组织人民调解员旁听审判活动和参与庭审前的辅助性工作；（四）其他对人民调解工作的业务指导方式。
按项核对可选方式
-/
def check_b073536c1d8f_52 : Rule :=
  ⟨"基层人民法院可以通过以下方式指导人民调解委员会的调解业务：", .option, ["通过司法确认等审判活动对人民调解工作进行指导，提出意见和建议", "协助司法行政部门做好人民调解员培训工作", "组织人民调解员旁听审判活动和参与庭审前的辅助性工作", "其他对人民调解工作的业务指导方式"]⟩
theorem rule_b073536c1d8f_52 (i : Nat) (e : Evidence) :
    review check_b073536c1d8f_52 i e = positive check_b073536c1d8f_52.mode ↔
    e.scope check_b073536c1d8f_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b073536c1d8f_52 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b073536c1d8f_52 i e
example : tests check_b073536c1d8f_52 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第八条（节选）　集体合同包括以下内容：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）劳动安全与卫生；（五）保险福利；（六）职业技能培训；（七）女职工和未成年工的特殊保护；（八）合同的期限；（九）变更、解除、终止集体合同的程序；（十）双方履行集体合同的权利和义务；（十一）违约责任；（十二）履行集体合同发生争议时协商处理的约定；（十三）双方约定的其他事项。
按项核对列明范围
-/
def check_6b718a41a3f5_8 : Rule :=
  ⟨"集体合同包括以下内容：", .includeItem, ["劳动报酬", "工作时间", "休息休假", "劳动安全与卫生", "保险福利", "职业技能培训", "女职工和未成年工的特殊保护", "合同的期限", "变更、解除、终止集体合同的程序", "双方履行集体合同的权利和义务", "违约责任", "履行集体合同发生争议时协商处理的约定", "双方约定的其他事项"]⟩
theorem rule_6b718a41a3f5_8 (i : Nat) (e : Evidence) :
    review check_6b718a41a3f5_8 i e = positive check_6b718a41a3f5_8.mode ↔
    e.scope check_6b718a41a3f5_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b718a41a3f5_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6b718a41a3f5_8 i e
example : tests check_6b718a41a3f5_8 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十七条（节选）　供销合作社及所属单位直接负责的主管人员和其他直接责任人员不得有下列损害社有资产的行为：(一)违法或者违反章程规定从事经营管理活动；(二)利用企业改制等转移、隐匿、侵占社有资产，非法改变社有资产产权属性和份额；(三)利用身份便利，以个人名义从事与所在供销合作社或者所属单位形成恶性竞争的主体业务，损害所在供销合作社或者所属单位经营网络、资产权益和其他经济利益；(四)其他违反法律、法规和章程的行为。
按项核对明列禁止
-/
def check_8cb4a4378733_17 : Rule :=
  ⟨"供销合作社及所属单位直接负责的主管人员和其他直接责任人员不得有下列损害社有资产的行为：", .ban, ["违法或者违反章程规定从事经营管理活动", "利用企业改制等转移、隐匿、侵占社有资产，非法改变社有资产产权属性和份额", "利用身份便利，以个人名义从事与所在供销合作社或者所属单位形成恶性竞争的主体业务，损害所在供销合作社或者所属单位经营网络、资产权益和其他经济利益", "其他违反法律、法规和章程的行为"]⟩
theorem rule_8cb4a4378733_17 (i : Nat) (e : Evidence) :
    review check_8cb4a4378733_17 i e = positive check_8cb4a4378733_17.mode ↔
    e.scope check_8cb4a4378733_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cb4a4378733_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8cb4a4378733_17 i e
example : tests check_8cb4a4378733_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第十三条（节选）　财政资金设立的研究开发机构、高等院校应当履行以下职责，促进本单位科技成果转化：（一）完善科技成果转化协议定价公开、重大事项集体决策等管理制度；（二）加强对科技成果转化的管理、组织和协调，促进科技成果转化机构和队伍建设；（三）支持本单位人员转化科技成果；（四）保障职务科技成果完成人和转化人获得奖励和报酬；（五）依法向有关部门提交科技成果转化年度报告；（六）法律、法规规定的其他义务。
按项核对明列职责
-/
def check_cbe903034ad2_13 : Rule :=
  ⟨"财政资金设立的研究开发机构、高等院校应当履行以下职责，促进本单位科技成果转化：", .role, ["完善科技成果转化协议定价公开、重大事项集体决策等管理制度", "加强对科技成果转化的管理、组织和协调，促进科技成果转化机构和队伍建设", "支持本单位人员转化科技成果", "保障职务科技成果完成人和转化人获得奖励和报酬", "依法向有关部门提交科技成果转化年度报告", "法律、法规规定的其他义务"]⟩
theorem rule_cbe903034ad2_13 (i : Nat) (e : Evidence) :
    review check_cbe903034ad2_13 i e = positive check_cbe903034ad2_13.mode ↔
    e.scope check_cbe903034ad2_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbe903034ad2_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cbe903034ad2_13 i e
example : tests check_cbe903034ad2_13 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第五条（节选）　县级以上有关部门按照下列规定，履行公共文化服务保障职责：（一）文化和旅游主管部门负责公共文化事业发展，推进公共文化服务体系建设，实施文化惠民工程，统筹推进基本公共文化服务标准化、均等化等工作；（二）新闻出版主管部门负责组织、指导全民阅读和农家书屋后续管理等工作；（三）广播电视主管部门负责指导、推进广播电视公共文化服务标准化、均等化，组织、协调实施公益工程、公益活动等工作；（四）体育主管部门负责推动公共体育服务体系建设，指导公共体育设施建设，体育设施监督和管理等工作；（五）其他部门在各自职责范围内负责公共文化服务相关工作。
按项核对办理规定
-/
def check_9e8339ab0789_5 : Rule :=
  ⟨"县级以上有关部门按照下列规定，履行公共文化服务保障职责：", .standard, ["文化和旅游主管部门负责公共文化事业发展，推进公共文化服务体系建设，实施文化惠民工程，统筹推进基本公共文化服务标准化、均等化等工作", "新闻出版主管部门负责组织、指导全民阅读和农家书屋后续管理等工作", "广播电视主管部门负责指导、推进广播电视公共文化服务标准化、均等化，组织、协调实施公益工程、公益活动等工作", "体育主管部门负责推动公共体育服务体系建设，指导公共体育设施建设，体育设施监督和管理等工作", "其他部门在各自职责范围内负责公共文化服务相关工作"]⟩
theorem rule_9e8339ab0789_5 (i : Nat) (e : Evidence) :
    review check_9e8339ab0789_5 i e = positive check_9e8339ab0789_5.mode ↔
    e.scope check_9e8339ab0789_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e8339ab0789_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e8339ab0789_5 i e
example : tests check_9e8339ab0789_5 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第六条（节选）　当事人可以申请公证机构证明下列法律行为：（一）合同（契约）、协议的设立、变更和终止；（二）委托、担保、赠与、遗嘱的设立、变更和撤销；（三）财产的分割、转让、继承和放弃财产权的声明；（四）收养关系的成立和解除，认领亲子女；（五）有价证券的发行、上市、转让；（六）商标、专利、专有技术等知识产权的归属、使用许可及转让；（七）拍卖、招标投标、考试、评奖、竞赛等竞争行为；（八）其他民事法律行为的设立、变更和终止。
按项核对可选方式
-/
def check_a9b8c7ab3dbf_6 : Rule :=
  ⟨"当事人可以申请公证机构证明下列法律行为：", .option, ["合同（契约）、协议的设立、变更和终止", "委托、担保、赠与、遗嘱的设立、变更和撤销", "财产的分割、转让、继承和放弃财产权的声明", "收养关系的成立和解除，认领亲子女", "有价证券的发行、上市、转让", "商标、专利、专有技术等知识产权的归属、使用许可及转让", "拍卖、招标投标、考试、评奖、竞赛等竞争行为", "其他民事法律行为的设立、变更和终止"]⟩
theorem rule_a9b8c7ab3dbf_6 (i : Nat) (e : Evidence) :
    review check_a9b8c7ab3dbf_6 i e = positive check_a9b8c7ab3dbf_6.mode ↔
    e.scope check_a9b8c7ab3dbf_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9b8c7ab3dbf_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9b8c7ab3dbf_6 i e
example : tests check_a9b8c7ab3dbf_6 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第八条（节选）　下列法律行为、有法律意义的事实和文书，一方当事人要求办理公证的，公证机构应当办理：（一）城镇国有土地使用权出让的拍卖、招标，集体所有的土地使用权转让，土地、山林等承包合同；（二）农村经济组织之间、农村经济组织与其他经济组织签订的合同；（三）商品房预售合同及分期付款协议，私有房屋的代管；（四）公司章程，合伙协议；（五）企业的兼并、联营、租赁、拍卖及产权转让合同；（六）城镇房屋拆迁中的补偿、安置协议；（七）股票及其他有价证券的继承、赠与；（八）票据拒付；（九）国有、集体资产的清点、评估结果，产品的抽样及检测结果；（十）授权办理专利登记、商标注册委托书，技术转让合同，专利、商标使用许可及转让合同；（十一）涉及商标、专利侵权行为的证据保全；（十二）其他法律行为、有法律意义的事实和文书。
按项核对办理要求
-/
def check_a9b8c7ab3dbf_8 : Rule :=
  ⟨"下列法律行为、有法律意义的事实和文书，一方当事人要求办理公证的，公证机构应当办理：", .duty, ["城镇国有土地使用权出让的拍卖、招标，集体所有的土地使用权转让，土地、山林等承包合同", "农村经济组织之间、农村经济组织与其他经济组织签订的合同", "商品房预售合同及分期付款协议，私有房屋的代管", "公司章程，合伙协议", "企业的兼并、联营、租赁、拍卖及产权转让合同", "城镇房屋拆迁中的补偿、安置协议", "股票及其他有价证券的继承、赠与", "票据拒付", "国有、集体资产的清点、评估结果，产品的抽样及检测结果", "授权办理专利登记、商标注册委托书，技术转让合同，专利、商标使用许可及转让合同", "涉及商标、专利侵权行为的证据保全", "其他法律行为、有法律意义的事实和文书"]⟩
theorem rule_a9b8c7ab3dbf_8 (i : Nat) (e : Evidence) :
    review check_a9b8c7ab3dbf_8 i e = positive check_a9b8c7ab3dbf_8.mode ↔
    e.scope check_a9b8c7ab3dbf_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9b8c7ab3dbf_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9b8c7ab3dbf_8 i e
example : tests check_a9b8c7ab3dbf_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十八条（节选）　符合下列条件的公证申请，公证机构应当予以受理：（一）申请人与该公证事项有利害关系；（二）当事人对该公证事项无争议；（三）该公证事项属于公证业务范围；（四）该公证事项属于本公证机构管辖。
按项核对办理要求
-/
def check_a9b8c7ab3dbf_18 : Rule :=
  ⟨"符合下列条件的公证申请，公证机构应当予以受理：", .duty, ["申请人与该公证事项有利害关系", "当事人对该公证事项无争议", "该公证事项属于公证业务范围", "该公证事项属于本公证机构管辖"]⟩
theorem rule_a9b8c7ab3dbf_18 (i : Nat) (e : Evidence) :
    review check_a9b8c7ab3dbf_18 i e = positive check_a9b8c7ab3dbf_18.mode ↔
    e.scope check_a9b8c7ab3dbf_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9b8c7ab3dbf_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9b8c7ab3dbf_18 i e
example : tests check_a9b8c7ab3dbf_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第十条（节选）　省人民政府农业农村主管部门应当建立农作物种质资源库（圃），并根据需要建立农作物种质资源保护区、种质资源保护地，确定种质资源保护单位，重点保护下列种质资源：（一）列入国家和省重点保护名录的农作物天然种质资源；（二）珍稀、濒危和本省特有的农作物种质资源；（三）具有特色优势或者特殊价值的农作物种质资源；（四）其他需要保护的农作物种质资源。
按项核对办理要求
-/
def check_b2202d0dd9e2_10 : Rule :=
  ⟨"省人民政府农业农村主管部门应当建立农作物种质资源库（圃），并根据需要建立农作物种质资源保护区、种质资源保护地，确定种质资源保护单位，重点保护下列种质资源：", .duty, ["列入国家和省重点保护名录的农作物天然种质资源", "珍稀、濒危和本省特有的农作物种质资源", "具有特色优势或者特殊价值的农作物种质资源", "其他需要保护的农作物种质资源"]⟩
theorem rule_b2202d0dd9e2_10 (i : Nat) (e : Evidence) :
    review check_b2202d0dd9e2_10 i e = positive check_b2202d0dd9e2_10.mode ↔
    e.scope check_b2202d0dd9e2_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2202d0dd9e2_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b2202d0dd9e2_10 i e
example : tests check_b2202d0dd9e2_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第十七条（节选）　下列事项必须经集体经济组织成员或者村民讨论决定：（一）集体经济组织年度财务预算、决算；（二）集体资产经营方式的确定和变更；（三）重要固定资产购置和重大项目投资；（四）年度收益分配方案；（五）集体经济组织合并、分立、解散及合并、分立、解散时集体资产的处置；（六）其他重大事项。
按项核对办理要求
-/
def check_32375b969118_17 : Rule :=
  ⟨"下列事项必须经集体经济组织成员或者村民讨论决定：", .duty, ["集体经济组织年度财务预算、决算", "集体资产经营方式的确定和变更", "重要固定资产购置和重大项目投资", "年度收益分配方案", "集体经济组织合并、分立、解散及合并、分立、解散时集体资产的处置", "其他重大事项"]⟩
theorem rule_32375b969118_17 (i : Nat) (e : Evidence) :
    review check_32375b969118_17 i e = positive check_32375b969118_17.mode ↔
    e.scope check_32375b969118_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32375b969118_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32375b969118_17 i e
example : tests check_32375b969118_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第九条（节选）　经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：（一）擅自使用与他人有一定影响的商品名称、包装、装潢等相同或者近似的标识；（二）擅自使用他人有一定影响的名称（包括简称、字号等）、姓名（包括笔名、艺名、网名、译名等）；（三）擅自使用他人有一定影响的域名主体部分、网站名称、网店名称、网页、新媒体账号名称、节目栏目名称、应用程序名称或者图标等；（四）其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为。
按项核对明列禁止
-/
def check_023d3308a771_9 : Rule :=
  ⟨"经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：", .ban, ["擅自使用与他人有一定影响的商品名称、包装、装潢等相同或者近似的标识", "擅自使用他人有一定影响的名称（包括简称、字号等）、姓名（包括笔名、艺名、网名、译名等）", "擅自使用他人有一定影响的域名主体部分、网站名称、网店名称、网页、新媒体账号名称、节目栏目名称、应用程序名称或者图标等", "其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为"]⟩
theorem rule_023d3308a771_9 (i : Nat) (e : Evidence) :
    review check_023d3308a771_9 i e = positive check_023d3308a771_9.mode ↔
    e.scope check_023d3308a771_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_023d3308a771_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_023d3308a771_9 i e
example : tests check_023d3308a771_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十条（节选）　经营者不得采用给予财物或者其他手段贿赂下列单位或者个人，以谋取交易机会或者竞争优势：（一）交易相对方的工作人员；（二）受交易相对方委托办理相关事务的单位或者个人；（三）利用职权或者影响力影响交易的单位或者个人。
按项核对明列禁止
-/
def check_023d3308a771_10 : Rule :=
  ⟨"经营者不得采用给予财物或者其他手段贿赂下列单位或者个人，以谋取交易机会或者竞争优势：", .ban, ["交易相对方的工作人员", "受交易相对方委托办理相关事务的单位或者个人", "利用职权或者影响力影响交易的单位或者个人"]⟩
theorem rule_023d3308a771_10 (i : Nat) (e : Evidence) :
    review check_023d3308a771_10 i e = positive check_023d3308a771_10.mode ↔
    e.scope check_023d3308a771_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_023d3308a771_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_023d3308a771_10 i e
example : tests check_023d3308a771_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第十七条（节选）　在古茶树保护范围内从事下列活动的，应当依法办理相关手续，并采取有效保护措施，避免古茶树受到损害：（一）新建、改建、扩建建（构）筑物；（二）开发建设旅游项目；（三）采矿、探矿；（四）开展科学研究、考察、教学实习、影视拍摄。
按项核对办理要求
-/
def check_6ef9cc845d8f_17 : Rule :=
  ⟨"在古茶树保护范围内从事下列活动的，应当依法办理相关手续，并采取有效保护措施，避免古茶树受到损害：", .duty, ["新建、改建、扩建建（构）筑物", "开发建设旅游项目", "采矿、探矿", "开展科学研究、考察、教学实习、影视拍摄"]⟩
theorem rule_6ef9cc845d8f_17 (i : Nat) (e : Evidence) :
    review check_6ef9cc845d8f_17 i e = positive check_6ef9cc845d8f_17.mode ↔
    e.scope check_6ef9cc845d8f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ef9cc845d8f_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ef9cc845d8f_17 i e
example : tests check_6ef9cc845d8f_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第二十四条（节选）　鼓励和支持下列行为：（一）投资建设古茶树保护和开发利用的企业、专业合作社、家庭农（林）场；（二）投资繁育古茶树种质资源，建立适度规模资源保育基地；（三）合理开发古茶树资源，多茶类生产，延伸产业链；（四）开展古茶树利用交流合作，挖掘古茶树历史文化，开发古茶树文化产品、旅游产品；（五）开发拥有自主知识产权的古茶树产品品牌，开展地理标志产品保护，注册地理标志证明商标。
按项核对政策支持
-/
def check_6ef9cc845d8f_24 : Rule :=
  ⟨"鼓励和支持下列行为：", .support, ["投资建设古茶树保护和开发利用的企业、专业合作社、家庭农（林）场", "投资繁育古茶树种质资源，建立适度规模资源保育基地", "合理开发古茶树资源，多茶类生产，延伸产业链", "开展古茶树利用交流合作，挖掘古茶树历史文化，开发古茶树文化产品、旅游产品", "开发拥有自主知识产权的古茶树产品品牌，开展地理标志产品保护，注册地理标志证明商标"]⟩
theorem rule_6ef9cc845d8f_24 (i : Nat) (e : Evidence) :
    review check_6ef9cc845d8f_24 i e = positive check_6ef9cc845d8f_24.mode ↔
    e.scope check_6ef9cc845d8f_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ef9cc845d8f_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ef9cc845d8f_24 i e
example : tests check_6ef9cc845d8f_24 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省人民政府、设区的市、自治州人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的行政规范性文件；（三）县级以上监察委员会制定的指导、规范监察工作的监察规范性文件；（四）县级以上人民法院、人民检察院依法制定的指导、规范审判、检察工作的司法规范性文件；（五）依法应当报送的其他规范性文件。
按项核对办理要求
-/
def check_934a29169caa_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省人民政府、设区的市、自治州人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的行政规范性文件", "县级以上监察委员会制定的指导、规范监察工作的监察规范性文件", "县级以上人民法院、人民检察院依法制定的指导、规范审判、检察工作的司法规范性文件", "依法应当报送的其他规范性文件"]⟩
theorem rule_934a29169caa_9 (i : Nat) (e : Evidence) :
    review check_934a29169caa_9 i e = positive check_934a29169caa_9.mode ↔
    e.scope check_934a29169caa_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_934a29169caa_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_934a29169caa_9 i e
example : tests check_934a29169caa_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市、自治州、县级人民代表大会及其常务委员会作出的决议、决定等规范性文件；（二）设区的市、自治州人民政府制定的规章；（三）乡镇人民代表大会作出的决议、决定等规范性文件；（四）依法应当报送的其他规范性文件。
按项核对办理要求
-/
def check_934a29169caa_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市、自治州、县级人民代表大会及其常务委员会作出的决议、决定等规范性文件", "设区的市、自治州人民政府制定的规章", "乡镇人民代表大会作出的决议、决定等规范性文件", "依法应当报送的其他规范性文件"]⟩
theorem rule_934a29169caa_10 (i : Nat) (e : Evidence) :
    review check_934a29169caa_10 i e = positive check_934a29169caa_10.mode ↔
    e.scope check_934a29169caa_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_934a29169caa_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_934a29169caa_10 i e
example : tests check_934a29169caa_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第二十五条（节选）　县级以上人民代表大会常务委员会可以对下列规范性文件进行专项审查：（一）涉及党中央决策部署、重大改革和政策调整，人民群众切身利益和社会普遍关注的重大问题的；（二）涉及重要法律、法规实施的；（三）上级、本级人民代表大会及其常务委员会的决议、决定和本级人民代表大会常务委员会的监督工作计划要求进行专项审查的；（四）在开展主动审查、依申请审查、移送审查过程中发现可能存在共性问题的；（五）其他需要进行专项审查的。
按项核对可选方式
-/
def check_934a29169caa_25 : Rule :=
  ⟨"县级以上人民代表大会常务委员会可以对下列规范性文件进行专项审查：", .option, ["涉及党中央决策部署、重大改革和政策调整，人民群众切身利益和社会普遍关注的重大问题的", "涉及重要法律、法规实施的", "上级、本级人民代表大会及其常务委员会的决议、决定和本级人民代表大会常务委员会的监督工作计划要求进行专项审查的", "在开展主动审查、依申请审查、移送审查过程中发现可能存在共性问题的", "其他需要进行专项审查的"]⟩
theorem rule_934a29169caa_25 (i : Nat) (e : Evidence) :
    review check_934a29169caa_25 i e = positive check_934a29169caa_25.mode ↔
    e.scope check_934a29169caa_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_934a29169caa_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_934a29169caa_25 i e
example : tests check_934a29169caa_25 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第七条（节选）　市场监管部门应当在职责范围内向社会提供下列信息查询服务：（一）工商登记注册基本情况；（二）合同示范文本；（三）动产抵押及股权质押登记情况。
按项核对办理要求
-/
def check_a9fce0a19e17_7 : Rule :=
  ⟨"市场监管部门应当在职责范围内向社会提供下列信息查询服务：", .duty, ["工商登记注册基本情况", "合同示范文本", "动产抵押及股权质押登记情况"]⟩
theorem rule_a9fce0a19e17_7 (i : Nat) (e : Evidence) :
    review check_a9fce0a19e17_7 i e = positive check_a9fce0a19e17_7.mode ↔
    e.scope check_a9fce0a19e17_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9fce0a19e17_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9fce0a19e17_7 i e
example : tests check_a9fce0a19e17_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第九条（节选）　任何单位和个人在订立、履行合同过程中，有下列危害国家利益、社会公共利益行为的，市场监管部门和其他有关主管部门应当在各自职责范围内依法予以查处：（一）以贿赂、欺诈、胁迫手段侵占国有资产的；（二）恶意串通侵占国有资产的；（三）以低价折股、转让等方式侵占国有资产的；（四）损害公共财物、污染环境、破坏生态的；（五）非法销售国家专营、特许经营的商品和服务的；（六）擅自变更或者解除国家任务规定的合同的；（七）买卖国家禁止流通物品的；（八）非法买卖国家限制流通物品的；（九）违法分包、发包、转包的；（十）其他利用合同危害国家利益、社会公共利益的行为。
按项核对办理要求
-/
def check_a9fce0a19e17_9 : Rule :=
  ⟨"任何单位和个人在订立、履行合同过程中，有下列危害国家利益、社会公共利益行为的，市场监管部门和其他有关主管部门应当在各自职责范围内依法予以查处：", .duty, ["以贿赂、欺诈、胁迫手段侵占国有资产的", "恶意串通侵占国有资产的", "以低价折股、转让等方式侵占国有资产的", "损害公共财物、污染环境、破坏生态的", "非法销售国家专营、特许经营的商品和服务的", "擅自变更或者解除国家任务规定的合同的", "买卖国家禁止流通物品的", "非法买卖国家限制流通物品的", "违法分包、发包、转包的", "其他利用合同危害国家利益、社会公共利益的行为"]⟩
theorem rule_a9fce0a19e17_9 (i : Nat) (e : Evidence) :
    review check_a9fce0a19e17_9 i e = positive check_a9fce0a19e17_9.mode ↔
    e.scope check_a9fce0a19e17_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9fce0a19e17_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9fce0a19e17_9 i e
example : tests check_a9fce0a19e17_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十条（节选）　任何单位和个人在订立、履行合同过程中，有下列损害对方当事人、第三人合法权益的行为，经受损害方申请，市场监管部门和其他有关行政主管部门应当在各自职责范围内依法予以查处：（一）伪造合同、非法转让合同的；（二）虚构标的、销售渠道，谎称包销、回收产品等订立合同的；（三）虚构合同主体，盗用、借用他人名义订立合同的；（四）故意交付部分货物（货款）骗取全部货款（货物），或者骗取货款（货物）但拒不交付货物（货款）的；（五）利用虚假广告和信息订立合同，骗取货款（货物）、定金、中介费、立项费、培训费、质量保证金等；（六）无正当理由中止履行合同，骗取定金、质量保证金、履约保证金、预付款、材料款等；（七）为合同当事人提供虚假担保；（八）无履约能力而与他人订立合同。
按项核对办理要求
-/
def check_a9fce0a19e17_10 : Rule :=
  ⟨"任何单位和个人在订立、履行合同过程中，有下列损害对方当事人、第三人合法权益的行为，经受损害方申请，市场监管部门和其他有关行政主管部门应当在各自职责范围内依法予以查处：", .duty, ["伪造合同、非法转让合同的", "虚构标的、销售渠道，谎称包销、回收产品等订立合同的", "虚构合同主体，盗用、借用他人名义订立合同的", "故意交付部分货物（货款）骗取全部货款（货物），或者骗取货款（货物）但拒不交付货物（货款）的", "利用虚假广告和信息订立合同，骗取货款（货物）、定金、中介费、立项费、培训费、质量保证金等", "无正当理由中止履行合同，骗取定金、质量保证金、履约保证金、预付款、材料款等", "为合同当事人提供虚假担保", "无履约能力而与他人订立合同"]⟩
theorem rule_a9fce0a19e17_10 (i : Nat) (e : Evidence) :
    review check_a9fce0a19e17_10 i e = positive check_a9fce0a19e17_10.mode ↔
    e.scope check_a9fce0a19e17_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9fce0a19e17_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9fce0a19e17_10 i e
example : tests check_a9fce0a19e17_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四条（节选）　省人民代表大会及其常务委员会就下列事项可以制定地方性法规：（一）为执行法律、行政法规的需要制定的；（二）法律、行政法规规定由地方制定的；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，根据需要先行制定的；（四）属于地方性事务需要制定的。
按项核对地方立法事项
-/
def check_3f94a88eb82f_4 : Rule :=
  ⟨"省人民代表大会及其常务委员会就下列事项可以制定地方性法规：", .legislation, ["为执行法律、行政法规的需要制定的", "法律、行政法规规定由地方制定的", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，根据需要先行制定的", "属于地方性事务需要制定的"]⟩
theorem rule_3f94a88eb82f_4 (i : Nat) (e : Evidence) :
    review check_3f94a88eb82f_4 i e = positive check_3f94a88eb82f_4.mode ↔
    e.scope check_3f94a88eb82f_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f94a88eb82f_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f94a88eb82f_4 i e
example : tests check_3f94a88eb82f_4 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十四条（节选）　建设项目依法应当核发选址意见书的，按照下列情形核发：（一）国家和省人民政府投资主管部门批准、核准的，由省人民政府城乡规划主管部门核发；（二）市、州人民政府和县级人民政府投资主管部门批准、核准的，由同级城乡规划主管部门核发选址意见书，但市辖区人民政府投资主管部门批准、核准的，由市人民政府城乡规划主管部门核发选址意见书。
按项核对办理要求
-/
def check_92bb440979f4_24 : Rule :=
  ⟨"建设项目依法应当核发选址意见书的，按照下列情形核发：", .duty, ["国家和省人民政府投资主管部门批准、核准的，由省人民政府城乡规划主管部门核发", "市、州人民政府和县级人民政府投资主管部门批准、核准的，由同级城乡规划主管部门核发选址意见书，但市辖区人民政府投资主管部门批准、核准的，由市人民政府城乡规划主管部门核发选址意见书"]⟩
theorem rule_92bb440979f4_24 (i : Nat) (e : Evidence) :
    review check_92bb440979f4_24 i e = positive check_92bb440979f4_24.mode ↔
    e.scope check_92bb440979f4_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92bb440979f4_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_92bb440979f4_24 i e
example : tests check_92bb440979f4_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第八条（节选）　下列耕地应当划入基本农田保护区，严格管理：（一）县级以上人民政府批准确定的粮、油、烟生产基地内的耕地；（二）蔬菜生产基地；（三）高产、稳产田土和有良好的水利与水土保持设施的耕地以及经过治理、改造和正在实施改造的中低产田土；（四）农业科研、教学试验田土；（五）良种繁育基地。
按项核对办理要求
-/
def check_a5f4787c5811_8 : Rule :=
  ⟨"下列耕地应当划入基本农田保护区，严格管理：", .duty, ["县级以上人民政府批准确定的粮、油、烟生产基地内的耕地", "蔬菜生产基地", "高产、稳产田土和有良好的水利与水土保持设施的耕地以及经过治理、改造和正在实施改造的中低产田土", "农业科研、教学试验田土", "良种繁育基地"]⟩
theorem rule_a5f4787c5811_8 (i : Nat) (e : Evidence) :
    review check_a5f4787c5811_8 i e = positive check_a5f4787c5811_8.mode ↔
    e.scope check_a5f4787c5811_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5f4787c5811_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a5f4787c5811_8 i e
example : tests check_a5f4787c5811_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三十四条（节选）　下列建设工程应当实行监理：（一）国家和省的重点建设工程；（二）大中型公用事业工程；（三）成片开发建设的住宅小区工程；（四）利用外国政府或者国际组织贷款、援助资金的工程；（五）国家规定必须实行监理的其他工程。
按项核对办理要求
-/
def check_314e16b7b217_34 : Rule :=
  ⟨"下列建设工程应当实行监理：", .duty, ["国家和省的重点建设工程", "大中型公用事业工程", "成片开发建设的住宅小区工程", "利用外国政府或者国际组织贷款、援助资金的工程", "国家规定必须实行监理的其他工程"]⟩
theorem rule_314e16b7b217_34 (i : Nat) (e : Evidence) :
    review check_314e16b7b217_34 i e = positive check_314e16b7b217_34.mode ↔
    e.scope check_314e16b7b217_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_314e16b7b217_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_314e16b7b217_34 i e
example : tests check_314e16b7b217_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二十四条（节选）　鼓励在开发区投资兴办下列项目：（一）与省和国内重点发展的新兴产业或者新产品有关的；（二）对省和国内现有企业技术改造或者产品更新换代效果显著的；（三）生产工艺和制造技术是行业内领先的；（四）对省和国内某行业、某种产品赶上世界先进水平起重要作用的。
按项核对政策支持
-/
def check_0a3fa4418af9_24 : Rule :=
  ⟨"鼓励在开发区投资兴办下列项目：", .support, ["与省和国内重点发展的新兴产业或者新产品有关的", "对省和国内现有企业技术改造或者产品更新换代效果显著的", "生产工艺和制造技术是行业内领先的", "对省和国内某行业、某种产品赶上世界先进水平起重要作用的"]⟩
theorem rule_0a3fa4418af9_24 (i : Nat) (e : Evidence) :
    review check_0a3fa4418af9_24 i e = positive check_0a3fa4418af9_24.mode ↔
    e.scope check_0a3fa4418af9_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a3fa4418af9_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0a3fa4418af9_24 i e
example : tests check_0a3fa4418af9_24 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二十六条（节选）　禁止在开发区兴办下列项目：（一）采用国家和省明令淘汰的落后工艺技术、装备的;（二）生产国家和省明令淘汰产品的；（三）国家和省禁止的其他项目。
按项核对明列禁止
-/
def check_0a3fa4418af9_26 : Rule :=
  ⟨"禁止在开发区兴办下列项目：", .ban, ["采用国家和省明令淘汰的落后工艺技术、装备的", "生产国家和省明令淘汰产品的", "国家和省禁止的其他项目"]⟩
theorem rule_0a3fa4418af9_26 (i : Nat) (e : Evidence) :
    review check_0a3fa4418af9_26 i e = positive check_0a3fa4418af9_26.mode ↔
    e.scope check_0a3fa4418af9_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a3fa4418af9_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0a3fa4418af9_26 i e
example : tests check_0a3fa4418af9_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十八条（节选）　政务服务机构对申请人申请办理的政务服务事项,根据下列情形分别作出处理:（一）申请事项属于本机构办理,申请材料齐全、符合法定形式的,应当当场受理;（二）申请材料错误可以当场更正的,应当允许申请人当场更正，申请人更正后,应当当场受理;（三）申请材料不齐全或者不符合法定形式的,应当不予受理，并当场一次性书面告知申请人需要补正或者更正的材料,退还申请材料;（四）申请事项不属于本机构办理的,应当当场告知申请人不予受理,退还申请材料,并告知办理机构或者咨询渠道;（五）申请事项没有列入行政权力事项清单或者公共服务事项清单的,应当当场告知申请人不予受理,退还申请材料。
按项核对办理规定
-/
def check_8c04426c8c57_28 : Rule :=
  ⟨"政务服务机构对申请人申请办理的政务服务事项,根据下列情形分别作出处理:", .standard, ["申请事项属于本机构办理,申请材料齐全、符合法定形式的,应当当场受理", "申请材料错误可以当场更正的,应当允许申请人当场更正，申请人更正后,应当当场受理", "申请材料不齐全或者不符合法定形式的,应当不予受理，并当场一次性书面告知申请人需要补正或者更正的材料,退还申请材料", "申请事项不属于本机构办理的,应当当场告知申请人不予受理,退还申请材料,并告知办理机构或者咨询渠道", "申请事项没有列入行政权力事项清单或者公共服务事项清单的,应当当场告知申请人不予受理,退还申请材料"]⟩
theorem rule_8c04426c8c57_28 (i : Nat) (e : Evidence) :
    review check_8c04426c8c57_28 i e = positive check_8c04426c8c57_28.mode ↔
    e.scope check_8c04426c8c57_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c04426c8c57_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8c04426c8c57_28 i e
example : tests check_8c04426c8c57_28 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处、居民委员会、村民委员会应当采取下列措施，建设文明村镇：（一）组织开展新时代文明实践活动，加强农村精神文明建设，不断提高乡村社会文明程度；（二）加强基层自治组织建设，依法制定村规民约，提升自我教育、自我管理、自我服务能力；（三）完善水、电、路、通信和垃圾、污水处理等设施，开展村镇环境综合整治，保护村镇自然、历史、人文风貌；（四）开展文明乡风教育，推动移风易俗，治理陈规陋习；（五）培育弘扬新乡贤文化，妥善处理民间纠纷；（六）倡导邻里守望，为老年人、妇女、儿童、残疾人等提供帮助；（七）完善农村基本公共文化服务体系，传承和保护优秀民族民间文化，丰富农村群众文化生活；（八）加强村镇集市贸易管理，推动划行归市、路市分离、划点贸易。
按项核对办理要求
-/
def check_0b7bbd2bd614_36 : Rule :=
  ⟨"乡镇人民政府、街道办事处、居民委员会、村民委员会应当采取下列措施，建设文明村镇：", .duty, ["组织开展新时代文明实践活动，加强农村精神文明建设，不断提高乡村社会文明程度", "加强基层自治组织建设，依法制定村规民约，提升自我教育、自我管理、自我服务能力", "完善水、电、路、通信和垃圾、污水处理等设施，开展村镇环境综合整治，保护村镇自然、历史、人文风貌", "开展文明乡风教育，推动移风易俗，治理陈规陋习", "培育弘扬新乡贤文化，妥善处理民间纠纷", "倡导邻里守望，为老年人、妇女、儿童、残疾人等提供帮助", "完善农村基本公共文化服务体系，传承和保护优秀民族民间文化，丰富农村群众文化生活", "加强村镇集市贸易管理，推动划行归市、路市分离、划点贸易"]⟩
theorem rule_0b7bbd2bd614_36 (i : Nat) (e : Evidence) :
    review check_0b7bbd2bd614_36 i e = positive check_0b7bbd2bd614_36.mode ↔
    e.scope check_0b7bbd2bd614_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b7bbd2bd614_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b7bbd2bd614_36 i e
example : tests check_0b7bbd2bd614_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三十七条（节选）　国家机关、企业事业单位应当采取下列措施，加强文明单位建设：（一）完善单位规章制度，科学、民主、规范管理；（二）建设健康单位文化，教育职工遵纪守法、恪守职业道德、言行举止文明；（三）规范执法行为，公正文明执法，保障当事人合法权益；（四）规范经营行为，诚信守约，照章纳税；（五）规范服务行为，制定服务标准，公开服务承诺，优化服务内容和流程，优质高效文明服务。
按项核对办理要求
-/
def check_0b7bbd2bd614_37 : Rule :=
  ⟨"国家机关、企业事业单位应当采取下列措施，加强文明单位建设：", .duty, ["完善单位规章制度，科学、民主、规范管理", "建设健康单位文化，教育职工遵纪守法、恪守职业道德、言行举止文明", "规范执法行为，公正文明执法，保障当事人合法权益", "规范经营行为，诚信守约，照章纳税", "规范服务行为，制定服务标准，公开服务承诺，优化服务内容和流程，优质高效文明服务"]⟩
theorem rule_0b7bbd2bd614_37 (i : Nat) (e : Evidence) :
    review check_0b7bbd2bd614_37 i e = positive check_0b7bbd2bd614_37.mode ↔
    e.scope check_0b7bbd2bd614_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b7bbd2bd614_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b7bbd2bd614_37 i e
example : tests check_0b7bbd2bd614_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十二条（节选）　各级人民政府及有关部门应当科学规划，合理布局，建设完善下列设施：（一）道路、桥梁、公共交通工具、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）商场、超市、农贸市场、集市市场等生活设施；（五）公共厕所、垃圾存放清运、污水收集处理等环卫设施；（六）体育场（馆）、图书馆、影剧院等公共文化设施；（七）公园、广场等休闲娱乐设施；（八）行政区划、自然地理、居住小区、街道、楼宇、门牌等地名指位设施；（九）广告栏、宣传栏等广告宣传设施；（十）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_0b7bbd2bd614_42 : Rule :=
  ⟨"各级人民政府及有关部门应当科学规划，合理布局，建设完善下列设施：", .duty, ["道路、桥梁、公共交通工具、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍设施", "商场、超市、农贸市场、集市市场等生活设施", "公共厕所、垃圾存放清运、污水收集处理等环卫设施", "体育场（馆）、图书馆、影剧院等公共文化设施", "公园、广场等休闲娱乐设施", "行政区划、自然地理、居住小区、街道、楼宇、门牌等地名指位设施", "广告栏、宣传栏等广告宣传设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_0b7bbd2bd614_42 (i : Nat) (e : Evidence) :
    review check_0b7bbd2bd614_42 i e = positive check_0b7bbd2bd614_42.mode ↔
    e.scope check_0b7bbd2bd614_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b7bbd2bd614_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b7bbd2bd614_42 i e
example : tests check_0b7bbd2bd614_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第十一条（节选）　因科学研究等特殊情况需要采集或者采伐国家重点保护的天然林木种质资源，除国家林草种质资源库内林木种质资源采集、采伐报国家有关主管部门批准外，其余应当经省人民政府林业主管部门批准，并提交以下材料：（一）所有权人或者经营权人同意采集或者采伐意见；（二）项目批准文件；（三）用途说明；（四）采集或者采伐方案；（五）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_bf9b91065aed_11 : Rule :=
  ⟨"因科学研究等特殊情况需要采集或者采伐国家重点保护的天然林木种质资源，除国家林草种质资源库内林木种质资源采集、采伐报国家有关主管部门批准外，其余应当经省人民政府林业主管部门批准，并提交以下材料：", .duty, ["所有权人或者经营权人同意采集或者采伐意见", "项目批准文件", "用途说明", "采集或者采伐方案", "法律、法规规定的其他材料"]⟩
theorem rule_bf9b91065aed_11 (i : Nat) (e : Evidence) :
    review check_bf9b91065aed_11 i e = positive check_bf9b91065aed_11.mode ↔
    e.scope check_bf9b91065aed_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf9b91065aed_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bf9b91065aed_11 i e
example : tests check_bf9b91065aed_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第三十九条（节选）　县级以上人民政府应当根据生态建设和林业产业发展需要，结合林木种苗市场供需情况，建立种子基地或者保障性苗圃，用于保障以下林木种苗的供给：（一）国家战略储备林建设所需种苗；（二）珍稀、珍贵树种培育所需种苗；（三）良种种苗；（四）其他生态建设和产业发展急需的种苗。
按项核对办理要求
-/
def check_bf9b91065aed_39 : Rule :=
  ⟨"县级以上人民政府应当根据生态建设和林业产业发展需要，结合林木种苗市场供需情况，建立种子基地或者保障性苗圃，用于保障以下林木种苗的供给：", .duty, ["国家战略储备林建设所需种苗", "珍稀、珍贵树种培育所需种苗", "良种种苗", "其他生态建设和产业发展急需的种苗"]⟩
theorem rule_bf9b91065aed_39 (i : Nat) (e : Evidence) :
    review check_bf9b91065aed_39 i e = positive check_bf9b91065aed_39.mode ↔
    e.scope check_bf9b91065aed_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf9b91065aed_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bf9b91065aed_39 i e
example : tests check_bf9b91065aed_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第十四条（节选）　森林公园需要合并、变更隶属关系、改变地域范围的，申请人应当向县级人民政府林业行政主管部门提出申请并提交以下材料：(一)合并、变更合同或者协议；(二)地域范围调整的图纸。
按项核对办理要求
-/
def check_3449659e2555_14 : Rule :=
  ⟨"森林公园需要合并、变更隶属关系、改变地域范围的，申请人应当向县级人民政府林业行政主管部门提出申请并提交以下材料：", .duty, ["合并、变更合同或者协议", "地域范围调整的图纸"]⟩
theorem rule_3449659e2555_14 (i : Nat) (e : Evidence) :
    review check_3449659e2555_14 i e = positive check_3449659e2555_14.mode ↔
    e.scope check_3449659e2555_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3449659e2555_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3449659e2555_14 i e
example : tests check_3449659e2555_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第十六条（节选）　禁止在下列地区建造坟墓：（一）林地、耕地；（二）城市公园、风景名胜区、文物保护区和饮用水源保护区、水库周围及河流两岸、堤坝300米以内；（三）铁路、公路主干线两侧有碍观瞻的区域内。
按项核对明列禁止
-/
def check_d2ece5196b79_16 : Rule :=
  ⟨"禁止在下列地区建造坟墓：", .ban, ["林地、耕地", "城市公园、风景名胜区、文物保护区和饮用水源保护区、水库周围及河流两岸、堤坝300米以内", "铁路、公路主干线两侧有碍观瞻的区域内"]⟩
theorem rule_d2ece5196b79_16 (i : Nat) (e : Evidence) :
    review check_d2ece5196b79_16 i e = positive check_d2ece5196b79_16.mode ↔
    e.scope check_d2ece5196b79_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2ece5196b79_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d2ece5196b79_16 i e
example : tests check_d2ece5196b79_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第三十条（节选）　在机场的航站楼、停车站场、广场、空地及航空器活动区从事下列活动，应当征得机场管理机构同意，并办理相关手续：（一）散发广告、宣传品；（二）组织展览、问卷调查、咨询、文娱、体育等活动；（三）举办商业展销会、促销会及其他经营性活动；（四）开展募捐活动；（五）拍摄影视片；（六）其他应当由机场管理机构同意的活动。
按项核对办理要求
-/
def check_c16980c9bd82_30 : Rule :=
  ⟨"在机场的航站楼、停车站场、广场、空地及航空器活动区从事下列活动，应当征得机场管理机构同意，并办理相关手续：", .duty, ["散发广告、宣传品", "组织展览、问卷调查、咨询、文娱、体育等活动", "举办商业展销会、促销会及其他经营性活动", "开展募捐活动", "拍摄影视片", "其他应当由机场管理机构同意的活动"]⟩
theorem rule_c16980c9bd82_30 (i : Nat) (e : Evidence) :
    review check_c16980c9bd82_30 i e = positive check_c16980c9bd82_30.mode ↔
    e.scope check_c16980c9bd82_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c16980c9bd82_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c16980c9bd82_30 i e
example : tests check_c16980c9bd82_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十一条（节选）　加强金融管理部门协作配合，鼓励、引导银行业金融机构、地方金融组织做好下列工作，提高为民营经济组织提供金融服务的水平，提升金融服务可获得性和便利度：（一）注重对民营经济组织正常生产经营活动产生现金流量的审核，将民营经济组织实际生产经营情况、企业资信作为授信重要依据；（二）提供以应收账款、仓单、订单、股权、政府采购合同、收费权、碳排放权、碳汇收益权、知识产权、特许经营收益权、数据资产、存货、原材料、机器设备等为担保物的担保融资；（三）扩大民营经济组织信用贷款规模，发展免担保、免抵押信用贷款业务；（四）对市场前景好、经营诚信但暂时有困难的民营经济组织不停贷、压贷、抽贷、断贷，加大对发展重点产业的民营经济组织贷款支持力度；（五）落实无还本续贷政策，提高中长期贷款比例，根据民营经济组织需求合理确定流动资金贷款期限；（六）其他为民营经济组织提供融资便利的工作。
按项核对政策支持
-/
def check_8717252db81a_21 : Rule :=
  ⟨"加强金融管理部门协作配合，鼓励、引导银行业金融机构、地方金融组织做好下列工作，提高为民营经济组织提供金融服务的水平，提升金融服务可获得性和便利度：", .support, ["注重对民营经济组织正常生产经营活动产生现金流量的审核，将民营经济组织实际生产经营情况、企业资信作为授信重要依据", "提供以应收账款、仓单、订单、股权、政府采购合同、收费权、碳排放权、碳汇收益权、知识产权、特许经营收益权、数据资产、存货、原材料、机器设备等为担保物的担保融资", "扩大民营经济组织信用贷款规模，发展免担保、免抵押信用贷款业务", "对市场前景好、经营诚信但暂时有困难的民营经济组织不停贷、压贷、抽贷、断贷，加大对发展重点产业的民营经济组织贷款支持力度", "落实无还本续贷政策，提高中长期贷款比例，根据民营经济组织需求合理确定流动资金贷款期限", "其他为民营经济组织提供融资便利的工作"]⟩
theorem rule_8717252db81a_21 (i : Nat) (e : Evidence) :
    review check_8717252db81a_21 i e = positive check_8717252db81a_21.mode ↔
    e.scope check_8717252db81a_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8717252db81a_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8717252db81a_21 i e
example : tests check_8717252db81a_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第二十三条（节选）　护堤地范围按照下列规定划定：（一）一万亩以上农田的新建堤防，应当划定一至五米的护堤地；（二）一万亩以下农田的新建堤防或者现有堤防尚未划定护堤地的，由县级以上人民政府根据实际情况划定。
按项核对办理规定
-/
def check_e26f067e61cc_23 : Rule :=
  ⟨"护堤地范围按照下列规定划定：", .standard, ["一万亩以上农田的新建堤防，应当划定一至五米的护堤地", "一万亩以下农田的新建堤防或者现有堤防尚未划定护堤地的，由县级以上人民政府根据实际情况划定"]⟩
theorem rule_e26f067e61cc_23 (i : Nat) (e : Evidence) :
    review check_e26f067e61cc_23 i e = positive check_e26f067e61cc_23.mode ↔
    e.scope check_e26f067e61cc_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e26f067e61cc_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e26f067e61cc_23 i e
example : tests check_e26f067e61cc_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第三十条（节选）　物业管理区域内，幢、单元等特定范围内的业主，在不损害该特定范围之外其他业主合法权益的前提下，按照管理规约的约定可以共同决定下列事项：（一）对该范围内的共有部分进行维修、更新和改造；（二）就该范围内的共有部分筹集维修资金；（三）就该范围内的共有部分依法使用维修资金。
按项核对审议与决定事项
-/
def check_6294190bf7d2_30 : Rule :=
  ⟨"物业管理区域内，幢、单元等特定范围内的业主，在不损害该特定范围之外其他业主合法权益的前提下，按照管理规约的约定可以共同决定下列事项：", .agenda, ["对该范围内的共有部分进行维修、更新和改造", "就该范围内的共有部分筹集维修资金", "就该范围内的共有部分依法使用维修资金"]⟩
theorem rule_6294190bf7d2_30 (i : Nat) (e : Evidence) :
    review check_6294190bf7d2_30 i e = positive check_6294190bf7d2_30.mode ↔
    e.scope check_6294190bf7d2_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6294190bf7d2_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6294190bf7d2_30 i e
example : tests check_6294190bf7d2_30 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第五十四条（节选）　办理前期物业服务承接验收手续，建设单位应当按照规定向物业服务人移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图，绿化工程竣工图等竣工验收资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）建筑物、构筑物及其配套设施设备和相关场地清单；（五）物业管理必需的其他资料。
按项核对办理要求
-/
def check_6294190bf7d2_54 : Rule :=
  ⟨"办理前期物业服务承接验收手续，建设单位应当按照规定向物业服务人移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图，绿化工程竣工图等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "建筑物、构筑物及其配套设施设备和相关场地清单", "物业管理必需的其他资料"]⟩
theorem rule_6294190bf7d2_54 (i : Nat) (e : Evidence) :
    review check_6294190bf7d2_54 i e = positive check_6294190bf7d2_54.mode ↔
    e.scope check_6294190bf7d2_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6294190bf7d2_54 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6294190bf7d2_54 i e
example : tests check_6294190bf7d2_54 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四十条（节选）　县级以上人民政府应当建立生态文明建设目标责任制，目标责任制主要包括下列内容：（一）水资源管理控制指标；（二）节能和主要污染物排放总量约束性指标；（三）森林覆盖率、森林蓄积量、森林质量、林地保有量、湿地保有量、物种保护程度指标；（四）重大生态修复工程；（五）资源产出率、土地产出率指标；（六）环境基础设施以及防灾减灾体系建设；（七）生态文化建设指标；（八）可再生能源占一次能源消费比重；（九）中水回用、再生水、雨水等非饮用水水源利用指标；（十）城乡垃圾无害化处理率、城镇污水处理率、城市园林绿化率指标；（十一）其他经济社会发展的生态文明建设指标。
按项核对办理要求
-/
def check_7dcdcdea39ef_40 : Rule :=
  ⟨"县级以上人民政府应当建立生态文明建设目标责任制，目标责任制主要包括下列内容：", .duty, ["水资源管理控制指标", "节能和主要污染物排放总量约束性指标", "森林覆盖率、森林蓄积量、森林质量、林地保有量、湿地保有量、物种保护程度指标", "重大生态修复工程", "资源产出率、土地产出率指标", "环境基础设施以及防灾减灾体系建设", "生态文化建设指标", "可再生能源占一次能源消费比重", "中水回用、再生水、雨水等非饮用水水源利用指标", "城乡垃圾无害化处理率、城镇污水处理率、城市园林绿化率指标", "其他经济社会发展的生态文明建设指标"]⟩
theorem rule_7dcdcdea39ef_40 (i : Nat) (e : Evidence) :
    review check_7dcdcdea39ef_40 i e = positive check_7dcdcdea39ef_40.mode ↔
    e.scope check_7dcdcdea39ef_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7dcdcdea39ef_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7dcdcdea39ef_40 i e
example : tests check_7dcdcdea39ef_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三条（节选）　矛盾纠纷多元化解应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：（一）合法、自愿；（二）尊重公序良俗；（三）源头防控，预防为主，注重实质性解决矛盾纠纷；（四）公平、公正，便民、高效。
按项核对办理要求
-/
def check_5c30ecbae853_3 : Rule :=
  ⟨"矛盾纠纷多元化解应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：", .duty, ["合法、自愿", "尊重公序良俗", "源头防控，预防为主，注重实质性解决矛盾纠纷", "公平、公正，便民、高效"]⟩
theorem rule_5c30ecbae853_3 (i : Nat) (e : Evidence) :
    review check_5c30ecbae853_3 i e = positive check_5c30ecbae853_3.mode ↔
    e.scope check_5c30ecbae853_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c30ecbae853_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c30ecbae853_3 i e
example : tests check_5c30ecbae853_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十一条（节选）　有下列情形之一的，无需取得采矿权：（一）个人为生活自用采挖只能用作普通建筑材料的砂、石、黏土；（二）建设项目施工单位在批准的作业区域和建设工期内，因施工需要采挖只能用作普通建筑材料的砂、石、黏土；（三）国务院和国务院自然资源主管部门规定的其他情形。
按项核对择一事由
-/
def check_7d8b127ab40a_21 : Rule :=
  ⟨"有下列情形之一的，无需取得采矿权：", .trigger, ["个人为生活自用采挖只能用作普通建筑材料的砂、石、黏土", "建设项目施工单位在批准的作业区域和建设工期内，因施工需要采挖只能用作普通建筑材料的砂、石、黏土", "国务院和国务院自然资源主管部门规定的其他情形"]⟩
theorem rule_7d8b127ab40a_21 (i : Nat) (e : Evidence) :
    review check_7d8b127ab40a_21 i e = positive check_7d8b127ab40a_21.mode ↔
    e.scope check_7d8b127ab40a_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d8b127ab40a_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7d8b127ab40a_21 i e
example : tests check_7d8b127ab40a_21 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十三条（节选）　对被纳入严重失信主体名单的信用主体，国家机关、法律法规授权的具有管理公共事务职能的组织除按照本条例第三十二条规定予以惩戒外，还应当依照法律、法规的规定，采取下列惩戒措施：（一）实施市场或者行业禁入；（二）实施职业禁入或者从业限制；（三）限制获取相关任职资格；（四）限制出境；（五）限制申请财政性资金项目；（六）限制享受优惠政策和便利措施；（七）限制参加评先评优；（八）限制相关消费行为；（九）实施全国失信惩戒措施基础清单和法律、法规规定的其他惩戒措施。
按项核对办理要求
-/
def check_12718b360098_33 : Rule :=
  ⟨"对被纳入严重失信主体名单的信用主体，国家机关、法律法规授权的具有管理公共事务职能的组织除按照本条例第三十二条规定予以惩戒外，还应当依照法律、法规的规定，采取下列惩戒措施：", .duty, ["实施市场或者行业禁入", "实施职业禁入或者从业限制", "限制获取相关任职资格", "限制出境", "限制申请财政性资金项目", "限制享受优惠政策和便利措施", "限制参加评先评优", "限制相关消费行为", "实施全国失信惩戒措施基础清单和法律、法规规定的其他惩戒措施"]⟩
theorem rule_12718b360098_33 (i : Nat) (e : Evidence) :
    review check_12718b360098_33 i e = positive check_12718b360098_33.mode ↔
    e.scope check_12718b360098_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12718b360098_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_12718b360098_33 i e
example : tests check_12718b360098_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第二十三条（节选）　县级以上人民政府有关部门对外公布、提供和使用统计数据，按照以下规定执行：（一）有关部门开展统计调查取得的统计数据，按照该项统计调查制度的规定公布，同时需注明数据来源以及调查机构、调查范围、调查方法、指标含义等，并在公布前抄送同级人民政府统计机构；（二）有关部门拟公布与政府统计机构统计指标体系有交叉的统计数据，以及涉及某一方面或者某一行业的经济总量数据，应当与同级人民政府统计机构核对、确认后，方可对外公布、提供。
按项核对办理规定
-/
def check_5cb2b48239ab_23 : Rule :=
  ⟨"县级以上人民政府有关部门对外公布、提供和使用统计数据，按照以下规定执行：", .standard, ["有关部门开展统计调查取得的统计数据，按照该项统计调查制度的规定公布，同时需注明数据来源以及调查机构、调查范围、调查方法、指标含义等，并在公布前抄送同级人民政府统计机构", "有关部门拟公布与政府统计机构统计指标体系有交叉的统计数据，以及涉及某一方面或者某一行业的经济总量数据，应当与同级人民政府统计机构核对、确认后，方可对外公布、提供"]⟩
theorem rule_5cb2b48239ab_23 (i : Nat) (e : Evidence) :
    review check_5cb2b48239ab_23 i e = positive check_5cb2b48239ab_23.mode ↔
    e.scope check_5cb2b48239ab_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5cb2b48239ab_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5cb2b48239ab_23 i e
example : tests check_5cb2b48239ab_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第十五条（节选）　县级以上人民政府应当根据国家有关规定对见义勇为人员给予下列单项或者多项奖励：（一）通报嘉奖；（二）颁发奖金；（三）授予荣誉称号；（四）其他奖励。
按项核对办理要求
-/
def check_fd11b7e61055_15 : Rule :=
  ⟨"县级以上人民政府应当根据国家有关规定对见义勇为人员给予下列单项或者多项奖励：", .duty, ["通报嘉奖", "颁发奖金", "授予荣誉称号", "其他奖励"]⟩
theorem rule_fd11b7e61055_15 (i : Nat) (e : Evidence) :
    review check_fd11b7e61055_15 i e = positive check_fd11b7e61055_15.mode ↔
    e.scope check_fd11b7e61055_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd11b7e61055_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd11b7e61055_15 i e
example : tests check_fd11b7e61055_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第十条（节选）　禁止制造、销售、安装、使用下列计量器具或者计量器具零配件：（一）国家明令淘汰或者禁止使用的；（二）无企业名称、地址的；（三）无合格印、合格证的；（四）用残次零配件组装的；（五）应当售前报验而未报验或者报验不合格的；（六）失去应有准确度的；（七）以假充真，以不合格品冒充合格品的。
按项核对明列禁止
-/
def check_ecb8dece76b6_10 : Rule :=
  ⟨"禁止制造、销售、安装、使用下列计量器具或者计量器具零配件：", .ban, ["国家明令淘汰或者禁止使用的", "无企业名称、地址的", "无合格印、合格证的", "用残次零配件组装的", "应当售前报验而未报验或者报验不合格的", "失去应有准确度的", "以假充真，以不合格品冒充合格品的"]⟩
theorem rule_ecb8dece76b6_10 (i : Nat) (e : Evidence) :
    review check_ecb8dece76b6_10 i e = positive check_ecb8dece76b6_10.mode ↔
    e.scope check_ecb8dece76b6_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ecb8dece76b6_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ecb8dece76b6_10 i e
example : tests check_ecb8dece76b6_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第十二条（节选）　防洪规划治导线按照下列程序拟定和批准：（一）本条例第七条第一项所列江河的防洪规划治导线，由省人民政府水行政部门拟定，报省人民政府批准；（二）本条例第七条第二项所列江河的防洪规划治导线，由其共同的上一级人民政府水行政部门拟定，报本级人民政府批准；（三）本条例第七条第三项所列江河的防洪规划治导线，由所在地的县级以上人民政府水行政部门拟定，报本级人民政府批准。
按项核对办理规定
-/
def check_a817a50ad380_12 : Rule :=
  ⟨"防洪规划治导线按照下列程序拟定和批准：", .standard, ["本条例第七条第一项所列江河的防洪规划治导线，由省人民政府水行政部门拟定，报省人民政府批准", "本条例第七条第二项所列江河的防洪规划治导线，由其共同的上一级人民政府水行政部门拟定，报本级人民政府批准", "本条例第七条第三项所列江河的防洪规划治导线，由所在地的县级以上人民政府水行政部门拟定，报本级人民政府批准"]⟩
theorem rule_a817a50ad380_12 (i : Nat) (e : Evidence) :
    review check_a817a50ad380_12 i e = positive check_a817a50ad380_12.mode ↔
    e.scope check_a817a50ad380_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a817a50ad380_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a817a50ad380_12 i e
example : tests check_a817a50ad380_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第二十条（节选）　县级以上人民代表大会对预算草案及其报告、上一年预算执行情况的报告重点审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合预算法和本条例的规定；（三）预算安排是否符合本地经济社会发展的实际，是否贯彻国民经济和社会发展的方针政策，收支政策是否切实可行；（四）重点支出和重大投资项目的预算安排是否适当；（五）预算的编制是否完整、细化；（六）上级人民政府提前下达的转移支付预计数是否编入本级预算，对下级人民政府的转移性支出预算提前下达数是否符合规定，一般性转移支付测算是否公开透明，专项转移支付分配适用项目法、因素法是否规范、适当及作必要说明；（七）扶贫资金及其他涉农资金等民生专项资金安排是否有利于统筹整合使用及提高绩效；（八）预算安排举借的债务是否合法、合理，使用和管理是否符合规定，是否有偿还计划和稳定的偿还资金来源；（九）政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算的衔接情况；（十）预算法规定可以在预算批准前安排的支出情况，是否在报告中作出说明；（十一）与预算有关重要事项的说明是否清晰。
按项核对审议与决定事项
-/
def check_143ab9313683_20 : Rule :=
  ⟨"县级以上人民代表大会对预算草案及其报告、上一年预算执行情况的报告重点审查下列内容：", .agenda, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合预算法和本条例的规定", "预算安排是否符合本地经济社会发展的实际，是否贯彻国民经济和社会发展的方针政策，收支政策是否切实可行", "重点支出和重大投资项目的预算安排是否适当", "预算的编制是否完整、细化", "上级人民政府提前下达的转移支付预计数是否编入本级预算，对下级人民政府的转移性支出预算提前下达数是否符合规定，一般性转移支付测算是否公开透明，专项转移支付分配适用项目法、因素法是否规范、适当及作必要说明", "扶贫资金及其他涉农资金等民生专项资金安排是否有利于统筹整合使用及提高绩效", "预算安排举借的债务是否合法、合理，使用和管理是否符合规定，是否有偿还计划和稳定的偿还资金来源", "政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算的衔接情况", "预算法规定可以在预算批准前安排的支出情况，是否在报告中作出说明", "与预算有关重要事项的说明是否清晰"]⟩
theorem rule_143ab9313683_20 (i : Nat) (e : Evidence) :
    review check_143ab9313683_20 i e = positive check_143ab9313683_20.mode ↔
    e.scope check_143ab9313683_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_143ab9313683_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_143ab9313683_20 i e
example : tests check_143ab9313683_20 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十五条（节选）　进行下列涉路施工活动的，建设单位应当向省人民政府交通运输主管部门提出申请：（一）因修建铁路、机场、供电、水利、通信、广播电视等建设工程需要占用、挖掘高速公路、高速公路用地或者使高速公路改线；（二）跨越、穿越高速公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施；（三）在高速公路用地范围内架设、埋设管道、电缆等设施；（四）利用高速公路的桥梁、隧道、涵洞铺设电缆等设施；（五）在高速公路及其连接线上增设或者改造道口；（六）在高速公路建筑控制区内埋设管道、电缆等设施；（七）在高速公路、高速公路用地、高速公路建筑控制区范围内或者利用跨越高速公路的设施设置宣传牌、广告牌、地名牌等非公路标志。
按项核对办理要求
-/
def check_286b61528f3a_35 : Rule :=
  ⟨"进行下列涉路施工活动的，建设单位应当向省人民政府交通运输主管部门提出申请：", .duty, ["因修建铁路、机场、供电、水利、通信、广播电视等建设工程需要占用、挖掘高速公路、高速公路用地或者使高速公路改线", "跨越、穿越高速公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施", "在高速公路用地范围内架设、埋设管道、电缆等设施", "利用高速公路的桥梁、隧道、涵洞铺设电缆等设施", "在高速公路及其连接线上增设或者改造道口", "在高速公路建筑控制区内埋设管道、电缆等设施", "在高速公路、高速公路用地、高速公路建筑控制区范围内或者利用跨越高速公路的设施设置宣传牌、广告牌、地名牌等非公路标志"]⟩
theorem rule_286b61528f3a_35 (i : Nat) (e : Evidence) :
    review check_286b61528f3a_35 i e = positive check_286b61528f3a_35.mode ↔
    e.scope check_286b61528f3a_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_286b61528f3a_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_286b61528f3a_35 i e
example : tests check_286b61528f3a_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第十五条（节选）　确因建设需要，在黔中水利枢纽工程管理和保护范围内从事下列活动的，建设项目审批部门应当征求黔中水利建管机构意见：（一）建设道路、桥梁和其他拦水、跨水、临水工程建筑物、构筑物，或者铺设跨水工程管道、电缆等工程设施；（二）埋设供水、供电、供气、光缆等地下管线；（三）建设项目环境影响评价、开发建设项目水土保持方案、取水许可等的审批。
按项核对办理要求
-/
def check_707974229dac_15 : Rule :=
  ⟨"确因建设需要，在黔中水利枢纽工程管理和保护范围内从事下列活动的，建设项目审批部门应当征求黔中水利建管机构意见：", .duty, ["建设道路、桥梁和其他拦水、跨水、临水工程建筑物、构筑物，或者铺设跨水工程管道、电缆等工程设施", "埋设供水、供电、供气、光缆等地下管线", "建设项目环境影响评价、开发建设项目水土保持方案、取水许可等的审批"]⟩
theorem rule_707974229dac_15 (i : Nat) (e : Evidence) :
    review check_707974229dac_15 i e = positive check_707974229dac_15.mode ↔
    e.scope check_707974229dac_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_707974229dac_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_707974229dac_15 i e
example : tests check_707974229dac_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
