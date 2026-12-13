import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第二十四条（节选）　有下列情形之一时，价格主管部门可以采取公告、会议、书面通知、约谈等方式，提醒告诫相关单位和个人应当履行的价格义务和可能承担的法律责任:（一）重要商品和服务价格显著上涨或者可能显著上涨的；（二）市场价格总水平出现剧烈波动等异常状态的；（三）价格举报问题集中或者呈上升趋势的；（四）出现社会反映强烈的价格、收费问题的；（五）价格、收费政策出台或者变动的。
择一事由和适用性核对
-/
def check_236e3f1c5b66_24 : Rule :=
  ⟨"有下列情形之一时，价格主管部门可以采取公告、会议、书面通知、约谈等方式，提醒告诫相关单位和个人应当履行的价格义务和可能承担的法律责任:", .trigger, "重要商品和服务价格显著上涨或者可能显著上涨的", "市场价格总水平出现剧烈波动等异常状态的", ["价格举报问题集中或者呈上升趋势的",
   "出现社会反映强烈的价格、收费问题的",
   "价格、收费政策出台或者变动的"]⟩
theorem rule_236e3f1c5b66_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_236e3f1c5b66_24 s xs = hit check_236e3f1c5b66_24.mode ↔
      s = .yes ∧ xs.length = count check_236e3f1c5b66_24 ∧ witness check_236e3f1c5b66_24.mode ∈ xs :=
  hit_iff check_236e3f1c5b66_24 s xs
example : tests check_236e3f1c5b66_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第三十六条（节选）　地方性法规有下列情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_031b63057dbd_36 : Rule :=
  ⟨"地方性法规有下列情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_031b63057dbd_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_031b63057dbd_36 s xs = hit check_031b63057dbd_36.mode ↔
      s = .yes ∧ xs.length = count check_031b63057dbd_36 ∧ witness check_031b63057dbd_36.mode ∈ xs :=
  hit_iff check_031b63057dbd_36 s xs
example : tests check_031b63057dbd_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第二十八条（节选）　有下列情形之一的，乘客有权拒绝支付车费:（一）巡游车不按照规定使用计程计价设备、高于规定标准收费，或者网约车高于公布标准收费的；（二）不能提供符合规定的车费发票的；（三）不将乘客送至目的地的；（四）未经乘客同意招揽他人同乘的。
择一事由和适用性核对
-/
def check_ad6801cd932a_28 : Rule :=
  ⟨"有下列情形之一的，乘客有权拒绝支付车费:", .trigger, "巡游车不按照规定使用计程计价设备、高于规定标准收费，或者网约车高于公布标准收费的", "不能提供符合规定的车费发票的", ["不将乘客送至目的地的",
   "未经乘客同意招揽他人同乘的"]⟩
theorem rule_ad6801cd932a_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ad6801cd932a_28 s xs = hit check_ad6801cd932a_28.mode ↔
      s = .yes ∧ xs.length = count check_ad6801cd932a_28 ∧ witness check_ad6801cd932a_28.mode ∈ xs :=
  hit_iff check_ad6801cd932a_28 s xs
example : tests check_ad6801cd932a_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十四条（节选）　志愿者享有以下权利:（一）获得志愿服务的相关信息;（二）参加从事志愿服务所需的培训;（三）获得参加志愿服务所需的保障;（四）请求志愿服务组织帮助解决志愿服务中遇到的困难;（五）其他依法享有的权利。
逐项权利行使核对
-/
def check_7c01f934b1eb_14 : Rule :=
  ⟨"志愿者享有以下权利:", .right, "获得志愿服务的相关信息", "参加从事志愿服务所需的培训", ["获得参加志愿服务所需的保障",
   "请求志愿服务组织帮助解决志愿服务中遇到的困难",
   "其他依法享有的权利"]⟩
theorem rule_7c01f934b1eb_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7c01f934b1eb_14 s xs = hit check_7c01f934b1eb_14.mode ↔
      s = .yes ∧ xs.length = count check_7c01f934b1eb_14 ∧ witness check_7c01f934b1eb_14.mode ∈ xs :=
  hit_iff check_7c01f934b1eb_14 s xs
example : tests check_7c01f934b1eb_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十五条（节选）　志愿者应当履行以下义务:（一）履行志愿服务承诺;（二）不泄露在参与志愿服务活动过程中知悉的商业秘密、个人隐私和其他依法受保护的信息;（三）不得向志愿服务对象收取、变相收取报酬;（四）不损害志愿服务组织、志愿者的声誉和形象;（五）其他依法应当承担的义务。
逐项履行和适用性核对
-/
def check_7c01f934b1eb_15 : Rule :=
  ⟨"志愿者应当履行以下义务:", .joint, "履行志愿服务承诺", "不泄露在参与志愿服务活动过程中知悉的商业秘密、个人隐私和其他依法受保护的信息", ["不得向志愿服务对象收取、变相收取报酬",
   "不损害志愿服务组织、志愿者的声誉和形象",
   "其他依法应当承担的义务"]⟩
theorem rule_7c01f934b1eb_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7c01f934b1eb_15 s xs = hit check_7c01f934b1eb_15.mode ↔
      s = .yes ∧ xs.length = count check_7c01f934b1eb_15 ∧ witness check_7c01f934b1eb_15.mode ∈ xs :=
  hit_iff check_7c01f934b1eb_15 s xs
example : tests check_7c01f934b1eb_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第二十一条（节选）　志愿服务组织组织开展的志愿服务活动,有下列情形之一的,应当签订书面协议:（一）对人身安全、身心健康有一定风险的;（二）连续半个月以上专项服务的;（三）为大型社会活动提供志愿服务的;（四）派遣志愿者在本市行政区域以外开展志愿服务的。
择一事由和适用性核对
-/
def check_7c01f934b1eb_21 : Rule :=
  ⟨"志愿服务组织组织开展的志愿服务活动,有下列情形之一的,应当签订书面协议:", .trigger, "对人身安全、身心健康有一定风险的", "连续半个月以上专项服务的", ["为大型社会活动提供志愿服务的",
   "派遣志愿者在本市行政区域以外开展志愿服务的"]⟩
theorem rule_7c01f934b1eb_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7c01f934b1eb_21 s xs = hit check_7c01f934b1eb_21.mode ↔
      s = .yes ∧ xs.length = count check_7c01f934b1eb_21 ∧ witness check_7c01f934b1eb_21.mode ∈ xs :=
  hit_iff check_7c01f934b1eb_21 s xs
example : tests check_7c01f934b1eb_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第二十八条（节选）　教练员应当按照核定的准教类别从事教学工作，并遵守下列执教规范：（一）如实填写教学日志和培训记录；（二）从事教学活动时，随身携带执教证件；（三）从事场地驾驶培训应当随车或者现场执教，从事道路驾驶培训应当随车执教；（四）教学车辆运行中，不得允许非教练员乘坐副驾驶位置；（五）不得索取、收受学员财物或者向学员谋取其他利益；（六）不得协助学员采取不正当手段参加机动车驾驶证考试；（七）法律、法规规定的其他规范。
逐项履行和适用性核对
-/
def check_9b9ed1827e16_28 : Rule :=
  ⟨"教练员应当按照核定的准教类别从事教学工作，并遵守下列执教规范：", .joint, "如实填写教学日志和培训记录", "从事教学活动时，随身携带执教证件", ["从事场地驾驶培训应当随车或者现场执教，从事道路驾驶培训应当随车执教",
   "教学车辆运行中，不得允许非教练员乘坐副驾驶位置",
   "不得索取、收受学员财物或者向学员谋取其他利益",
   "不得协助学员采取不正当手段参加机动车驾驶证考试",
   "法律、法规规定的其他规范"]⟩
theorem rule_9b9ed1827e16_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9b9ed1827e16_28 s xs = hit check_9b9ed1827e16_28.mode ↔
      s = .yes ∧ xs.length = count check_9b9ed1827e16_28 ∧ witness check_9b9ed1827e16_28.mode ∈ xs :=
  hit_iff check_9b9ed1827e16_28 s xs
example : tests check_9b9ed1827e16_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四十四条（节选）　经批准从事河道采砂的，应当服从河道主管机关的监督管理，并遵守下列规定：（一）按照采砂许可证规定的范围开采，不得扩大开采范围和深度；（二）不得在禁采区、禁采期从事采砂作业；（三）不得改变河势、损坏水工程、破坏水生态环境；（四）不得伪造、转让、涂改、出借或者出租河道采砂许可证。
逐项履行和适用性核对
-/
def check_a4849ce809c9_44 : Rule :=
  ⟨"经批准从事河道采砂的，应当服从河道主管机关的监督管理，并遵守下列规定：", .joint, "按照采砂许可证规定的范围开采，不得扩大开采范围和深度", "不得在禁采区、禁采期从事采砂作业", ["不得改变河势、损坏水工程、破坏水生态环境",
   "不得伪造、转让、涂改、出借或者出租河道采砂许可证"]⟩
theorem rule_a4849ce809c9_44 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a4849ce809c9_44 s xs = hit check_a4849ce809c9_44.mode ↔
      s = .yes ∧ xs.length = count check_a4849ce809c9_44 ∧ witness check_a4849ce809c9_44.mode ∈ xs :=
  hit_iff check_a4849ce809c9_44 s xs
example : tests check_a4849ce809c9_44 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二十一条（节选）　从事捕捞作业的单位和个人应当遵守下列规定:（一）遵守国家有关保护渔业资源的规定和渔船作业规范;（二）随船携带捕捞许可证等有关证件,并按照捕捞许可证规定的作业类型、场所、时限、捕捞限额和渔具的种类、规格及数量进行作业;（三）在渔港、渔业码头卸售渔获物;（四）大中型渔船应当填写渔捞日志。
逐项履行和适用性核对
-/
def check_0072a0012f50_21 : Rule :=
  ⟨"从事捕捞作业的单位和个人应当遵守下列规定:", .joint, "遵守国家有关保护渔业资源的规定和渔船作业规范", "随船携带捕捞许可证等有关证件,并按照捕捞许可证规定的作业类型、场所、时限、捕捞限额和渔具的种类、规格及数量进行作业", ["在渔港、渔业码头卸售渔获物",
   "大中型渔船应当填写渔捞日志"]⟩
theorem rule_0072a0012f50_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0072a0012f50_21 s xs = hit check_0072a0012f50_21.mode ↔
      s = .yes ∧ xs.length = count check_0072a0012f50_21 ∧ witness check_0072a0012f50_21.mode ∈ xs :=
  hit_iff check_0072a0012f50_21 s xs
example : tests check_0072a0012f50_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第三十九条（节选）　业主委员会成员有下列情形之一的，其成员资格自情形发生之日起自然终止，由业主委员会在物业管理区域内公示，并报业主大会备案：（一）不再是本物业管理区域内业主的；（二）以书面形式向业主委员会提出辞职的；（三）因健康等原因无法履行职责的。
择一事由和适用性核对
-/
def check_8eaa158c8689_39 : Rule :=
  ⟨"业主委员会成员有下列情形之一的，其成员资格自情形发生之日起自然终止，由业主委员会在物业管理区域内公示，并报业主大会备案：", .trigger, "不再是本物业管理区域内业主的", "以书面形式向业主委员会提出辞职的", ["因健康等原因无法履行职责的"]⟩
theorem rule_8eaa158c8689_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8eaa158c8689_39 s xs = hit check_8eaa158c8689_39.mode ↔
      s = .yes ∧ xs.length = count check_8eaa158c8689_39 ∧ witness check_8eaa158c8689_39.mode ∈ xs :=
  hit_iff check_8eaa158c8689_39 s xs
example : tests check_8eaa158c8689_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第十六条（节选）　市人民政府财政部门应当在市人民代表大会会议举行的三十日前，将市级预算草案的初步方案及上一年预算执行情况提交市人民代表大会财政经济委员会进行初步审查，并提供下列材料：（一）上一年预算执行情况和本年度预算草案的报告；（二）一般公共预算收支表、政府性基金预算收支表、国有资本经营预算收支表、社会保险基金预算收支表；（三）市级部门预算表、市级部门预算重点项目绩效目标表；（四）重大政府投资计划和重大投资项目预算表、绩效目标表及其说明；（五）税收返还、财政补助和转移支付预算表；（六）政府债务的规模、结构、用途和偿还情况表；（七）市人民代表大会财政经济委员会要求提供的其他材料。
逐项履行和适用性核对
-/
def check_b6efe121ab1a_16 : Rule :=
  ⟨"市人民政府财政部门应当在市人民代表大会会议举行的三十日前，将市级预算草案的初步方案及上一年预算执行情况提交市人民代表大会财政经济委员会进行初步审查，并提供下列材料：", .joint, "上一年预算执行情况和本年度预算草案的报告", "一般公共预算收支表、政府性基金预算收支表、国有资本经营预算收支表、社会保险基金预算收支表", ["市级部门预算表、市级部门预算重点项目绩效目标表",
   "重大政府投资计划和重大投资项目预算表、绩效目标表及其说明",
   "税收返还、财政补助和转移支付预算表",
   "政府债务的规模、结构、用途和偿还情况表",
   "市人民代表大会财政经济委员会要求提供的其他材料"]⟩
theorem rule_b6efe121ab1a_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b6efe121ab1a_16 s xs = hit check_b6efe121ab1a_16.mode ↔
      s = .yes ∧ xs.length = count check_b6efe121ab1a_16 ∧ witness check_b6efe121ab1a_16.mode ∈ xs :=
  hit_iff check_b6efe121ab1a_16 s xs
example : tests check_b6efe121ab1a_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
