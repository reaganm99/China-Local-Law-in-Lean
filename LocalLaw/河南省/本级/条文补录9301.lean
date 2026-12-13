import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十一条（节选）　机构编制申请事项评估包括下列事项:(一)符合政策法规情况；(二)申请必要性情况；(三)比对情况；(四)管理规范性情况；(五)其他需要评估的事项。
按项核对列明范围
-/
def check_c5bf98457382_21 : Rule :=
  ⟨"机构编制申请事项评估包括下列事项:", .includeItem, ["符合政策法规情况", "申请必要性情况", "比对情况", "管理规范性情况", "其他需要评估的事项"]⟩
theorem rule_c5bf98457382_21 (i : Nat) (e : Evidence) :
    review check_c5bf98457382_21 i e = positive check_c5bf98457382_21.mode ↔
    e.scope check_c5bf98457382_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c5bf98457382_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c5bf98457382_21 i e
example : tests check_c5bf98457382_21 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十二条（节选）　机构编制执行情况评估包括下列事项:(一)履职尽责情况；(二)机构编制实际配备情况；(三)机构编制管理规范情况；(四)其他需要评估的事项。
按项核对列明范围
-/
def check_c5bf98457382_22 : Rule :=
  ⟨"机构编制执行情况评估包括下列事项:", .includeItem, ["履职尽责情况", "机构编制实际配备情况", "机构编制管理规范情况", "其他需要评估的事项"]⟩
theorem rule_c5bf98457382_22 (i : Nat) (e : Evidence) :
    review check_c5bf98457382_22 i e = positive check_c5bf98457382_22.mode ↔
    e.scope check_c5bf98457382_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c5bf98457382_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c5bf98457382_22 i e
example : tests check_c5bf98457382_22 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十三条（节选）　机构编制使用效益评估包括下列事项:(一)履职效益；(二)机构配置效益；(三)编制和领导职数使用效益；(四)其他需要评估的事项。
按项核对列明范围
-/
def check_c5bf98457382_23 : Rule :=
  ⟨"机构编制使用效益评估包括下列事项:", .includeItem, ["履职效益", "机构配置效益", "编制和领导职数使用效益", "其他需要评估的事项"]⟩
theorem rule_c5bf98457382_23 (i : Nat) (e : Evidence) :
    review check_c5bf98457382_23 i e = positive check_c5bf98457382_23.mode ↔
    e.scope check_c5bf98457382_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c5bf98457382_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c5bf98457382_23 i e
example : tests check_c5bf98457382_23 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会关于办理省人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ffe8e4f7143e
原文节选
第七条（节选）　承办单位对于代表建议、批评和意见，要按照下列要求办理：（一）法律和政策有明确规定，已经或正在解决的，要据实答复代表；（二）应当解决或经过努力能够解决的，要采取有效措施，抓紧解决后答复代表；（三）需调查研究或请示上级机关决定的，要及时调查处理或向上级机关请示后答复代表；（四）超出现行政策规定，不便采纳的，要向代表说明情况；（五）向代表答复办理结果时，应按规定格式，正式行文，由承办单位主要负责人审核签发，同时抄送省人大常委会代表工作机构和代表所在选举单位。
按项核对办理规定
-/
def check_a88871655d06_7 : Rule :=
  ⟨"承办单位对于代表建议、批评和意见，要按照下列要求办理：", .standard, ["法律和政策有明确规定，已经或正在解决的，要据实答复代表", "应当解决或经过努力能够解决的，要采取有效措施，抓紧解决后答复代表", "需调查研究或请示上级机关决定的，要及时调查处理或向上级机关请示后答复代表", "超出现行政策规定，不便采纳的，要向代表说明情况", "向代表答复办理结果时，应按规定格式，正式行文，由承办单位主要负责人审核签发，同时抄送省人大常委会代表工作机构和代表所在选举单位"]⟩
theorem rule_a88871655d06_7 (i : Nat) (e : Evidence) :
    review check_a88871655d06_7 i e = positive check_a88871655d06_7.mode ↔
    e.scope check_a88871655d06_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a88871655d06_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a88871655d06_7 i e
example : tests check_a88871655d06_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第五条（节选）　下列重大事项，应当提请省人大常委会讨论、决定：（一）为贯彻实施宪法、法律、法规以及全国人大及其常委会和省人民代表大会的决议、决定而采取的重大措施；（二）中共河南省委建议由省人大常委会讨论、决定的重大事项；（三）推进依法治省，加强社会主义民主与法治建设的重要决策和措施；（四）为完善人民代表大会制度而采取的重大措施；（五）维护社会秩序稳定的重大事项；（六）国民经济和社会发展规划纲要、计划和省级预算的调整方案；（七）省级决算；（八）人大换届选举工作中的有关重大事项，设区的市、县（市）、区人民代表大会代表名额、常务委员会组成人员名额的确定；（九）撤销下一级人大及其常委会不适当的决议，撤销省人民政府不适当的决定、命令；（十）省人民代表大会授权省人大常委会讨论、决定的重大事项；（十一）法律、法规规定由省人大常委会讨论、决定和省人大常委会认为需要讨论、决定的重大事项。
按项核对办理要求
-/
def check_3f32698cdd79_5 : Rule :=
  ⟨"下列重大事项，应当提请省人大常委会讨论、决定：", .duty, ["为贯彻实施宪法、法律、法规以及全国人大及其常委会和省人民代表大会的决议、决定而采取的重大措施", "中共河南省委建议由省人大常委会讨论、决定的重大事项", "推进依法治省，加强社会主义民主与法治建设的重要决策和措施", "为完善人民代表大会制度而采取的重大措施", "维护社会秩序稳定的重大事项", "国民经济和社会发展规划纲要、计划和省级预算的调整方案", "省级决算", "人大换届选举工作中的有关重大事项，设区的市、县（市）、区人民代表大会代表名额、常务委员会组成人员名额的确定", "撤销下一级人大及其常委会不适当的决议，撤销省人民政府不适当的决定、命令", "省人民代表大会授权省人大常委会讨论、决定的重大事项", "法律、法规规定由省人大常委会讨论、决定和省人大常委会认为需要讨论、决定的重大事项"]⟩
theorem rule_3f32698cdd79_5 (i : Nat) (e : Evidence) :
    review check_3f32698cdd79_5 i e = positive check_3f32698cdd79_5.mode ↔
    e.scope check_3f32698cdd79_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f32698cdd79_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f32698cdd79_5 i e
example : tests check_3f32698cdd79_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第七条（节选）　下列事项，应当先征求省人大常委会意见，然后按照审批权限报请批准，并报省人大常委会备案：（一）设区的市、县（市）、区行政区域的合并、撤销、设立、隶属关系及名称变更；（二）行政机关、审判机关、检察机关的机构设置变更方案；（三）法律、法规规定应当向省人大常委会备案以及省人大常委会认为需要备案的其他重大事项。
按项核对办理要求
-/
def check_3f32698cdd79_7 : Rule :=
  ⟨"下列事项，应当先征求省人大常委会意见，然后按照审批权限报请批准，并报省人大常委会备案：", .duty, ["设区的市、县（市）、区行政区域的合并、撤销、设立、隶属关系及名称变更", "行政机关、审判机关、检察机关的机构设置变更方案", "法律、法规规定应当向省人大常委会备案以及省人大常委会认为需要备案的其他重大事项"]⟩
theorem rule_3f32698cdd79_7 (i : Nat) (e : Evidence) :
    review check_3f32698cdd79_7 i e = positive check_3f32698cdd79_7.mode ↔
    e.scope check_3f32698cdd79_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f32698cdd79_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f32698cdd79_7 i e
example : tests check_3f32698cdd79_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十条（节选）　省人大常委会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划执行情况的报告、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）关于国有资产管理情况的报告；（四）关于年度环境状况和环境保护目标完成情况的报告；（五）关于黄河流域生态保护和高质量发展工作情况的报告；（六）省人大常委会执法检查组提出的执法检查报告；（七）省人大专门委员会，受主任会议委托的省人大常委会工作机构、办事机构关于省人民代表大会会议主席团交付的代表议案审议结果或者处理意见的报告；（八）省人大常委会有关工作机构和有关部门关于省人民代表大会代表建议、批评和意见办理情况的报告；（九）省人大常委会法制工作委员会关于备案审查工作情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_eeb93629a5ec_30 : Rule :=
  ⟨"省人大常委会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划执行情况的报告、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "关于国有资产管理情况的报告", "关于年度环境状况和环境保护目标完成情况的报告", "关于黄河流域生态保护和高质量发展工作情况的报告", "省人大常委会执法检查组提出的执法检查报告", "省人大专门委员会，受主任会议委托的省人大常委会工作机构、办事机构关于省人民代表大会会议主席团交付的代表议案审议结果或者处理意见的报告", "省人大常委会有关工作机构和有关部门关于省人民代表大会代表建议、批评和意见办理情况的报告", "省人大常委会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_eeb93629a5ec_30 (i : Nat) (e : Evidence) :
    review check_eeb93629a5ec_30 i e = positive check_eeb93629a5ec_30.mode ↔
    e.scope check_eeb93629a5ec_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eeb93629a5ec_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eeb93629a5ec_30 i e
example : tests check_eeb93629a5ec_30 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第九条（节选）　省人民代表大会会议举行前，省人民代表大会常务委员会进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）提出省人民代表大会常务委员会工作报告；（五）会议的其他准备事项。
按项核对列明工作
-/
def check_f58f26040028_9 : Rule :=
  ⟨"省人民代表大会会议举行前，省人民代表大会常务委员会进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "提出省人民代表大会常务委员会工作报告", "会议的其他准备事项"]⟩
theorem rule_f58f26040028_9 (i : Nat) (e : Evidence) :
    review check_f58f26040028_9 i e = positive check_f58f26040028_9.mode ↔
    e.scope check_f58f26040028_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f58f26040028_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f58f26040028_9 i e
example : tests check_f58f26040028_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第十五条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会每次全体会议的执行主席，并决定下列事项：（一）会议日程；（二）副秘书长的人选；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_f58f26040028_15 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会每次全体会议的执行主席，并决定下列事项：", .agenda, ["会议日程", "副秘书长的人选", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_f58f26040028_15 (i : Nat) (e : Evidence) :
    review check_f58f26040028_15 i e = positive check_f58f26040028_15.mode ↔
    e.scope check_f58f26040028_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f58f26040028_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f58f26040028_15 i e
example : tests check_f58f26040028_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十二条（节选）　行业主管部门、有关行政主管部门、行业协会、企事业单位应当按照下列要求做好本行业、本系统、本单位的内部价格监督工作：（一）组织本行业、本系统、本单位的价格自查，发现价格违法行为及时纠正；（二）建立健全价格台帐和定价、调价等内部的价格管理制度；（三）协助价格监督检查机构调查处理价格违法案件；（四）在管理权限范围内对价格违法的责任人员进行处理。
按项核对办理要求
-/
def check_36cc2c82e290_12 : Rule :=
  ⟨"行业主管部门、有关行政主管部门、行业协会、企事业单位应当按照下列要求做好本行业、本系统、本单位的内部价格监督工作：", .duty, ["组织本行业、本系统、本单位的价格自查，发现价格违法行为及时纠正", "建立健全价格台帐和定价、调价等内部的价格管理制度", "协助价格监督检查机构调查处理价格违法案件", "在管理权限范围内对价格违法的责任人员进行处理"]⟩
theorem rule_36cc2c82e290_12 (i : Nat) (e : Evidence) :
    review check_36cc2c82e290_12 i e = positive check_36cc2c82e290_12.mode ↔
    e.scope check_36cc2c82e290_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36cc2c82e290_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36cc2c82e290_12 i e
example : tests check_36cc2c82e290_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第十六条（节选）　价格监督检查机构在进行监督检查时可以行使以下职权：（一）进入与被检查单位或个人有关的经营、办公场所；（二）询问当事人或者有关人员，并要求其提供证明材料和与价格违法行为有关的资料；（三）查阅或调阅被检查单位和个人的报表、帐簿、票据、文件及其他有关资料；（四）抄录、复制有关证据材料，或采用录音、摄像、拍照等手段调查取证；（五）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或有关人员不得转移、隐匿或者销毁；（六）法律、法规赋予的其他职权。
按项核对明列职责
-/
def check_36cc2c82e290_16 : Rule :=
  ⟨"价格监督检查机构在进行监督检查时可以行使以下职权：", .role, ["进入与被检查单位或个人有关的经营、办公场所", "询问当事人或者有关人员，并要求其提供证明材料和与价格违法行为有关的资料", "查阅或调阅被检查单位和个人的报表、帐簿、票据、文件及其他有关资料", "抄录、复制有关证据材料，或采用录音、摄像、拍照等手段调查取证", "在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或有关人员不得转移、隐匿或者销毁", "法律、法规赋予的其他职权"]⟩
theorem rule_36cc2c82e290_16 (i : Nat) (e : Evidence) :
    review check_36cc2c82e290_16 i e = positive check_36cc2c82e290_16.mode ↔
    e.scope check_36cc2c82e290_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36cc2c82e290_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36cc2c82e290_16 i e
example : tests check_36cc2c82e290_16 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第二十四条（节选）　首次会议由要约方首席代表主持，可以按下列程序进行：（一）宣布议程和会议纪律；（二）一方首席代表提出协商的具体内容和要求，另一方首席代表就对方的要求作出回应；（三）协商双方就商谈事项发表各自意见，开展充分讨论；（四）双方首席代表归纳意见。
按项核对可选方式
-/
def check_1cd99d1303c2_24 : Rule :=
  ⟨"首次会议由要约方首席代表主持，可以按下列程序进行：", .option, ["宣布议程和会议纪律", "一方首席代表提出协商的具体内容和要求，另一方首席代表就对方的要求作出回应", "协商双方就商谈事项发表各自意见，开展充分讨论", "双方首席代表归纳意见"]⟩
theorem rule_1cd99d1303c2_24 (i : Nat) (e : Evidence) :
    review check_1cd99d1303c2_24 i e = positive check_1cd99d1303c2_24.mode ↔
    e.scope check_1cd99d1303c2_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cd99d1303c2_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1cd99d1303c2_24 i e
example : tests check_1cd99d1303c2_24 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第十七条（节选）　单位应当到住房公积金管理中心办理住房公积金缴存登记，并提供以下资料：（一）住房公积金开户申请表；（二）住房公积金汇缴清册；（三）在职职工工资表及发放名册。
按项核对办理要求
-/
def check_df76a975640b_17 : Rule :=
  ⟨"单位应当到住房公积金管理中心办理住房公积金缴存登记，并提供以下资料：", .duty, ["住房公积金开户申请表", "住房公积金汇缴清册", "在职职工工资表及发放名册"]⟩
theorem rule_df76a975640b_17 (i : Nat) (e : Evidence) :
    review check_df76a975640b_17 i e = positive check_df76a975640b_17.mode ↔
    e.scope check_df76a975640b_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df76a975640b_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_df76a975640b_17 i e
example : tests check_df76a975640b_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第二十八条（节选）　职工提取本人住房公积金账户内的存储余额的，应当出示身份证明，并按下列规定提供有效的证明文件：（一）购买自住住房的，提供购房合同、协议或者其他证明；（二）建造自住住房的，提供建设、土地等行政主管部门的批准文件或者其他证明文件；（三）翻建、大修自住住房的，提供规划行政等主管部门的批准文件或者其他证明文件；（四）退休的，提供退休证明；（五）完全丧失劳动能力并与单位终止劳动关系的，提供完全丧失劳动能力鉴定证明和终止劳动关系证明；（六）与单位终止劳动关系后，未重新就业满五年的，提供未就业证明；（七）出境定居的，提供出境定居证明；（八）户口迁出本省行政区域的，提供迁移证明；（九）偿还购房贷款本息的，提供购房贷款合同；（十）支付房租的，提供工资收入证明和住房租赁合同。
按项核对办理要求
-/
def check_df76a975640b_28 : Rule :=
  ⟨"职工提取本人住房公积金账户内的存储余额的，应当出示身份证明，并按下列规定提供有效的证明文件：", .duty, ["购买自住住房的，提供购房合同、协议或者其他证明", "建造自住住房的，提供建设、土地等行政主管部门的批准文件或者其他证明文件", "翻建、大修自住住房的，提供规划行政等主管部门的批准文件或者其他证明文件", "退休的，提供退休证明", "完全丧失劳动能力并与单位终止劳动关系的，提供完全丧失劳动能力鉴定证明和终止劳动关系证明", "与单位终止劳动关系后，未重新就业满五年的，提供未就业证明", "出境定居的，提供出境定居证明", "户口迁出本省行政区域的，提供迁移证明", "偿还购房贷款本息的，提供购房贷款合同", "支付房租的，提供工资收入证明和住房租赁合同"]⟩
theorem rule_df76a975640b_28 (i : Nat) (e : Evidence) :
    review check_df76a975640b_28 i e = positive check_df76a975640b_28.mode ↔
    e.scope check_df76a975640b_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df76a975640b_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_df76a975640b_28 i e
example : tests check_df76a975640b_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第十八条（节选）　经营者不得从事下列欺骗性有奖销售：（一）谎称有奖或者故意让内定人员中奖；（二）对所设奖的种类、中奖概率、最高奖金额、总金额、奖品种类、数量、质量、提供方法等作虚假表示或不予公示；（三）故意将设有中奖标志的商品、奖券不投放市场或者不全部投放市场；（四）其他欺骗性有奖销售行为。
按项核对明列禁止
-/
def check_3f887d66067d_18 : Rule :=
  ⟨"经营者不得从事下列欺骗性有奖销售：", .ban, ["谎称有奖或者故意让内定人员中奖", "对所设奖的种类、中奖概率、最高奖金额、总金额、奖品种类、数量、质量、提供方法等作虚假表示或不予公示", "故意将设有中奖标志的商品、奖券不投放市场或者不全部投放市场", "其他欺骗性有奖销售行为"]⟩
theorem rule_3f887d66067d_18 (i : Nat) (e : Evidence) :
    review check_3f887d66067d_18 i e = positive check_3f887d66067d_18.mode ↔
    e.scope check_3f887d66067d_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f887d66067d_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f887d66067d_18 i e
example : tests check_3f887d66067d_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十一条（节选）　下列事项由省人民代表大会制定地方性法规：（一）本省特别重大事项；（二）省人民代表大会及其常务委员会的立法程序；（三）省人民代表大会的议事程序；（四）法律规定由省人民代表大会制定地方性法规的其他事项。
按项核对地方立法事项
-/
def check_8f72b9c1c125_21 : Rule :=
  ⟨"下列事项由省人民代表大会制定地方性法规：", .legislation, ["本省特别重大事项", "省人民代表大会及其常务委员会的立法程序", "省人民代表大会的议事程序", "法律规定由省人民代表大会制定地方性法规的其他事项"]⟩
theorem rule_8f72b9c1c125_21 (i : Nat) (e : Evidence) :
    review check_8f72b9c1c125_21 i e = positive check_8f72b9c1c125_21.mode ↔
    e.scope check_8f72b9c1c125_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f72b9c1c125_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f72b9c1c125_21 i e
example : tests check_8f72b9c1c125_21 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十二条（节选）　禁止在地方铁路桥梁上下游下列范围内拦河筑坝、围垦造田、采石、挖砂、取土以及修建其他影响和危害桥涵安全的设施：（一）桥长一百米以上的大桥上下游各五百米；（二）桥长二十米以上一百米以下的中桥上下游各三百米；（三）桥长二十米以下的小桥上下游各二百米。
按项核对明列禁止
-/
def check_0a94fb1f6351_32 : Rule :=
  ⟨"禁止在地方铁路桥梁上下游下列范围内拦河筑坝、围垦造田、采石、挖砂、取土以及修建其他影响和危害桥涵安全的设施：", .ban, ["桥长一百米以上的大桥上下游各五百米", "桥长二十米以上一百米以下的中桥上下游各三百米", "桥长二十米以下的小桥上下游各二百米"]⟩
theorem rule_0a94fb1f6351_32 (i : Nat) (e : Evidence) :
    review check_0a94fb1f6351_32 i e = positive check_0a94fb1f6351_32.mode ↔
    e.scope check_0a94fb1f6351_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a94fb1f6351_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0a94fb1f6351_32 i e
example : tests check_0a94fb1f6351_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十一条（节选）　下列耕地应当划入基本农田保护区：（一）经国务院有关主管部门或者县级以上人民政府批准确定的粮、棉、油生产基地内的耕地；（二）有良好的水利和水土保持设施的耕地；（三）经过治理、改造和正在实施改造计划以及可以改造的中低产田；（四）蔬菜生产基地；（五）农业教学、科研、技术推广试验示范用地和农作物良种繁育基地。
按项核对办理要求
-/
def check_f35c2731f1ab_11 : Rule :=
  ⟨"下列耕地应当划入基本农田保护区：", .duty, ["经国务院有关主管部门或者县级以上人民政府批准确定的粮、棉、油生产基地内的耕地", "有良好的水利和水土保持设施的耕地", "经过治理、改造和正在实施改造计划以及可以改造的中低产田", "蔬菜生产基地", "农业教学、科研、技术推广试验示范用地和农作物良种繁育基地"]⟩
theorem rule_f35c2731f1ab_11 (i : Nat) (e : Evidence) :
    review check_f35c2731f1ab_11 i e = positive check_f35c2731f1ab_11.mode ↔
    e.scope check_f35c2731f1ab_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f35c2731f1ab_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f35c2731f1ab_11 i e
example : tests check_f35c2731f1ab_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第九条（节选）　其所有权的行使按下列规定办理：（一）乡镇集体经济组织投资举办的乡镇企业，所有权属于举办该企业的乡镇全体农民，由能够代表全乡镇农民利益的经济组织行使；（二）村集体经济组织投资举办的乡镇企业，所有权属于举办该企业的村全体农民，由村集体经济组织行使；（三）农民合伙或者个人投资举办的乡镇企业，所有权属于投资者，由投资者行使；（四）股份合作制企业和股份制企业，所有权属于全体股东，由股东（代表）大会或者董事会行使；（五）农村集体经济组织与其他单位或个人共同举办的乡镇企业，所有权由投资各方共同组成的管理机构或者股东（代表）大会行使。
按项核对办理规定
-/
def check_40d2b33f9872_9 : Rule :=
  ⟨"其所有权的行使按下列规定办理：", .standard, ["乡镇集体经济组织投资举办的乡镇企业，所有权属于举办该企业的乡镇全体农民，由能够代表全乡镇农民利益的经济组织行使", "村集体经济组织投资举办的乡镇企业，所有权属于举办该企业的村全体农民，由村集体经济组织行使", "农民合伙或者个人投资举办的乡镇企业，所有权属于投资者，由投资者行使", "股份合作制企业和股份制企业，所有权属于全体股东，由股东（代表）大会或者董事会行使", "农村集体经济组织与其他单位或个人共同举办的乡镇企业，所有权由投资各方共同组成的管理机构或者股东（代表）大会行使"]⟩
theorem rule_40d2b33f9872_9 (i : Nat) (e : Evidence) :
    review check_40d2b33f9872_9 i e = positive check_40d2b33f9872_9.mode ↔
    e.scope check_40d2b33f9872_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_40d2b33f9872_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_40d2b33f9872_9 i e
example : tests check_40d2b33f9872_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十一条（节选）　鼓励台湾同胞投资者在本省以下行业投资：（一）农业、农副产品加工业、畜牧养殖业、林产品加工业；（二）能源、交通、冶金、建材等基础设施和基础性产业；（三）高新技术产业、高效低耗产业；（四）国家允许投资举办的第三产业；（五）国家和省鼓励兴办的其他项目。
按项核对政策支持
-/
def check_2ff30bc3e53e_11 : Rule :=
  ⟨"鼓励台湾同胞投资者在本省以下行业投资：", .support, ["农业、农副产品加工业、畜牧养殖业、林产品加工业", "能源、交通、冶金、建材等基础设施和基础性产业", "高新技术产业、高效低耗产业", "国家允许投资举办的第三产业", "国家和省鼓励兴办的其他项目"]⟩
theorem rule_2ff30bc3e53e_11 (i : Nat) (e : Evidence) :
    review check_2ff30bc3e53e_11 i e = positive check_2ff30bc3e53e_11.mode ↔
    e.scope check_2ff30bc3e53e_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ff30bc3e53e_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ff30bc3e53e_11 i e
example : tests check_2ff30bc3e53e_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第二十九条（节选）　常务委员会对本年度上一阶段国民经济和社会发展计划执行情况的报告，重点监督下列内容：（一）国民经济和社会发展计划主要目标完成情况；（二）本级人民代表大会关于批准国民经济和社会发展计划的决议的执行情况；（三）对本行政区域经济社会发展有重大影响的事项或者项目的执行情况；（四）国民经济和社会发展计划执行中存在的问题及下一步工作安排；（五）其他需要重点监督的内容。
按项核对审议与决定事项
-/
def check_139da42093eb_29 : Rule :=
  ⟨"常务委员会对本年度上一阶段国民经济和社会发展计划执行情况的报告，重点监督下列内容：", .agenda, ["国民经济和社会发展计划主要目标完成情况", "本级人民代表大会关于批准国民经济和社会发展计划的决议的执行情况", "对本行政区域经济社会发展有重大影响的事项或者项目的执行情况", "国民经济和社会发展计划执行中存在的问题及下一步工作安排", "其他需要重点监督的内容"]⟩
theorem rule_139da42093eb_29 (i : Nat) (e : Evidence) :
    review check_139da42093eb_29 i e = positive check_139da42093eb_29.mode ↔
    e.scope check_139da42093eb_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_139da42093eb_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_139da42093eb_29 i e
example : tests check_139da42093eb_29 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三十六条（节选）　依照国家规定需要办理选址意见书的建设项目，建设单位在报送有关部门审批或核准前，应当持下列材料向城乡规划主管部门申请核发选址意见书：（一）包含建设单位、项目性质、建设规模、选址意向等内容的选址申请书；（二）拟建项目的相关证明文件和规划选址论证情况；（三）标绘有建设项目拟用地位置的规定比例尺的地形图；（四）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_dfa23be1148e_36 : Rule :=
  ⟨"依照国家规定需要办理选址意见书的建设项目，建设单位在报送有关部门审批或核准前，应当持下列材料向城乡规划主管部门申请核发选址意见书：", .duty, ["包含建设单位、项目性质、建设规模、选址意向等内容的选址申请书", "拟建项目的相关证明文件和规划选址论证情况", "标绘有建设项目拟用地位置的规定比例尺的地形图", "法律、法规规定的其他材料"]⟩
theorem rule_dfa23be1148e_36 (i : Nat) (e : Evidence) :
    review check_dfa23be1148e_36 i e = positive check_dfa23be1148e_36.mode ↔
    e.scope check_dfa23be1148e_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dfa23be1148e_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dfa23be1148e_36 i e
example : tests check_dfa23be1148e_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第八条（节选）　下列关系社会公共利益、公共安全的基础设施项目，符合本办法第十一条规定的，必须进行招标：（一）煤炭、石油、天然气、电力、新能源等能源项目；（二）铁路、公路、管道、水运、航空以及其他交通运输业等交通运输项目；（三）邮政、电信枢纽、通信、信息网络等邮电通讯项目；（四）防洪、灌溉、排涝、引（供）水、滩涂治理、水土保持、水利枢纽等水利项目；（五）道路、桥梁、地铁和轻轨交通、污水排放及处理、垃圾处理、地下管道、公共停车场等城市设施项目；（六）生态环境保护项目；（七）其他基础设施项目。
按项核对办理要求
-/
def check_25a91bd07b24_8 : Rule :=
  ⟨"下列关系社会公共利益、公共安全的基础设施项目，符合本办法第十一条规定的，必须进行招标：", .duty, ["煤炭、石油、天然气、电力、新能源等能源项目", "铁路、公路、管道、水运、航空以及其他交通运输业等交通运输项目", "邮政、电信枢纽、通信、信息网络等邮电通讯项目", "防洪、灌溉、排涝、引（供）水、滩涂治理、水土保持、水利枢纽等水利项目", "道路、桥梁、地铁和轻轨交通、污水排放及处理、垃圾处理、地下管道、公共停车场等城市设施项目", "生态环境保护项目", "其他基础设施项目"]⟩
theorem rule_25a91bd07b24_8 (i : Nat) (e : Evidence) :
    review check_25a91bd07b24_8 i e = positive check_25a91bd07b24_8.mode ↔
    e.scope check_25a91bd07b24_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25a91bd07b24_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25a91bd07b24_8 i e
example : tests check_25a91bd07b24_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第九条（节选）　下列关系社会公共利益、公共安全的公用事业项目，符合本办法第十一条规定的，必须进行招标：（一）供水、供电、供气、供热等市政工程项目；（二）科技、教育、文化等项目；（三）体育、旅游等项目；（四）卫生、社会福利等项目；（五）商品住宅，包括经济适用住房；（六）其他公用事业项目。
按项核对办理要求
-/
def check_25a91bd07b24_9 : Rule :=
  ⟨"下列关系社会公共利益、公共安全的公用事业项目，符合本办法第十一条规定的，必须进行招标：", .duty, ["供水、供电、供气、供热等市政工程项目", "科技、教育、文化等项目", "体育、旅游等项目", "卫生、社会福利等项目", "商品住宅，包括经济适用住房", "其他公用事业项目"]⟩
theorem rule_25a91bd07b24_9 (i : Nat) (e : Evidence) :
    review check_25a91bd07b24_9 i e = positive check_25a91bd07b24_9.mode ↔
    e.scope check_25a91bd07b24_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25a91bd07b24_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25a91bd07b24_9 i e
example : tests check_25a91bd07b24_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十二条（节选）　下列项目的选择，必须进行招标：（一）政府投资项目组建者的选择；（二）政府特许经营项目投资主体的选择；（三）道路、供水、供热、电力等由国家垄断或者控制的设施或产品经营权的选择。
按项核对办理要求
-/
def check_25a91bd07b24_12 : Rule :=
  ⟨"下列项目的选择，必须进行招标：", .duty, ["政府投资项目组建者的选择", "政府特许经营项目投资主体的选择", "道路、供水、供热、电力等由国家垄断或者控制的设施或产品经营权的选择"]⟩
theorem rule_25a91bd07b24_12 (i : Nat) (e : Evidence) :
    review check_25a91bd07b24_12 i e = positive check_25a91bd07b24_12.mode ↔
    e.scope check_25a91bd07b24_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25a91bd07b24_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25a91bd07b24_12 i e
example : tests check_25a91bd07b24_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第二十三条（节选）　各级人民政府应当扶持帮助下列企业发展生产，解决困难，提高经济效益和社会效益：（一）民族乡（镇）办的企业；（二）少数民族人口在总人口中所占比例达到百分之三十以上的街道办事处和村办的企业；（三）少数民族集资办的企业；（四）少数民族投资额占百分之五十以上的企业；（五）以少数民族为主要服务对象的从事食品生产、加工、经营和饮食服务的国有企业和集体企业。
按项核对办理要求
-/
def check_07f843d22685_23 : Rule :=
  ⟨"各级人民政府应当扶持帮助下列企业发展生产，解决困难，提高经济效益和社会效益：", .duty, ["民族乡（镇）办的企业", "少数民族人口在总人口中所占比例达到百分之三十以上的街道办事处和村办的企业", "少数民族集资办的企业", "少数民族投资额占百分之五十以上的企业", "以少数民族为主要服务对象的从事食品生产、加工、经营和饮食服务的国有企业和集体企业"]⟩
theorem rule_07f843d22685_23 (i : Nat) (e : Evidence) :
    review check_07f843d22685_23 i e = positive check_07f843d22685_23.mode ↔
    e.scope check_07f843d22685_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_07f843d22685_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_07f843d22685_23 i e
example : tests check_07f843d22685_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当按照有关规定对就业困难人员实施以下就业扶持：（一）免费公共就业服务；（二）职业培训、创业培训和技能鉴定评价补贴；（三）对在公益性岗位工作的，给予岗位补贴和社会保险补贴；（四）对自主创业的，给予免费创业服务、小额担保贷款和贷款贴息，以及有关税收优惠和行政事业性收费减免；（五）对实现灵活就业并办理就业登记手续、参加社会保险的，给予灵活就业人员社会保险补贴。
按项核对办理要求
-/
def check_c4e74e50d9c5_42 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当按照有关规定对就业困难人员实施以下就业扶持：", .duty, ["免费公共就业服务", "职业培训、创业培训和技能鉴定评价补贴", "对在公益性岗位工作的，给予岗位补贴和社会保险补贴", "对自主创业的，给予免费创业服务、小额担保贷款和贷款贴息，以及有关税收优惠和行政事业性收费减免", "对实现灵活就业并办理就业登记手续、参加社会保险的，给予灵活就业人员社会保险补贴"]⟩
theorem rule_c4e74e50d9c5_42 (i : Nat) (e : Evidence) :
    review check_c4e74e50d9c5_42 i e = positive check_c4e74e50d9c5_42.mode ↔
    e.scope check_c4e74e50d9c5_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4e74e50d9c5_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c4e74e50d9c5_42 i e
example : tests check_c4e74e50d9c5_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十二条（节选）　县级以上人民政府劳动行政部门应当会同同级工会和企业方面的代表，建立健全劳动关系三方协商机制，共同研究解决下列问题：（一）劳动关系状况以及发展趋势；（二）调整劳动关系方面的措施；（三）职工依法组织工会中的有关问题；（四）集体合同、劳动合同的签订和履行；（五）企业裁减人员的分流安置和基本生活保障；（六）职工的劳动报酬、社会保险、福利待遇、工作时间、休息休假、劳动安全卫生、女职工和未成年工特殊保护、职业培训等；（七）灵活就业和新就业形态劳动者的权益保障；（八）劳动争议的预防和处理；（九）其他相关的问题。
按项核对办理要求
-/
def check_7ed7c9915be5_22 : Rule :=
  ⟨"县级以上人民政府劳动行政部门应当会同同级工会和企业方面的代表，建立健全劳动关系三方协商机制，共同研究解决下列问题：", .duty, ["劳动关系状况以及发展趋势", "调整劳动关系方面的措施", "职工依法组织工会中的有关问题", "集体合同、劳动合同的签订和履行", "企业裁减人员的分流安置和基本生活保障", "职工的劳动报酬、社会保险、福利待遇、工作时间、休息休假、劳动安全卫生、女职工和未成年工特殊保护、职业培训等", "灵活就业和新就业形态劳动者的权益保障", "劳动争议的预防和处理", "其他相关的问题"]⟩
theorem rule_7ed7c9915be5_22 (i : Nat) (e : Evidence) :
    review check_7ed7c9915be5_22 i e = positive check_7ed7c9915be5_22.mode ↔
    e.scope check_7ed7c9915be5_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ed7c9915be5_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ed7c9915be5_22 i e
example : tests check_7ed7c9915be5_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第二十条（节选）　社会保险行政部门收到工伤认定申请后，应当对申请人提交的材料进行审核，根据不同情形作出以下处理：（一）申请事项符合相关规定的，应当在七个工作日内决定受理并出具《工伤认定申请受理决定书》；（二）申请事项不符合相关规定的，应当在七个工作日内决定不予受理并出具《工伤认定申请不予受理决定书》；（三）提供材料不完整的，应当一次性书面告知需要补正的全部材料，并在补正后七个工作日内决定是否受理。
按项核对办理要求
-/
def check_8c347c7af640_20 : Rule :=
  ⟨"社会保险行政部门收到工伤认定申请后，应当对申请人提交的材料进行审核，根据不同情形作出以下处理：", .duty, ["申请事项符合相关规定的，应当在七个工作日内决定受理并出具《工伤认定申请受理决定书》", "申请事项不符合相关规定的，应当在七个工作日内决定不予受理并出具《工伤认定申请不予受理决定书》", "提供材料不完整的，应当一次性书面告知需要补正的全部材料，并在补正后七个工作日内决定是否受理"]⟩
theorem rule_8c347c7af640_20 (i : Nat) (e : Evidence) :
    review check_8c347c7af640_20 i e = positive check_8c347c7af640_20.mode ↔
    e.scope check_8c347c7af640_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c347c7af640_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8c347c7af640_20 i e
example : tests check_8c347c7af640_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十一条（节选）　公民应当热爱祖国，自觉遵守下列规定：（一）维护国家的安全、荣誉和利益；（二）维护各民族平等团结互助和谐的关系；（三）尊重、爱护国旗、国徽和国歌，升国旗、奏唱国歌时肃立行礼，不得侮辱国旗、国徽和国歌；（四）法律、法规的其他规定。
按项核对办理要求
-/
def check_ac54bbdeaf28_11 : Rule :=
  ⟨"公民应当热爱祖国，自觉遵守下列规定：", .duty, ["维护国家的安全、荣誉和利益", "维护各民族平等团结互助和谐的关系", "尊重、爱护国旗、国徽和国歌，升国旗、奏唱国歌时肃立行礼，不得侮辱国旗、国徽和国歌", "法律、法规的其他规定"]⟩
theorem rule_ac54bbdeaf28_11 (i : Nat) (e : Evidence) :
    review check_ac54bbdeaf28_11 i e = positive check_ac54bbdeaf28_11.mode ↔
    e.scope check_ac54bbdeaf28_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac54bbdeaf28_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ac54bbdeaf28_11 i e
example : tests check_ac54bbdeaf28_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第三十八条（节选）　县级以上人民政府及其有关主管部门应当采取下列措施，推动标准创新：（一）按照国家和省有关规定设立并实施标准创新贡献奖；（二）将创新性和引领示范作用明显、经济效益和社会效益显著的标准创新成果纳入科学技术奖励范围；（三）对拟突破关键核心技术瓶颈、预期取得标志性成果的标准化项目，在省重点研发计划项目评审时予以优先支持；（四）对企业标准核心要素和关键技术指标达到国内、国际先进水平且实施效果显著的企业，在企业评优评先时予以优先支持；（五）对在标准创新工作中作出贡献但未纳入前四项激励范围的单位和个人予以褒扬。
按项核对办理要求
-/
def check_e1751eec006a_38 : Rule :=
  ⟨"县级以上人民政府及其有关主管部门应当采取下列措施，推动标准创新：", .duty, ["按照国家和省有关规定设立并实施标准创新贡献奖", "将创新性和引领示范作用明显、经济效益和社会效益显著的标准创新成果纳入科学技术奖励范围", "对拟突破关键核心技术瓶颈、预期取得标志性成果的标准化项目，在省重点研发计划项目评审时予以优先支持", "对企业标准核心要素和关键技术指标达到国内、国际先进水平且实施效果显著的企业，在企业评优评先时予以优先支持", "对在标准创新工作中作出贡献但未纳入前四项激励范围的单位和个人予以褒扬"]⟩
theorem rule_e1751eec006a_38 (i : Nat) (e : Evidence) :
    review check_e1751eec006a_38 i e = positive check_e1751eec006a_38.mode ↔
    e.scope check_e1751eec006a_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e1751eec006a_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e1751eec006a_38 i e
example : tests check_e1751eec006a_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第九条（节选）　建设殡葬设施按以下规定审批、备案：（一）农村为村民设置公益性墓地，经乡（镇）人民政府审核同意后，报县（市、区）民政部门审批；（二）殡仪馆、火葬场，由市、县（市）民政部门提出方案，报本级人民政府审批和省民政部门备案；（三）殡仪服务站、骨灰堂，由市、县（市）民政部门审批；（四）新建、扩建公墓（包括塔陵园，下同），经县级以上民政部门和同级人民政府审核同意后，报省民政部门审批；（五）利用外资建设殡葬设施，由省民政部门审核同意后，报国务院民政部门审批。
按项核对办理规定
-/
def check_64bafba1d763_9 : Rule :=
  ⟨"建设殡葬设施按以下规定审批、备案：", .standard, ["农村为村民设置公益性墓地，经乡（镇）人民政府审核同意后，报县（市、区）民政部门审批", "殡仪馆、火葬场，由市、县（市）民政部门提出方案，报本级人民政府审批和省民政部门备案", "殡仪服务站、骨灰堂，由市、县（市）民政部门审批", "新建、扩建公墓（包括塔陵园，下同），经县级以上民政部门和同级人民政府审核同意后，报省民政部门审批", "利用外资建设殡葬设施，由省民政部门审核同意后，报国务院民政部门审批"]⟩
theorem rule_64bafba1d763_9 (i : Nat) (e : Evidence) :
    review check_64bafba1d763_9 i e = positive check_64bafba1d763_9.mode ↔
    e.scope check_64bafba1d763_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64bafba1d763_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_64bafba1d763_9 i e
example : tests check_64bafba1d763_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十六条（节选）　禁止在下列地区建造坟墓：（一）耕地、林地；（二）城市公园、风景名胜区、文物保护区及居民住宅区；（三）水库及河流堤坝附近和水源保护区；（四）铁路、公路主干线两侧各一公里范围内。
按项核对明列禁止
-/
def check_64bafba1d763_26 : Rule :=
  ⟨"禁止在下列地区建造坟墓：", .ban, ["耕地、林地", "城市公园、风景名胜区、文物保护区及居民住宅区", "水库及河流堤坝附近和水源保护区", "铁路、公路主干线两侧各一公里范围内"]⟩
theorem rule_64bafba1d763_26 (i : Nat) (e : Evidence) :
    review check_64bafba1d763_26 i e = positive check_64bafba1d763_26.mode ↔
    e.scope check_64bafba1d763_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64bafba1d763_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_64bafba1d763_26 i e
example : tests check_64bafba1d763_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第三十八条（节选）　在机场范围内的航站楼、道路、广场、停车场和机场控制区从事下列活动，应当经机场管理机构同意：（一）张贴、散发广告、宣传资料；（二）组织展览、问卷调查、咨询、文娱、体育等活动；（三）举办商业展销会、促销会，以及商业目的的演讲、集会；（四）开展募捐活动；（五）拍摄影视片；（六）其他可能影响机场管理的活动。
按项核对办理要求
-/
def check_4f52c375c26f_38 : Rule :=
  ⟨"在机场范围内的航站楼、道路、广场、停车场和机场控制区从事下列活动，应当经机场管理机构同意：", .duty, ["张贴、散发广告、宣传资料", "组织展览、问卷调查、咨询、文娱、体育等活动", "举办商业展销会、促销会，以及商业目的的演讲、集会", "开展募捐活动", "拍摄影视片", "其他可能影响机场管理的活动"]⟩
theorem rule_4f52c375c26f_38 (i : Nat) (e : Evidence) :
    review check_4f52c375c26f_38 i e = positive check_4f52c375c26f_38.mode ↔
    e.scope check_4f52c375c26f_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f52c375c26f_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4f52c375c26f_38 i e
example : tests check_4f52c375c26f_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第二十四条（节选）　气候资源保护规划包括以下内容：（一）规划编制的依据、原则、目标;（二）气候资源的现状、特点、评价；（三）气候资源保护与开发利用的方向、重点；（四）气候资源保护与开发利用的方式、保障措施；（五）其他应当列入的内容。
按项核对列明范围
-/
def check_aa763e748043_24 : Rule :=
  ⟨"气候资源保护规划包括以下内容：", .includeItem, ["规划编制的依据、原则、目标", "气候资源的现状、特点、评价", "气候资源保护与开发利用的方向、重点", "气候资源保护与开发利用的方式、保障措施", "其他应当列入的内容"]⟩
theorem rule_aa763e748043_24 (i : Nat) (e : Evidence) :
    review check_aa763e748043_24 i e = positive check_aa763e748043_24.mode ↔
    e.scope check_aa763e748043_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aa763e748043_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aa763e748043_24 i e
example : tests check_aa763e748043_24 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第二十三条（节选）　价格认定机构应当按照下列规定进行价格认定：（一）国家规定有计价标准和计算方法的，按照有关规定计算；（二）属于市场调节价的，按照市场中等价格计算；（三）未完工半成品，按照完工程度和成本计算；（四）已使用物品无法取得市场价格的，按照其综合成新率、尚存价值或者残值折合计算；（五）已经灭失或者状态已经发生改变的，可以根据提出机关认定或者当事人、利害关系人共同认可的证据材料，比照价格认定基准日同类实物状态的价格水平或者根据正常使用状态予以合理折旧计算；（六）属性特殊、专业性强等无法取得市场价格的，可以聘请相应的专业人员或者专业机构予以协助，根据相关行业从业人员、专家或者专业机构意见计算，聘请费用由价格认定机构承担。
按项核对办理要求
-/
def check_7a7a9e3bc31f_23 : Rule :=
  ⟨"价格认定机构应当按照下列规定进行价格认定：", .duty, ["国家规定有计价标准和计算方法的，按照有关规定计算", "属于市场调节价的，按照市场中等价格计算", "未完工半成品，按照完工程度和成本计算", "已使用物品无法取得市场价格的，按照其综合成新率、尚存价值或者残值折合计算", "已经灭失或者状态已经发生改变的，可以根据提出机关认定或者当事人、利害关系人共同认可的证据材料，比照价格认定基准日同类实物状态的价格水平或者根据正常使用状态予以合理折旧计算", "属性特殊、专业性强等无法取得市场价格的，可以聘请相应的专业人员或者专业机构予以协助，根据相关行业从业人员、专家或者专业机构意见计算，聘请费用由价格认定机构承担"]⟩
theorem rule_7a7a9e3bc31f_23 (i : Nat) (e : Evidence) :
    review check_7a7a9e3bc31f_23 i e = positive check_7a7a9e3bc31f_23.mode ↔
    e.scope check_7a7a9e3bc31f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7a7a9e3bc31f_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7a7a9e3bc31f_23 i e
example : tests check_7a7a9e3bc31f_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二十六条（节选）　任何单位和个人不得储存下列烟草制品：（一）非法生产的；（二）非法流入境内市场的；（三）用于非法经营活动的；（四）其他非法储存的烟草制品。
按项核对明列禁止
-/
def check_c80d7d012819_26 : Rule :=
  ⟨"任何单位和个人不得储存下列烟草制品：", .ban, ["非法生产的", "非法流入境内市场的", "用于非法经营活动的", "其他非法储存的烟草制品"]⟩
theorem rule_c80d7d012819_26 (i : Nat) (e : Evidence) :
    review check_c80d7d012819_26 i e = positive check_c80d7d012819_26.mode ↔
    e.scope check_c80d7d012819_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c80d7d012819_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c80d7d012819_26 i e
example : tests check_c80d7d012819_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二十九条（节选）　烟草专卖行政主管部门查处违反烟草专卖法律法规的案件时，可以行使下列职权：（一）询问违法案件的当事人、嫌疑人和证人；（二）检查违法案件当事人的生产经营场所以及运输、存放的货物；（三）查阅、复制与违法活动有关的合同、账册、单据、记录、文件、业务函电以及相关电子数据和其他资料；（四）依法扣押涉案的烟草专卖品及其生产工具、原辅材料等；（五）法律、法规规定的其他职权。
按项核对明列职责
-/
def check_c80d7d012819_29 : Rule :=
  ⟨"烟草专卖行政主管部门查处违反烟草专卖法律法规的案件时，可以行使下列职权：", .role, ["询问违法案件的当事人、嫌疑人和证人", "检查违法案件当事人的生产经营场所以及运输、存放的货物", "查阅、复制与违法活动有关的合同、账册、单据、记录、文件、业务函电以及相关电子数据和其他资料", "依法扣押涉案的烟草专卖品及其生产工具、原辅材料等", "法律、法规规定的其他职权"]⟩
theorem rule_c80d7d012819_29 (i : Nat) (e : Evidence) :
    review check_c80d7d012819_29 i e = positive check_c80d7d012819_29.mode ↔
    e.scope check_c80d7d012819_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c80d7d012819_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c80d7d012819_29 i e
example : tests check_c80d7d012819_29 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二十五条（节选）　严禁将下列盐产品作为食盐销售：（一）不符合食盐包装标准的盐产品；（二）原盐、加工盐、非碘盐、不合格碘盐；（三）土盐、硝盐、液体盐、平锅盐；（四）工业废渣、废液制盐；（五）其他不符合食盐质量标准的盐产品。
按项核对明列禁止
-/
def check_8dffd0848354_25 : Rule :=
  ⟨"严禁将下列盐产品作为食盐销售：", .ban, ["不符合食盐包装标准的盐产品", "原盐、加工盐、非碘盐、不合格碘盐", "土盐、硝盐、液体盐、平锅盐", "工业废渣、废液制盐", "其他不符合食盐质量标准的盐产品"]⟩
theorem rule_8dffd0848354_25 (i : Nat) (e : Evidence) :
    review check_8dffd0848354_25 i e = positive check_8dffd0848354_25.mode ↔
    e.scope check_8dffd0848354_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8dffd0848354_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8dffd0848354_25 i e
example : tests check_8dffd0848354_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十四条（节选）　对列入失信联合惩戒对象名单的信用主体，国家机关除采取第三十二条惩戒措施外，还应当依照法律、行政法规的规定采取以下惩戒措施：（一）限制参加政府采购，政府投资项目招标投标，国有土地招标、拍卖、挂牌等公共资源交易活动；（二）实施市场和行业禁入或者退出措施；（三）限制参与基础设施和公共事业特许经营活动；（四）限制高消费；（五）限制开展相关金融业务；（六）限制相关任职资格；（七）限制享受相关公共服务或者政策性扶持资助政策；（八）撤销相关荣誉称号；（九）国家和本省规定的其他惩戒措施。
按项核对办理要求
-/
def check_d26d6050f7b1_34 : Rule :=
  ⟨"对列入失信联合惩戒对象名单的信用主体，国家机关除采取第三十二条惩戒措施外，还应当依照法律、行政法规的规定采取以下惩戒措施：", .duty, ["限制参加政府采购，政府投资项目招标投标，国有土地招标、拍卖、挂牌等公共资源交易活动", "实施市场和行业禁入或者退出措施", "限制参与基础设施和公共事业特许经营活动", "限制高消费", "限制开展相关金融业务", "限制相关任职资格", "限制享受相关公共服务或者政策性扶持资助政策", "撤销相关荣誉称号", "国家和本省规定的其他惩戒措施"]⟩
theorem rule_d26d6050f7b1_34 (i : Nat) (e : Evidence) :
    review check_d26d6050f7b1_34 i e = positive check_d26d6050f7b1_34.mode ↔
    e.scope check_d26d6050f7b1_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d26d6050f7b1_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d26d6050f7b1_34 i e
example : tests check_d26d6050f7b1_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第五条（节选）　人大街道工委根据县级人大常委会的安排，协助做好下列工作：（一）组织县级人大代表听取街道办事处和县级人民政府有关部门派驻街道工作机构的工作报告；（二）组织县级人大代表对法律、法规在街道辖区内实施情况开展执法检查；（三）组织县级人大代表对街道预算和国有资产管理工作进行监督；（四）组织县级人大代表开展视察和专题调研，向县级人大常委会提出意见和建议；（五）组织县级人大代表对街道办事处和县级人民政府有关部门派驻街道工作机构的工作开展评议；（六）组织县级人大代表向原选区选民报告履职情况，按照规定做好代表履职登记工作；（七）办理街道辖区内的县级人大代表的选举、罢免、补选等有关工作；（八）县级人大常委会安排的其他工作。
按项核对列明工作
-/
def check_b24ce65ddeb5_5 : Rule :=
  ⟨"人大街道工委根据县级人大常委会的安排，协助做好下列工作：", .task, ["组织县级人大代表听取街道办事处和县级人民政府有关部门派驻街道工作机构的工作报告", "组织县级人大代表对法律、法规在街道辖区内实施情况开展执法检查", "组织县级人大代表对街道预算和国有资产管理工作进行监督", "组织县级人大代表开展视察和专题调研，向县级人大常委会提出意见和建议", "组织县级人大代表对街道办事处和县级人民政府有关部门派驻街道工作机构的工作开展评议", "组织县级人大代表向原选区选民报告履职情况，按照规定做好代表履职登记工作", "办理街道辖区内的县级人大代表的选举、罢免、补选等有关工作", "县级人大常委会安排的其他工作"]⟩
theorem rule_b24ce65ddeb5_5 (i : Nat) (e : Evidence) :
    review check_b24ce65ddeb5_5 i e = positive check_b24ce65ddeb5_5.mode ↔
    e.scope check_b24ce65ddeb5_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b24ce65ddeb5_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b24ce65ddeb5_5 i e
example : tests check_b24ce65ddeb5_5 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第十九条（节选）　县级以上人民政府应当按照有关规定对见义勇为人员给予下列单项或者多项奖励：（一）通报嘉奖；（二）颁发奖金；（三）授予荣誉称号；（四）其他奖励。
按项核对办理要求
-/
def check_2ddc3bb664dd_19 : Rule :=
  ⟨"县级以上人民政府应当按照有关规定对见义勇为人员给予下列单项或者多项奖励：", .duty, ["通报嘉奖", "颁发奖金", "授予荣誉称号", "其他奖励"]⟩
theorem rule_2ddc3bb664dd_19 (i : Nat) (e : Evidence) :
    review check_2ddc3bb664dd_19 i e = positive check_2ddc3bb664dd_19.mode ↔
    e.scope check_2ddc3bb664dd_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ddc3bb664dd_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ddc3bb664dd_19 i e
example : tests check_2ddc3bb664dd_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第十四条（节选）　鼓励单位和个人通过下列方式参与豫剧保护传承发展：（一）举办豫剧演出、提供设施场所、赞助豫剧活动和支持豫剧传播推广等；（二）整理、翻译、出版豫剧文献、典籍和影（音）像等；（三）捐赠豫剧相关文献档案、影音资料和实物等；（四）参与豫剧保护传承发展的其他活动。
按项核对政策支持
-/
def check_53b46cfad359_14 : Rule :=
  ⟨"鼓励单位和个人通过下列方式参与豫剧保护传承发展：", .support, ["举办豫剧演出、提供设施场所、赞助豫剧活动和支持豫剧传播推广等", "整理、翻译、出版豫剧文献、典籍和影（音）像等", "捐赠豫剧相关文献档案、影音资料和实物等", "参与豫剧保护传承发展的其他活动"]⟩
theorem rule_53b46cfad359_14 (i : Nat) (e : Evidence) :
    review check_53b46cfad359_14 i e = positive check_53b46cfad359_14.mode ↔
    e.scope check_53b46cfad359_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53b46cfad359_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53b46cfad359_14 i e
example : tests check_53b46cfad359_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第三十四条（节选）　县级以上人民政府及其文化主管部门根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和保护单位开展传承、传播活动：（一）提供必要的传承场所；（二）提供代表性传承人补助费，提供必要的经费资助其开展授徒、传艺、交流等活动；（三）支持其参与社会公益性活动；（四）资助有关技艺资料的整理、出版；（五）资助非物质文化遗产传承基地建设；（六）支持其开展传承、传播活动的其他措施。
按项核对政策支持
-/
def check_29e69fa4323d_34 : Rule :=
  ⟨"县级以上人民政府及其文化主管部门根据需要，采取下列措施，支持非物质文化遗产代表性项目的代表性传承人和保护单位开展传承、传播活动：", .support, ["提供必要的传承场所", "提供代表性传承人补助费，提供必要的经费资助其开展授徒、传艺、交流等活动", "支持其参与社会公益性活动", "资助有关技艺资料的整理、出版", "资助非物质文化遗产传承基地建设", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_29e69fa4323d_34 (i : Nat) (e : Evidence) :
    review check_29e69fa4323d_34 i e = positive check_29e69fa4323d_34.mode ↔
    e.scope check_29e69fa4323d_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29e69fa4323d_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29e69fa4323d_34 i e
example : tests check_29e69fa4323d_34 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三十一条（节选）　禁止采用下列手段，故意不交纳或者少交纳车辆通行费：（一）屏蔽、调换通行卡或者使用伪造的通行卡；（二）使用伪造、变造的通行费优惠证明文件；（三）冒充享受通行费减免政策车辆；（四）以非法方式妨碍计量器具正常计重或者干扰联网收费系统正常运行；（五）其他故意不交纳或者少交纳车辆通行费的手段。
按项核对明列禁止
-/
def check_36a9e4726305_31 : Rule :=
  ⟨"禁止采用下列手段，故意不交纳或者少交纳车辆通行费：", .ban, ["屏蔽、调换通行卡或者使用伪造的通行卡", "使用伪造、变造的通行费优惠证明文件", "冒充享受通行费减免政策车辆", "以非法方式妨碍计量器具正常计重或者干扰联网收费系统正常运行", "其他故意不交纳或者少交纳车辆通行费的手段"]⟩
theorem rule_36a9e4726305_31 (i : Nat) (e : Evidence) :
    review check_36a9e4726305_31 i e = positive check_36a9e4726305_31.mode ↔
    e.scope check_36a9e4726305_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36a9e4726305_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36a9e4726305_31 i e
example : tests check_36a9e4726305_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
