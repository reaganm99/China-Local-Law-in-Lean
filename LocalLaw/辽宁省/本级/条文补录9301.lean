import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第四条（节选）　代表议案的内容，应当属于以下有关事项：（一）制定或者修订地方性法规；（二）保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，保证国家计划和国家预算的执行；（三）本行政区域内的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作的重大事项；（四）改变或者撤销省人民代表大会常务委员会不适当的决议，撤销省人民政府的不适当的规章、决定和命令；（五）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，保护各种经济组织的合法权益，维护社会秩序；（六）保障公民的人身权利、民主权利和其他权利，保障少数民族的权利，保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利；（七）省人民代表大会职权范围内的其他事项。
按项核对办理要求
-/
def check_a0b54798f6c9_4 : Rule :=
  ⟨"代表议案的内容，应当属于以下有关事项：", .duty, ["制定或者修订地方性法规", "保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，保证国家计划和国家预算的执行", "本行政区域内的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作的重大事项", "改变或者撤销省人民代表大会常务委员会不适当的决议，撤销省人民政府的不适当的规章、决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，保护各种经济组织的合法权益，维护社会秩序", "保障公民的人身权利、民主权利和其他权利，保障少数民族的权利，保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利", "省人民代表大会职权范围内的其他事项"]⟩
theorem rule_a0b54798f6c9_4 (i : Nat) (e : Evidence) :
    review check_a0b54798f6c9_4 i e = positive check_a0b54798f6c9_4.mode ↔
    e.scope check_a0b54798f6c9_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0b54798f6c9_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0b54798f6c9_4 i e
example : tests check_a0b54798f6c9_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十五条（节选）　省人民代表大会有关专门委员会关于代表议案审议意见的报告，应当提出以下处理意见：（一）建议将代表议案列入下一次省人民代表大会会议议程；（二）建议将代表议案列入常务委员会会议议程。
按项核对办理要求
-/
def check_a0b54798f6c9_15 : Rule :=
  ⟨"省人民代表大会有关专门委员会关于代表议案审议意见的报告，应当提出以下处理意见：", .duty, ["建议将代表议案列入下一次省人民代表大会会议议程", "建议将代表议案列入常务委员会会议议程"]⟩
theorem rule_a0b54798f6c9_15 (i : Nat) (e : Evidence) :
    review check_a0b54798f6c9_15 i e = positive check_a0b54798f6c9_15.mode ↔
    e.scope check_a0b54798f6c9_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0b54798f6c9_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0b54798f6c9_15 i e
example : tests check_a0b54798f6c9_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十一条（节选）　下列事项由省人民代表大会制定地方性法规：（一）规定本省特别重大事项的；（二）规定省人民代表大会及其常务委员会立法程序的；（三）对省人民代表大会的法定职责、议事规则等作出规定的；（四）其他必须由省人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_98337048664b_11 : Rule :=
  ⟨"下列事项由省人民代表大会制定地方性法规：", .legislation, ["规定本省特别重大事项的", "规定省人民代表大会及其常务委员会立法程序的", "对省人民代表大会的法定职责、议事规则等作出规定的", "其他必须由省人民代表大会制定地方性法规的"]⟩
theorem rule_98337048664b_11 (i : Nat) (e : Evidence) :
    review check_98337048664b_11 i e = positive check_98337048664b_11.mode ↔
    e.scope check_98337048664b_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98337048664b_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_98337048664b_11 i e
example : tests check_98337048664b_11 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十四条（节选）　省人民代表大会常务委员会可以就下列事项制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本行政区域的实际情况作出具体规定的事项；（二）属于地方性事务需要作出规定的事项；（三）除立法法第十一条规定的只能制定法律的事项外，国家尚未制定法律或者行政法规的事项；（四）法律规定的其他由地方人民代表大会常务委员会作出规定的事项。
按项核对地方立法事项
-/
def check_98337048664b_24 : Rule :=
  ⟨"省人民代表大会常务委员会可以就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规的规定，需要根据本行政区域的实际情况作出具体规定的事项", "属于地方性事务需要作出规定的事项", "除立法法第十一条规定的只能制定法律的事项外，国家尚未制定法律或者行政法规的事项", "法律规定的其他由地方人民代表大会常务委员会作出规定的事项"]⟩
theorem rule_98337048664b_24 (i : Nat) (e : Evidence) :
    review check_98337048664b_24 i e = positive check_98337048664b_24.mode ↔
    e.scope check_98337048664b_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98337048664b_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_98337048664b_24 i e
example : tests check_98337048664b_24 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十三条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）省人民政府关于国有资产管理情况的报告；（五）常务委员会执法检查组提出的执法检查报告；（六）专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（七）省人民政府、省监察委员会、省高级人民法院、省人民检察院关于省人民代表大会代表建议、批评和意见办理情况的报告；（八）常务委员会法制工作委员会关于备案审查工作情况的报告；（九）其他报告。
按项核对审议与决定事项
-/
def check_fce6857bffaa_33 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于国有资产管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "省人民政府、省监察委员会、省高级人民法院、省人民检察院关于省人民代表大会代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_fce6857bffaa_33 (i : Nat) (e : Evidence) :
    review check_fce6857bffaa_33 i e = positive check_fce6857bffaa_33.mode ↔
    e.scope check_fce6857bffaa_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fce6857bffaa_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fce6857bffaa_33 i e
example : tests check_fce6857bffaa_33 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第九条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和大会秘书长名单草案；（三）决定列席人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_43e1d2b81e64_9 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和大会秘书长名单草案", "决定列席人员名单", "会议的其他准备事项"]⟩
theorem rule_43e1d2b81e64_9 (i : Nat) (e : Evidence) :
    review check_43e1d2b81e64_9 i e = positive check_43e1d2b81e64_9.mode ↔
    e.scope check_43e1d2b81e64_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43e1d2b81e64_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43e1d2b81e64_9 i e
example : tests check_43e1d2b81e64_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第十四条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）大会副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_43e1d2b81e64_14 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["大会副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_43e1d2b81e64_14 (i : Nat) (e : Evidence) :
    review check_43e1d2b81e64_14 i e = positive check_43e1d2b81e64_14.mode ↔
    e.scope check_43e1d2b81e64_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43e1d2b81e64_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43e1d2b81e64_14 i e
example : tests check_43e1d2b81e64_14 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十五条（节选）　经营者不得实施下列法律法规规定的扰乱市场竞争秩序，损害其他经营者或者消费者合法权益的不正当竞争行为：（一）实施混淆行为，引人误认为是他人商品、服务或者与他人存在特定联系；（二）采用财物或者其他手段贿赂相关单位或者个人，以谋取交易机会或者竞争优势；（三）直接或者帮助其他经营者对商品、服务作虚假或者引人误解的商业宣传，欺骗、误导消费者；（四）侵犯商业秘密；（五）进行违法有奖销售；（六）编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品或者服务声誉；（七）利用技术手段，通过影响用户选择、限流、屏蔽、商品下架等方式，妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行；（八）法律法规规定的其他扰乱市场竞争秩序，损害其他经营者或者消费者合法权益的不正当竞争行为。
按项核对明列禁止
-/
def check_88c94f584724_15 : Rule :=
  ⟨"经营者不得实施下列法律法规规定的扰乱市场竞争秩序，损害其他经营者或者消费者合法权益的不正当竞争行为：", .ban, ["实施混淆行为，引人误认为是他人商品、服务或者与他人存在特定联系", "采用财物或者其他手段贿赂相关单位或者个人，以谋取交易机会或者竞争优势", "直接或者帮助其他经营者对商品、服务作虚假或者引人误解的商业宣传，欺骗、误导消费者", "侵犯商业秘密", "进行违法有奖销售", "编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品或者服务声誉", "利用技术手段，通过影响用户选择、限流、屏蔽、商品下架等方式，妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行", "法律法规规定的其他扰乱市场竞争秩序，损害其他经营者或者消费者合法权益的不正当竞争行为"]⟩
theorem rule_88c94f584724_15 (i : Nat) (e : Evidence) :
    review check_88c94f584724_15 i e = positive check_88c94f584724_15.mode ↔
    e.scope check_88c94f584724_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88c94f584724_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_88c94f584724_15 i e
example : tests check_88c94f584724_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第二十条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织不得滥用行政权力实施下列排除、限制竞争行为：（一）限定或者变相限定单位或者个人经营、购买、使用其指定的经营者提供的商品或者服务；（二）通过与经营者签订合作协议、备忘录等方式，妨碍其他经营者进入相关市场或者对其他经营者实行不平等待遇；（三）妨碍商品或者服务在地区之间的自由流通；（四）排斥或者限制经营者参加招标投标、土地使用权出让、工程建设、房地产开发、金融信贷、物资采购等经济活动；（五）排斥或者限制、强制或者变相强制外地经营者在本地投资或者设立分支机构；（六）强制或者变相强制经营者从事法律规定的垄断行为；（七）制定含有排除、限制竞争内容的规定；（八）其他滥用行政权力排除、限制竞争行为。
按项核对明列禁止
-/
def check_88c94f584724_20 : Rule :=
  ⟨"行政机关和法律、法规授权的具有管理公共事务职能的组织不得滥用行政权力实施下列排除、限制竞争行为：", .ban, ["限定或者变相限定单位或者个人经营、购买、使用其指定的经营者提供的商品或者服务", "通过与经营者签订合作协议、备忘录等方式，妨碍其他经营者进入相关市场或者对其他经营者实行不平等待遇", "妨碍商品或者服务在地区之间的自由流通", "排斥或者限制经营者参加招标投标、土地使用权出让、工程建设、房地产开发、金融信贷、物资采购等经济活动", "排斥或者限制、强制或者变相强制外地经营者在本地投资或者设立分支机构", "强制或者变相强制经营者从事法律规定的垄断行为", "制定含有排除、限制竞争内容的规定", "其他滥用行政权力排除、限制竞争行为"]⟩
theorem rule_88c94f584724_20 (i : Nat) (e : Evidence) :
    review check_88c94f584724_20 i e = positive check_88c94f584724_20.mode ↔
    e.scope check_88c94f584724_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88c94f584724_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_88c94f584724_20 i e
example : tests check_88c94f584724_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第十三条（节选）　公路建设项目施工，按照下列规定报请批准：（一）国家确定的重点公路、国道和省道建设项目施工，由省交通运输主管部门批准；（二）县道的建设项目施工，由市交通运输主管部门批准；（三）乡道、村道的建设项目施工，由县交通运输主管部门批准。
按项核对办理规定
-/
def check_fd7c93069473_13 : Rule :=
  ⟨"公路建设项目施工，按照下列规定报请批准：", .standard, ["国家确定的重点公路、国道和省道建设项目施工，由省交通运输主管部门批准", "县道的建设项目施工，由市交通运输主管部门批准", "乡道、村道的建设项目施工，由县交通运输主管部门批准"]⟩
theorem rule_fd7c93069473_13 (i : Nat) (e : Evidence) :
    review check_fd7c93069473_13 i e = positive check_fd7c93069473_13.mode ↔
    e.scope check_fd7c93069473_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd7c93069473_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd7c93069473_13 i e
example : tests check_fd7c93069473_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第二十六条（节选）　超过公路或者公路桥梁限载标准的车辆确需行驶的，承运人应当持说明运输货物名称、重量、外廓尺寸和运输的起止地点、运输线路的书面材料和运输车辆的技术档案材料，向公路管理机构提出书面申请，公路管理机构按照下列规定核发《超限运输车辆通行证》：（一）跨省、设区的市行政区域运输的，由省公路管理机构核发；（二）跨县、区行政区域运输的，由设区的市公路管理机构核发。
按项核对办理要求
-/
def check_fd7c93069473_26 : Rule :=
  ⟨"超过公路或者公路桥梁限载标准的车辆确需行驶的，承运人应当持说明运输货物名称、重量、外廓尺寸和运输的起止地点、运输线路的书面材料和运输车辆的技术档案材料，向公路管理机构提出书面申请，公路管理机构按照下列规定核发《超限运输车辆通行证》：", .duty, ["跨省、设区的市行政区域运输的，由省公路管理机构核发", "跨县、区行政区域运输的，由设区的市公路管理机构核发"]⟩
theorem rule_fd7c93069473_26 (i : Nat) (e : Evidence) :
    review check_fd7c93069473_26 i e = positive check_fd7c93069473_26.mode ↔
    e.scope check_fd7c93069473_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd7c93069473_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd7c93069473_26 i e
example : tests check_fd7c93069473_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十七条（节选）　订立农业承包合同必须手续完备，并以标准文本的书面合同明确下列内容：（一）承包项目（资源的名称、品种、数量、地址、用途或者资产的名称、规格、牌号、数量、质量、价值、用途等）；（二）合同的起止时间；（三）承包方应当交付的承包金，以及因国家税收、价格政策发生较大变化调整承包金的办法；（四）承包经营方式；（五）双方当事人的权利、义务；（六）违约责任和奖惩办法；（七）双方约定的其他事项。
按项核对办理要求
-/
def check_77494c24e603_17 : Rule :=
  ⟨"订立农业承包合同必须手续完备，并以标准文本的书面合同明确下列内容：", .duty, ["承包项目（资源的名称、品种、数量、地址、用途或者资产的名称、规格、牌号、数量、质量、价值、用途等）", "合同的起止时间", "承包方应当交付的承包金，以及因国家税收、价格政策发生较大变化调整承包金的办法", "承包经营方式", "双方当事人的权利、义务", "违约责任和奖惩办法", "双方约定的其他事项"]⟩
theorem rule_77494c24e603_17 (i : Nat) (e : Evidence) :
    review check_77494c24e603_17 i e = positive check_77494c24e603_17.mode ↔
    e.scope check_77494c24e603_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_77494c24e603_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_77494c24e603_17 i e
example : tests check_77494c24e603_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第二十三条（节选）　农业承包合同在有效期内发生下列情形之一的，允许变更或者解除：（一）当事人双方协商同意，并且不因此损害国家利益和社会公共利益的；（二）由于不可抗力的原因，致使合同部分或者全部不能履行的；（三）承包的土地等自然资源被国家依法征用或者国家收回使用权的；（四）因生产、经营条件发生较大变化，承包方无力经营的；（五）因集体公益建设、发展生产等需要必须调整，报经县人民政府批准的；（六）承包方退出集体经济组织的。
按项核对择一事由
-/
def check_77494c24e603_23 : Rule :=
  ⟨"农业承包合同在有效期内发生下列情形之一的，允许变更或者解除：", .trigger, ["当事人双方协商同意，并且不因此损害国家利益和社会公共利益的", "由于不可抗力的原因，致使合同部分或者全部不能履行的", "承包的土地等自然资源被国家依法征用或者国家收回使用权的", "因生产、经营条件发生较大变化，承包方无力经营的", "因集体公益建设、发展生产等需要必须调整，报经县人民政府批准的", "承包方退出集体经济组织的"]⟩
theorem rule_77494c24e603_23 (i : Nat) (e : Evidence) :
    review check_77494c24e603_23 i e = positive check_77494c24e603_23.mode ↔
    e.scope check_77494c24e603_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_77494c24e603_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_77494c24e603_23 i e
example : tests check_77494c24e603_23 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第十五条（节选）　劳动监察按照下列程序执行：（一）告知用人单位劳动监察内容、要求和方法；（二）进入劳动场所，查阅、复制有关劳动管理的资料和询问有关人员，填写《劳动监察登记表》，必要时可以进行现场拍摄、录音；（三）制作现场检查、询问笔录。
按项核对办理规定
-/
def check_507fe8d4dca0_15 : Rule :=
  ⟨"劳动监察按照下列程序执行：", .standard, ["告知用人单位劳动监察内容、要求和方法", "进入劳动场所，查阅、复制有关劳动管理的资料和询问有关人员，填写《劳动监察登记表》，必要时可以进行现场拍摄、录音", "制作现场检查、询问笔录"]⟩
theorem rule_507fe8d4dca0_15 (i : Nat) (e : Evidence) :
    review check_507fe8d4dca0_15 i e = positive check_507fe8d4dca0_15.mode ↔
    e.scope check_507fe8d4dca0_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_507fe8d4dca0_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_507fe8d4dca0_15 i e
example : tests check_507fe8d4dca0_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第五条（节选）　街道人大工委根据县级人大常委会的安排和交办，做好下列工作：（一）组织街道辖区内的县级人大代表在街道辖区内开展视察和专题调研；（二）组织街道辖区内的县级人大代表听取街道办事处和县级其他国家机关派驻街道工作机构的专项工作报告；（三）组织街道辖区内的县级人大代表对法律、法规在街道辖区内的实施情况开展执法检查；（四）组织街道辖区内的县级人大代表向原选区选民报告履职情况，按照规定做好代表履职登记工作；（五）承担街道辖区内的县级人大代表选举、补选、罢免等有关具体工作；（六）办理县级人大常委会交办的其他工作。
按项核对列明工作
-/
def check_d6cbd0c27456_5 : Rule :=
  ⟨"街道人大工委根据县级人大常委会的安排和交办，做好下列工作：", .task, ["组织街道辖区内的县级人大代表在街道辖区内开展视察和专题调研", "组织街道辖区内的县级人大代表听取街道办事处和县级其他国家机关派驻街道工作机构的专项工作报告", "组织街道辖区内的县级人大代表对法律、法规在街道辖区内的实施情况开展执法检查", "组织街道辖区内的县级人大代表向原选区选民报告履职情况，按照规定做好代表履职登记工作", "承担街道辖区内的县级人大代表选举、补选、罢免等有关具体工作", "办理县级人大常委会交办的其他工作"]⟩
theorem rule_d6cbd0c27456_5 (i : Nat) (e : Evidence) :
    review check_d6cbd0c27456_5 i e = positive check_d6cbd0c27456_5.mode ↔
    e.scope check_d6cbd0c27456_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d6cbd0c27456_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d6cbd0c27456_5 i e
example : tests check_d6cbd0c27456_5 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第六条（节选）　下列规范性文件应当报送本级人民代表大会常务委员会备案：（一）省、市人民政府制定的规章；（二）省、市、县人民政府制定、发布或者以其办公厅（室）名义发布的决定、命令等规范性文件；（三）省、市、县监察委员会、人民法院、人民检察院制定或者会同有关国家机关制定的指导、规范监察、审判、检察工作的规范性文件；（四）其他依法应当报送备案的规范性文件。
按项核对办理要求
-/
def check_21c4442da8a2_6 : Rule :=
  ⟨"下列规范性文件应当报送本级人民代表大会常务委员会备案：", .duty, ["省、市人民政府制定的规章", "省、市、县人民政府制定、发布或者以其办公厅（室）名义发布的决定、命令等规范性文件", "省、市、县监察委员会、人民法院、人民检察院制定或者会同有关国家机关制定的指导、规范监察、审判、检察工作的规范性文件", "其他依法应当报送备案的规范性文件"]⟩
theorem rule_21c4442da8a2_6 (i : Nat) (e : Evidence) :
    review check_21c4442da8a2_6 i e = positive check_21c4442da8a2_6.mode ↔
    e.scope check_21c4442da8a2_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21c4442da8a2_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_21c4442da8a2_6 i e
example : tests check_21c4442da8a2_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第七条（节选）　下列规范性文件应当报送上一级人民代表大会常务委员会备案：（一）市人民政府制定的规章；（二）市、县人民代表大会及其常务委员会作出的决议、决定等规范性文件；（三）乡（镇）人民代表大会作出的决议、决定等规范性文件；（四）其他依法应当报送备案的规范性文件。
按项核对办理要求
-/
def check_21c4442da8a2_7 : Rule :=
  ⟨"下列规范性文件应当报送上一级人民代表大会常务委员会备案：", .duty, ["市人民政府制定的规章", "市、县人民代表大会及其常务委员会作出的决议、决定等规范性文件", "乡（镇）人民代表大会作出的决议、决定等规范性文件", "其他依法应当报送备案的规范性文件"]⟩
theorem rule_21c4442da8a2_7 (i : Nat) (e : Evidence) :
    review check_21c4442da8a2_7 i e = positive check_21c4442da8a2_7.mode ↔
    e.scope check_21c4442da8a2_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21c4442da8a2_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_21c4442da8a2_7 i e
example : tests check_21c4442da8a2_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第十四条（节选）　省、市、县人民代表大会常务委员会可以对下列规范性文件开展专项审查：（一）涉及党中央决策部署、国家重大改革和政策调整的；（二）涉及重要法律、法规实施的；（三）涉及人民群众切身利益和社会普遍关注的重大问题的；（四）上级人民代表大会及其常务委员会要求开展专项审查的；（五）发现某一领域的规范性文件存在共性问题的；（六）其他需要进行专项审查的。
按项核对可选方式
-/
def check_21c4442da8a2_14 : Rule :=
  ⟨"省、市、县人民代表大会常务委员会可以对下列规范性文件开展专项审查：", .option, ["涉及党中央决策部署、国家重大改革和政策调整的", "涉及重要法律、法规实施的", "涉及人民群众切身利益和社会普遍关注的重大问题的", "上级人民代表大会及其常务委员会要求开展专项审查的", "发现某一领域的规范性文件存在共性问题的", "其他需要进行专项审查的"]⟩
theorem rule_21c4442da8a2_14 (i : Nat) (e : Evidence) :
    review check_21c4442da8a2_14 i e = positive check_21c4442da8a2_14.mode ↔
    e.scope check_21c4442da8a2_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21c4442da8a2_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_21c4442da8a2_14 i e
example : tests check_21c4442da8a2_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第二条（节选）　省人民政府及其有关部门和市、县（含县级市、区，下同）人民政府优先安排和支持下列项目的实施：（一）对经济社会发展有重大促进作用，有利于促进科技与经济的结合，能形成整体优势，明显提高产业技术水平和经济效益的；（二）有利于调整经济结构、产业结构、产品结构，培育新兴产业，形成支柱产业、优质产品，具有国际经济竞争能力的；（三）合理开发和利用资源、节约能源、提高效益、降低消耗以及防治环境污染的；（四）科技含量高、市场容量大，对形成高新技术产业或者战略性新兴产业有明显效果的；（五）拥有自主知识产权和核心技术，对推动老工业基地产业技术改造作用大的；（六）促进高产、优质、高效农业和农村经济发展的；（七）加快少数民族地区、贫困地区社会经济发展的。
按项核对政策支持
-/
def check_41c39ffe8a20_2 : Rule :=
  ⟨"省人民政府及其有关部门和市、县（含县级市、区，下同）人民政府优先安排和支持下列项目的实施：", .support, ["对经济社会发展有重大促进作用，有利于促进科技与经济的结合，能形成整体优势，明显提高产业技术水平和经济效益的", "有利于调整经济结构、产业结构、产品结构，培育新兴产业，形成支柱产业、优质产品，具有国际经济竞争能力的", "合理开发和利用资源、节约能源、提高效益、降低消耗以及防治环境污染的", "科技含量高、市场容量大，对形成高新技术产业或者战略性新兴产业有明显效果的", "拥有自主知识产权和核心技术，对推动老工业基地产业技术改造作用大的", "促进高产、优质、高效农业和农村经济发展的", "加快少数民族地区、贫困地区社会经济发展的"]⟩
theorem rule_41c39ffe8a20_2 (i : Nat) (e : Evidence) :
    review check_41c39ffe8a20_2 i e = positive check_41c39ffe8a20_2.mode ↔
    e.scope check_41c39ffe8a20_2.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41c39ffe8a20_2 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_41c39ffe8a20_2 i e
example : tests check_41c39ffe8a20_2 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第七十一条（节选）　常务委员会行使监督职权中的下列事项，应当向本级人民代表大会代表通报并依法向社会公布：（一）常务委员会年度监督工作计划；（二）常务委员会听取和审议的专项工作报告、财政经济工作监督有关报告、执法检查报告、专题调研报告；（三）常务委员会组成人员对报告的审议意见；（四）人民政府、监察委员会、人民法院或者人民检察院对常务委员会审议意见研究处理情况的报告；（五）常务委员会作出的决议；（六）人民政府、监察委员会、人民法院或者人民检察院对常务委员会决议执行情况的报告；（七）其他应当通报或者公布的事项。
按项核对办理要求
-/
def check_2f9819b82902_71 : Rule :=
  ⟨"常务委员会行使监督职权中的下列事项，应当向本级人民代表大会代表通报并依法向社会公布：", .duty, ["常务委员会年度监督工作计划", "常务委员会听取和审议的专项工作报告、财政经济工作监督有关报告、执法检查报告、专题调研报告", "常务委员会组成人员对报告的审议意见", "人民政府、监察委员会、人民法院或者人民检察院对常务委员会审议意见研究处理情况的报告", "常务委员会作出的决议", "人民政府、监察委员会、人民法院或者人民检察院对常务委员会决议执行情况的报告", "其他应当通报或者公布的事项"]⟩
theorem rule_2f9819b82902_71 (i : Nat) (e : Evidence) :
    review check_2f9819b82902_71 i e = positive check_2f9819b82902_71.mode ↔
    e.scope check_2f9819b82902_71.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2f9819b82902_71 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2f9819b82902_71 i e
example : tests check_2f9819b82902_71 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第十条（节选）　按照国土空间规划，开发未确定使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，开发单位或者个人应当向自然资源主管部门提出申请，按照下列规定批准：（一）一次性开发土地三十公顷以下的，由县人民政府批准；（二）一次性开发土地超过三十公顷不满一百公顷的，由市人民政府批准；（三）一次性开发土地一百公顷以上的，由省人民政府批准。
按项核对办理要求
-/
def check_95eea9813571_10 : Rule :=
  ⟨"按照国土空间规划，开发未确定使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，开发单位或者个人应当向自然资源主管部门提出申请，按照下列规定批准：", .duty, ["一次性开发土地三十公顷以下的，由县人民政府批准", "一次性开发土地超过三十公顷不满一百公顷的，由市人民政府批准", "一次性开发土地一百公顷以上的，由省人民政府批准"]⟩
theorem rule_95eea9813571_10 (i : Nat) (e : Evidence) :
    review check_95eea9813571_10 i e = positive check_95eea9813571_10.mode ↔
    e.scope check_95eea9813571_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95eea9813571_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95eea9813571_10 i e
example : tests check_95eea9813571_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第十九条（节选）　因乡镇企业、乡（镇）村公共设施、公益事业等乡村建设，需要使用除国务院批准外的农民集体所有土地的，应当符合国土空间规划要求，按照下列规定报经批准：（一）占地二公顷以下的，由县人民政府批准；（二）占地超过二公顷的，由市人民政府批准。
按项核对办理要求
-/
def check_95eea9813571_19 : Rule :=
  ⟨"因乡镇企业、乡（镇）村公共设施、公益事业等乡村建设，需要使用除国务院批准外的农民集体所有土地的，应当符合国土空间规划要求，按照下列规定报经批准：", .duty, ["占地二公顷以下的，由县人民政府批准", "占地超过二公顷的，由市人民政府批准"]⟩
theorem rule_95eea9813571_19 (i : Nat) (e : Evidence) :
    review check_95eea9813571_19 i e = positive check_95eea9813571_19.mode ↔
    e.scope check_95eea9813571_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95eea9813571_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95eea9813571_19 i e
example : tests check_95eea9813571_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二十条（节选）　农村村民新建住宅，宅基地的用地标准按照下列规定执行：（一）人均耕地超过六百六十七平方米的村，每户不得超过三百平方米；（二）人均耕地六百六十七平方米以下的村，每户不得超过二百平方米。
按项核对办理规定
-/
def check_95eea9813571_20 : Rule :=
  ⟨"农村村民新建住宅，宅基地的用地标准按照下列规定执行：", .standard, ["人均耕地超过六百六十七平方米的村，每户不得超过三百平方米", "人均耕地六百六十七平方米以下的村，每户不得超过二百平方米"]⟩
theorem rule_95eea9813571_20 (i : Nat) (e : Evidence) :
    review check_95eea9813571_20 i e = positive check_95eea9813571_20.mode ↔
    e.scope check_95eea9813571_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95eea9813571_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_95eea9813571_20 i e
example : tests check_95eea9813571_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第七条（节选）　防洪规划按照下列规定制定：（一）流域面积1000平方公里以下的小型河流，由县水行政主管部门会同有关部门编制，报县人民政府批准，并报市水行政主管部门备案；（二）流域面积1000平方公里以上5000平方公里以下的中型河流，由市水行政主管部门会同有关部门和有关地区编制，报市人民政府批准，并报省水行政主管部门备案；（三）流域面积5000平方公里以上的大型河流（不含鸭绿江、辽河），由省水行政主管部门会同有关部门和有关地区编制，报省人民政府批准，并报国务院水行政主管部门备案；（四）跨市、跨县河流，分别由有关市或者县水行政主管部门会同有关部门编制，经有关市或者县人民政府审查提出意见后，报省或者市水行政主管部门批准；（五）鸭绿江、辽河、跨省河流以及城市防洪规划，按照《防洪法》第十条规定制定。
按项核对办理规定
-/
def check_74cae7631d21_7 : Rule :=
  ⟨"防洪规划按照下列规定制定：", .standard, ["流域面积1000平方公里以下的小型河流，由县水行政主管部门会同有关部门编制，报县人民政府批准，并报市水行政主管部门备案", "流域面积1000平方公里以上5000平方公里以下的中型河流，由市水行政主管部门会同有关部门和有关地区编制，报市人民政府批准，并报省水行政主管部门备案", "流域面积5000平方公里以上的大型河流（不含鸭绿江、辽河），由省水行政主管部门会同有关部门和有关地区编制，报省人民政府批准，并报国务院水行政主管部门备案", "跨市、跨县河流，分别由有关市或者县水行政主管部门会同有关部门编制，经有关市或者县人民政府审查提出意见后，报省或者市水行政主管部门批准", "鸭绿江、辽河、跨省河流以及城市防洪规划，按照《防洪法》第十条规定制定"]⟩
theorem rule_74cae7631d21_7 (i : Nat) (e : Evidence) :
    review check_74cae7631d21_7 i e = positive check_74cae7631d21_7.mode ↔
    e.scope check_74cae7631d21_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74cae7631d21_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74cae7631d21_7 i e
example : tests check_74cae7631d21_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第十七条（节选）　农村劳动者进城就业，享有下列与城镇劳动者平等的权利：（一）无偿获得公共就业服务；（二）获得职业培训，按照有关规定享受政府补贴；（三）自主创业、自谋职业人员按照有关规定享受优惠待遇；（四）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_baf4a6cf44c1_17 : Rule :=
  ⟨"农村劳动者进城就业，享有下列与城镇劳动者平等的权利：", .right, ["无偿获得公共就业服务", "获得职业培训，按照有关规定享受政府补贴", "自主创业、自谋职业人员按照有关规定享受优惠待遇", "法律、法规规定的其他权利"]⟩
theorem rule_baf4a6cf44c1_17 (i : Nat) (e : Evidence) :
    review check_baf4a6cf44c1_17 i e = positive check_baf4a6cf44c1_17.mode ↔
    e.scope check_baf4a6cf44c1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_baf4a6cf44c1_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_baf4a6cf44c1_17 i e
example : tests check_baf4a6cf44c1_17 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第二十七条（节选）　在工程保修期内因建筑材料、构配件不合格出现质量问题，有关单位按照下列规定承担质量责任：（一）属于施工单位采购或者经其验收同意的，由施工单位承担质量责任；（二）属于建设单位采购或者属于建设单位强行为施工单位提供的，由建设单位承担质量责任；（三）属于建设工程质量检测单位提供错误检测数据的，由建设工程质量检测单位承担质量责任。
按项核对办理规定
-/
def check_9b8b0c46fd08_27 : Rule :=
  ⟨"在工程保修期内因建筑材料、构配件不合格出现质量问题，有关单位按照下列规定承担质量责任：", .standard, ["属于施工单位采购或者经其验收同意的，由施工单位承担质量责任", "属于建设单位采购或者属于建设单位强行为施工单位提供的，由建设单位承担质量责任", "属于建设工程质量检测单位提供错误检测数据的，由建设工程质量检测单位承担质量责任"]⟩
theorem rule_9b8b0c46fd08_27 (i : Nat) (e : Evidence) :
    review check_9b8b0c46fd08_27 i e = positive check_9b8b0c46fd08_27.mode ↔
    e.scope check_9b8b0c46fd08_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b8b0c46fd08_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b8b0c46fd08_27 i e
example : tests check_9b8b0c46fd08_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十一条（节选）　全社会倡导下列绿色健康生活方式：（一）节约用餐，合理点餐，餐后打包；（二）低碳生活，节约水、电、燃气、热能等资源，优先使用可循环利用的产品，避免或者减少使用一次性制品；（三）绿色出行，优先选择乘坐、使用公共交通工具或者非机动车出行；（四）垃圾分类，生活垃圾分类投放，减少环境污染和资源浪费；（五）崇尚科学，抵制愚昧迷信及其他低俗活动；（六）其他绿色健康的生活方式。
按项核对政策支持
-/
def check_20b8f0a91543_11 : Rule :=
  ⟨"全社会倡导下列绿色健康生活方式：", .support, ["节约用餐，合理点餐，餐后打包", "低碳生活，节约水、电、燃气、热能等资源，优先使用可循环利用的产品，避免或者减少使用一次性制品", "绿色出行，优先选择乘坐、使用公共交通工具或者非机动车出行", "垃圾分类，生活垃圾分类投放，减少环境污染和资源浪费", "崇尚科学，抵制愚昧迷信及其他低俗活动", "其他绿色健康的生活方式"]⟩
theorem rule_20b8f0a91543_11 (i : Nat) (e : Evidence) :
    review check_20b8f0a91543_11 i e = positive check_20b8f0a91543_11.mode ↔
    e.scope check_20b8f0a91543_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20b8f0a91543_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_20b8f0a91543_11 i e
example : tests check_20b8f0a91543_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第十条（节选）　省林业行政主管部门应当根据需要对下列林木种质资源确定保护范围，设立保护标志，加强保护管理：（一）优树以及良种采穗圃、林木种子园、母树林、科学实验林、省级采种基地的林木种质资源；（二）优良林分、优良种源等种质资源；（三）珍稀、濒危树种以及古树名木；（四）其他具有保护价值的林木种质资源。
按项核对办理要求
-/
def check_ad0f5e45c51b_10 : Rule :=
  ⟨"省林业行政主管部门应当根据需要对下列林木种质资源确定保护范围，设立保护标志，加强保护管理：", .duty, ["优树以及良种采穗圃、林木种子园、母树林、科学实验林、省级采种基地的林木种质资源", "优良林分、优良种源等种质资源", "珍稀、濒危树种以及古树名木", "其他具有保护价值的林木种质资源"]⟩
theorem rule_ad0f5e45c51b_10 (i : Nat) (e : Evidence) :
    review check_ad0f5e45c51b_10 i e = positive check_ad0f5e45c51b_10.mode ↔
    e.scope check_ad0f5e45c51b_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad0f5e45c51b_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad0f5e45c51b_10 i e
example : tests check_ad0f5e45c51b_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第六条（节选）　编制河道整治、岸线保护与利用、采砂等专业规划和实施行政许可，按照下列规定执行：（一）流域面积五千平方公里以上河流的主要河段及市际间界河（含对两个以上市影响较大的跨市河流），由省水行政主管部门负责；（二）流域面积五千平方公里以上河流的非主要河段，流域面积一千平方公里以上、不足五千平方公里河流的主要河段及县际间界河（含对两个以上县影响较大的跨县河流），由市水行政主管部门负责；（三）流域面积一千平方公里以上、不足五千平方公里河流的非主要河段及流域面积不足一千平方公里的河流，由县水行政主管部门负责。
按项核对办理规定
-/
def check_5f86fcfe0080_6 : Rule :=
  ⟨"编制河道整治、岸线保护与利用、采砂等专业规划和实施行政许可，按照下列规定执行：", .standard, ["流域面积五千平方公里以上河流的主要河段及市际间界河（含对两个以上市影响较大的跨市河流），由省水行政主管部门负责", "流域面积五千平方公里以上河流的非主要河段，流域面积一千平方公里以上、不足五千平方公里河流的主要河段及县际间界河（含对两个以上县影响较大的跨县河流），由市水行政主管部门负责", "流域面积一千平方公里以上、不足五千平方公里河流的非主要河段及流域面积不足一千平方公里的河流，由县水行政主管部门负责"]⟩
theorem rule_5f86fcfe0080_6 (i : Nat) (e : Evidence) :
    review check_5f86fcfe0080_6 i e = positive check_5f86fcfe0080_6.mode ↔
    e.scope check_5f86fcfe0080_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f86fcfe0080_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f86fcfe0080_6 i e
example : tests check_5f86fcfe0080_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第十二条（节选）　建设单位应当按照下列规定配置物业管理区域内物业服务用房：（一）房屋总建筑面积五万平方米以下的，按照不少于建筑面积一百五十平方米配置；（二）房屋总建筑面积五万平方米以上二十五万平方米以下的，按照不少于总建筑面积千分之三配置；（三）房屋总建筑面积超过二十五万平方米的，超过部分按照不少于千分之一的标准配置；（四）分期开发建设的，首期配置建筑面积不得少于一百五十平方米，且集中建设；（五）物业服务用房应当在地面以上，相对集中，便于开展物业服务活动，并具备采光、通风、供水、排水、供电、供热、通信等正常使用功能和独立通道。
按项核对办理要求
-/
def check_c717c743a0b1_12 : Rule :=
  ⟨"建设单位应当按照下列规定配置物业管理区域内物业服务用房：", .duty, ["房屋总建筑面积五万平方米以下的，按照不少于建筑面积一百五十平方米配置", "房屋总建筑面积五万平方米以上二十五万平方米以下的，按照不少于总建筑面积千分之三配置", "房屋总建筑面积超过二十五万平方米的，超过部分按照不少于千分之一的标准配置", "分期开发建设的，首期配置建筑面积不得少于一百五十平方米，且集中建设", "物业服务用房应当在地面以上，相对集中，便于开展物业服务活动，并具备采光、通风、供水、排水、供电、供热、通信等正常使用功能和独立通道"]⟩
theorem rule_c717c743a0b1_12 (i : Nat) (e : Evidence) :
    review check_c717c743a0b1_12 i e = positive check_c717c743a0b1_12.mode ↔
    e.scope check_c717c743a0b1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c717c743a0b1_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c717c743a0b1_12 i e
example : tests check_c717c743a0b1_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第二十四条（节选）　业主大会会议讨论决定下列事项：（一）制定和修改管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；（二）选举、罢免或者更换业主委员会成员；（三）确定物业管理方式，选聘、续聘和解聘物业服务企业；（四）确定物业服务内容、标准以及物业服务收费方案；（五）使用建筑物及其附属设施的维修资金；（六）筹集建筑物及其附属设施的维修资金；（七）改建、重建建筑物及其附属设施；（八）改变共有部分的用途；（九）共用部位、共用设施设备经营方式和所得收益的管理、分配、使用；（十）制定公共绿地管护办法；（十一）业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会委员津贴的来源、支付标准；（十二）改变或者撤销业主委员会作出的不适当决定；（十三）法律、法规或者管理规约规定的应由业主共同决定的其他事项。
按项核对审议与决定事项
-/
def check_c717c743a0b1_24 : Rule :=
  ⟨"业主大会会议讨论决定下列事项：", .agenda, ["制定和修改管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则", "选举、罢免或者更换业主委员会成员", "确定物业管理方式，选聘、续聘和解聘物业服务企业", "确定物业服务内容、标准以及物业服务收费方案", "使用建筑物及其附属设施的维修资金", "筹集建筑物及其附属设施的维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途", "共用部位、共用设施设备经营方式和所得收益的管理、分配、使用", "制定公共绿地管护办法", "业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会委员津贴的来源、支付标准", "改变或者撤销业主委员会作出的不适当决定", "法律、法规或者管理规约规定的应由业主共同决定的其他事项"]⟩
theorem rule_c717c743a0b1_24 (i : Nat) (e : Evidence) :
    review check_c717c743a0b1_24 i e = positive check_c717c743a0b1_24.mode ↔
    e.scope check_c717c743a0b1_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c717c743a0b1_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c717c743a0b1_24 i e
example : tests check_c717c743a0b1_24 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第五十三条（节选）　业主大会决定自行管理或者选聘新物业服务企业的，原物业服务企业应当在物业服务合同解除或者终止二十日前，向业主委员会或者在业主委员会的监督确认下向新选聘的物业服务企业移交下列资料和财物，办理完交接手续：（一）物业承接查验档案；（二）物业服务期间形成的有关物业及设施设备改造、维修、运行、保养的有关资料及物业服务档案；（三）物业服务用房和物业共用部位、共用设施设备；（四）清算后的预收、代收的有关费用及相关账册、票据；（五）法律、法规规定的应当移交的其他事项。
按项核对办理要求
-/
def check_c717c743a0b1_53 : Rule :=
  ⟨"业主大会决定自行管理或者选聘新物业服务企业的，原物业服务企业应当在物业服务合同解除或者终止二十日前，向业主委员会或者在业主委员会的监督确认下向新选聘的物业服务企业移交下列资料和财物，办理完交接手续：", .duty, ["物业承接查验档案", "物业服务期间形成的有关物业及设施设备改造、维修、运行、保养的有关资料及物业服务档案", "物业服务用房和物业共用部位、共用设施设备", "清算后的预收、代收的有关费用及相关账册、票据", "法律、法规规定的应当移交的其他事项"]⟩
theorem rule_c717c743a0b1_53 (i : Nat) (e : Evidence) :
    review check_c717c743a0b1_53 i e = positive check_c717c743a0b1_53.mode ↔
    e.scope check_c717c743a0b1_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c717c743a0b1_53 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c717c743a0b1_53 i e
example : tests check_c717c743a0b1_53 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第四十三条（节选）　引导公民、法人和其他组织选择矛盾纠纷化解途径，按照下列次序进行：（一）引导和解；（二）当事人不愿和解或者和解不成的，引导调解；（三）当事人不愿调解或者调解不成，或者矛盾纠纷不适宜调解的，引导当事人选择其他非诉讼或者诉讼途径。
按项核对政策支持
-/
def check_6eb7027b236e_43 : Rule :=
  ⟨"引导公民、法人和其他组织选择矛盾纠纷化解途径，按照下列次序进行：", .support, ["引导和解", "当事人不愿和解或者和解不成的，引导调解", "当事人不愿调解或者调解不成，或者矛盾纠纷不适宜调解的，引导当事人选择其他非诉讼或者诉讼途径"]⟩
theorem rule_6eb7027b236e_43 (i : Nat) (e : Evidence) :
    review check_6eb7027b236e_43 i e = positive check_6eb7027b236e_43.mode ↔
    e.scope check_6eb7027b236e_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6eb7027b236e_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6eb7027b236e_43 i e
example : tests check_6eb7027b236e_43 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十四条（节选）　省、市、县人民政府应当将绿色建筑资金重点用于下列领域：（一）绿色建筑技术、产品研发与推广；（二）绿色建筑相关标准制定；（三）合同能源管理、分布式能源建筑应用、可再生能源建筑应用、既有民用建筑改造、监管信息系统建设和新型建筑工业化等项目示范；（四）绿色城区、绿色小区等区域示范；（五）绿色建筑技术宣传培训和公共信息服务。
按项核对办理要求
-/
def check_bed2fa4b6c06_34 : Rule :=
  ⟨"省、市、县人民政府应当将绿色建筑资金重点用于下列领域：", .duty, ["绿色建筑技术、产品研发与推广", "绿色建筑相关标准制定", "合同能源管理、分布式能源建筑应用、可再生能源建筑应用、既有民用建筑改造、监管信息系统建设和新型建筑工业化等项目示范", "绿色城区、绿色小区等区域示范", "绿色建筑技术宣传培训和公共信息服务"]⟩
theorem rule_bed2fa4b6c06_34 (i : Nat) (e : Evidence) :
    review check_bed2fa4b6c06_34 i e = positive check_bed2fa4b6c06_34.mode ↔
    e.scope check_bed2fa4b6c06_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bed2fa4b6c06_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bed2fa4b6c06_34 i e
example : tests check_bed2fa4b6c06_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二十条（节选）　禁止经销下列计量器具：（一）国家明令禁止使用的；（二）无合格证的；（三）未如实标注计量器具生产厂名、厂址的；（四）以假充真、以不合格品冒充合格品的；（五）应当在售前报检而未报检或报检不合格的；（六）其他以欺骗消费者为目的的。
按项核对明列禁止
-/
def check_f7b27afeea21_20 : Rule :=
  ⟨"禁止经销下列计量器具：", .ban, ["国家明令禁止使用的", "无合格证的", "未如实标注计量器具生产厂名、厂址的", "以假充真、以不合格品冒充合格品的", "应当在售前报检而未报检或报检不合格的", "其他以欺骗消费者为目的的"]⟩
theorem rule_f7b27afeea21_20 (i : Nat) (e : Evidence) :
    review check_f7b27afeea21_20 i e = positive check_f7b27afeea21_20.mode ↔
    e.scope check_f7b27afeea21_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7b27afeea21_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7b27afeea21_20 i e
example : tests check_f7b27afeea21_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第十六条（节选）　对预算草案初步方案及上一年预算执行情况重点审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合法律、法规的规定，预算编制是否规范、真实、完整、细化；（三）预算安排是否贯彻国民经济和社会发展的方针政策，收入预算是否与本地区经济社会发展水平相适应并与财政政策相衔接，支出预算和政策是否体现国家重大方针政策和决策部署；（四）政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算是否衔接；（五）重点支出和重大投资项目的预算安排是否适当，预算绩效目标的编制是否科学、合理；（六）上级人民政府提前下达的转移支付预计数是否编入本级预算，本级人民政府是否提前下达对下级人民政府转移支付预计数，对下级人民政府的转移性支出预算是否规范、适当；（七）政府债务是否全部纳入预算管理；（八）预备费、预算周转金和预算稳定调节基金的安排情况；（九）依法预先安排的支出情况是否在预算报告中作出说明；（十）其他与预算有关的重点审查事项。
按项核对审议与决定事项
-/
def check_1310e570443d_16 : Rule :=
  ⟨"对预算草案初步方案及上一年预算执行情况重点审查下列内容：", .agenda, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合法律、法规的规定，预算编制是否规范、真实、完整、细化", "预算安排是否贯彻国民经济和社会发展的方针政策，收入预算是否与本地区经济社会发展水平相适应并与财政政策相衔接，支出预算和政策是否体现国家重大方针政策和决策部署", "政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算是否衔接", "重点支出和重大投资项目的预算安排是否适当，预算绩效目标的编制是否科学、合理", "上级人民政府提前下达的转移支付预计数是否编入本级预算，本级人民政府是否提前下达对下级人民政府转移支付预计数，对下级人民政府的转移性支出预算是否规范、适当", "政府债务是否全部纳入预算管理", "预备费、预算周转金和预算稳定调节基金的安排情况", "依法预先安排的支出情况是否在预算报告中作出说明", "其他与预算有关的重点审查事项"]⟩
theorem rule_1310e570443d_16 (i : Nat) (e : Evidence) :
    review check_1310e570443d_16 i e = positive check_1310e570443d_16.mode ↔
    e.scope check_1310e570443d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1310e570443d_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1310e570443d_16 i e
example : tests check_1310e570443d_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第三十八条（节选）　省、市、县人民代表大会及其常务委员会对政府债务重点审查监督下列内容：（一）新增政府债务规模合理性；（二）新增政府债务限额分配情况；（三）新增政府债务资金使用方向；（四）新增政府债务项目的合规性；（五）政府债务偿还计划和偿还资金来源情况，政府债务风险防范化解等情况；（六）使用政府债务资金实施的重大建设项目进展情况；（七）政府债务风险防范预警机制的运行情况；（八）政府债务信息披露情况；（九）政府债务资金使用及绩效情况；（十）其他与政府债务有关的重要事项。
按项核对审议与决定事项
-/
def check_1310e570443d_38 : Rule :=
  ⟨"省、市、县人民代表大会及其常务委员会对政府债务重点审查监督下列内容：", .agenda, ["新增政府债务规模合理性", "新增政府债务限额分配情况", "新增政府债务资金使用方向", "新增政府债务项目的合规性", "政府债务偿还计划和偿还资金来源情况，政府债务风险防范化解等情况", "使用政府债务资金实施的重大建设项目进展情况", "政府债务风险防范预警机制的运行情况", "政府债务信息披露情况", "政府债务资金使用及绩效情况", "其他与政府债务有关的重要事项"]⟩
theorem rule_1310e570443d_38 (i : Nat) (e : Evidence) :
    review check_1310e570443d_38 i e = positive check_1310e570443d_38.mode ↔
    e.scope check_1310e570443d_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1310e570443d_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1310e570443d_38 i e
example : tests check_1310e570443d_38 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十二条（节选）　审计工作报告应当重点报告下列内容：（一）本级预算执行、决算草案、重要政策实施和财政资金绩效，以及其他财政收支的审计情况；（二）审计查出的问题；（三）审计查出问题的原因分析及审计意见和建议；（四）其他需要报告的情况。
按项核对办理要求
-/
def check_1310e570443d_42 : Rule :=
  ⟨"审计工作报告应当重点报告下列内容：", .duty, ["本级预算执行、决算草案、重要政策实施和财政资金绩效，以及其他财政收支的审计情况", "审计查出的问题", "审计查出问题的原因分析及审计意见和建议", "其他需要报告的情况"]⟩
theorem rule_1310e570443d_42 (i : Nat) (e : Evidence) :
    review check_1310e570443d_42 i e = positive check_1310e570443d_42.mode ↔
    e.scope check_1310e570443d_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1310e570443d_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1310e570443d_42 i e
example : tests check_1310e570443d_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十九条（节选）　对保护风景名胜资源、建设风景名胜区有下列显著成绩或突出贡献的单位和个人，由各级人民政府给予精神鼓励或物质奖励：（一）模范遵守本条例，保护风景名胜资源有突出贡献者；（二）在风景名胜区规划、建设、管理等方面作出重要贡献者；（三）长期从事风景名胜区工作并有显著成绩者。
按项核对政策支持
-/
def check_0fb4fa168b77_19 : Rule :=
  ⟨"对保护风景名胜资源、建设风景名胜区有下列显著成绩或突出贡献的单位和个人，由各级人民政府给予精神鼓励或物质奖励：", .support, ["模范遵守本条例，保护风景名胜资源有突出贡献者", "在风景名胜区规划、建设、管理等方面作出重要贡献者", "长期从事风景名胜区工作并有显著成绩者"]⟩
theorem rule_0fb4fa168b77_19 (i : Nat) (e : Evidence) :
    review check_0fb4fa168b77_19 i e = positive check_0fb4fa168b77_19.mode ↔
    e.scope check_0fb4fa168b77_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0fb4fa168b77_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0fb4fa168b77_19 i e
example : tests check_0fb4fa168b77_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
