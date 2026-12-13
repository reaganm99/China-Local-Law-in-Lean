import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第三十九条（节选）　报请批准的设区的市的地方性法规同省人民政府规章相抵触的，由常务委员会按下列规定作出处理决定：（一）常务委员会认为报请批准的设区的市的地方性法规不适当的，可以要求报请批准机关对不适当部分进行修改；（二）常务委员会认为省人民政府规章不适当的，在批准设区的市的地方性法规的同时，应当要求省人民政府对规章不适当部分进行修改，或者撤销省人民政府规章。
按项核对办理规定
-/
def check_a8dc95d80edd_39 : Rule :=
  ⟨"报请批准的设区的市的地方性法规同省人民政府规章相抵触的，由常务委员会按下列规定作出处理决定：", .standard, ["常务委员会认为报请批准的设区的市的地方性法规不适当的，可以要求报请批准机关对不适当部分进行修改", "常务委员会认为省人民政府规章不适当的，在批准设区的市的地方性法规的同时，应当要求省人民政府对规章不适当部分进行修改，或者撤销省人民政府规章"]⟩
theorem rule_a8dc95d80edd_39 (i : Nat) (e : Evidence) :
    review check_a8dc95d80edd_39 i e = positive check_a8dc95d80edd_39.mode ↔
    e.scope check_a8dc95d80edd_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8dc95d80edd_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a8dc95d80edd_39 i e
example : tests check_a8dc95d80edd_39 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十二条（节选）　常务委员会召开全体会议，定期听取或者审议下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）省人民政府关于国有资产管理情况的报告；（五）常务委员会执法检查组提出的执法检查报告；（六）关于省人民代表大会会议主席团交付审议的代表议案审议结果的报告；（七）关于省人民代表大会会议代表建议、批评和意见办理情况的报告；（八）常务委员会法制工作委员会关于备案审查工作情况的报告；（九）其他报告。
按项核对审议与决定事项
-/
def check_4a0f2003a56d_32 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取或者审议下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于国有资产管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "关于省人民代表大会会议主席团交付审议的代表议案审议结果的报告", "关于省人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_4a0f2003a56d_32 (i : Nat) (e : Evidence) :
    review check_4a0f2003a56d_32 i e = positive check_4a0f2003a56d_32.mode ↔
    e.scope check_4a0f2003a56d_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4a0f2003a56d_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4a0f2003a56d_32 i e
example : tests check_4a0f2003a56d_32 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第十七条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_5c39907991c8_17 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_5c39907991c8_17 (i : Nat) (e : Evidence) :
    review check_5c39907991c8_17 i e = positive check_5c39907991c8_17.mode ↔
    e.scope check_5c39907991c8_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c39907991c8_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c39907991c8_17 i e
example : tests check_5c39907991c8_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十条（节选）　经营者不得实施下列网络混淆行为，引人误认为是他人商品或者与他人存在特定联系：（一）擅自使用与他人有一定影响的应用软件、网店等的页面设计、名称、图标等相同或者近似的标识；（二）通过提供网络经营场所、信息发布等服务，帮助其他经营者实施混淆行为；（三）其他利用网络实施的足以引人误认为是他人商品或者与他人存在特定联系的混淆行为。
按项核对明列禁止
-/
def check_189e56389d61_20 : Rule :=
  ⟨"经营者不得实施下列网络混淆行为，引人误认为是他人商品或者与他人存在特定联系：", .ban, ["擅自使用与他人有一定影响的应用软件、网店等的页面设计、名称、图标等相同或者近似的标识", "通过提供网络经营场所、信息发布等服务，帮助其他经营者实施混淆行为", "其他利用网络实施的足以引人误认为是他人商品或者与他人存在特定联系的混淆行为"]⟩
theorem rule_189e56389d61_20 (i : Nat) (e : Evidence) :
    review check_189e56389d61_20 i e = positive check_189e56389d61_20.mode ↔
    e.scope check_189e56389d61_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_189e56389d61_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_189e56389d61_20 i e
example : tests check_189e56389d61_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十三条（节选）　经营者不得实施下列行为，编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品声誉：（一）通过或者组织、指使他人通过大众传播媒介、网络，以声明、告客户书、风险提示等形式，编造、传播虚假信息或者误导性信息，损害竞争对手商业信誉、商品声誉；（二）组织、指使他人以消费者的名义，对竞争对手的商品进行恶意评价并散布相关信息，或者向有关部门、消费者组织对竞争对手的产品、服务、侵害消费者权益等情况作虚假投诉，损害竞争对手商业信誉、商品声誉；（三）对其他经营者的股东、高级管理人员的健康、信用、个人能力或者名誉等进行诋毁；（四）其他编造、传播或者指使他人编造、传播虚假和误导性信息，损害竞争对手商业信誉、商品声誉的行为。
按项核对明列禁止
-/
def check_189e56389d61_23 : Rule :=
  ⟨"经营者不得实施下列行为，编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品声誉：", .ban, ["通过或者组织、指使他人通过大众传播媒介、网络，以声明、告客户书、风险提示等形式，编造、传播虚假信息或者误导性信息，损害竞争对手商业信誉、商品声誉", "组织、指使他人以消费者的名义，对竞争对手的商品进行恶意评价并散布相关信息，或者向有关部门、消费者组织对竞争对手的产品、服务、侵害消费者权益等情况作虚假投诉，损害竞争对手商业信誉、商品声誉", "对其他经营者的股东、高级管理人员的健康、信用、个人能力或者名誉等进行诋毁", "其他编造、传播或者指使他人编造、传播虚假和误导性信息，损害竞争对手商业信誉、商品声誉的行为"]⟩
theorem rule_189e56389d61_23 (i : Nat) (e : Evidence) :
    review check_189e56389d61_23 i e = positive check_189e56389d61_23.mode ↔
    e.scope check_189e56389d61_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_189e56389d61_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_189e56389d61_23 i e
example : tests check_189e56389d61_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十七条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织起草的政策措施，不得含有下列内容：（一）限制或者变相限制市场准入和退出；（二）限制商品、要素自由流动；（三）影响生产经营行为；（四）没有法律、行政法规依据或者未经国务院批准，含有影响生产经营成本的内容。
按项核对明列禁止
-/
def check_189e56389d61_27 : Rule :=
  ⟨"行政机关和法律、法规授权的具有管理公共事务职能的组织起草的政策措施，不得含有下列内容：", .ban, ["限制或者变相限制市场准入和退出", "限制商品、要素自由流动", "影响生产经营行为", "没有法律、行政法规依据或者未经国务院批准，含有影响生产经营成本的内容"]⟩
theorem rule_189e56389d61_27 (i : Nat) (e : Evidence) :
    review check_189e56389d61_27 i e = positive check_189e56389d61_27.mode ↔
    e.scope check_189e56389d61_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_189e56389d61_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_189e56389d61_27 i e
example : tests check_189e56389d61_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第八条（节选）　鼓励从事下列闽台农业合作项目：(一)农业综合开发；(二)良种引进、繁育、试验、示范和推广；(三)特色农产品生产经营；(四)农业高新技术；(五)农产品精深加工业；(六)新型农用工业；(七)农产品物流业；(八)休闲农业；(九)国家和本省鼓励的其他项目。
按项核对政策支持
-/
def check_ef0f175013c2_8 : Rule :=
  ⟨"鼓励从事下列闽台农业合作项目：", .support, ["农业综合开发", "良种引进、繁育、试验、示范和推广", "特色农产品生产经营", "农业高新技术", "农产品精深加工业", "新型农用工业", "农产品物流业", "休闲农业", "国家和本省鼓励的其他项目"]⟩
theorem rule_ef0f175013c2_8 (i : Nat) (e : Evidence) :
    review check_ef0f175013c2_8 i e = positive check_ef0f175013c2_8.mode ↔
    e.scope check_ef0f175013c2_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef0f175013c2_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ef0f175013c2_8 i e
example : tests check_ef0f175013c2_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第二十六条（节选）　地方各级人民政府应当按照下列要求建设公共体育设施：（一）设区的市应当建有大中型体育场和体育馆、游泳馆、足球场、全民健身中心、体育公园、健身步道等公共体育设施；（二）县（市、区）应当建有体育场和体育馆、游泳馆（池）、足球场、全民健身中心、体育公园、健身步道等公共体育设施；（三）乡（镇）、街道应当建有全民健身中心、中小型足球场、社区体育公园、多功能运动场、健身广场、健身步道等公共体育设施；（四）社区和行政村应当建有便捷、实用的公共体育设施。
按项核对办理要求
-/
def check_5c63d7728e3c_26 : Rule :=
  ⟨"地方各级人民政府应当按照下列要求建设公共体育设施：", .duty, ["设区的市应当建有大中型体育场和体育馆、游泳馆、足球场、全民健身中心、体育公园、健身步道等公共体育设施", "县（市、区）应当建有体育场和体育馆、游泳馆（池）、足球场、全民健身中心、体育公园、健身步道等公共体育设施", "乡（镇）、街道应当建有全民健身中心、中小型足球场、社区体育公园、多功能运动场、健身广场、健身步道等公共体育设施", "社区和行政村应当建有便捷、实用的公共体育设施"]⟩
theorem rule_5c63d7728e3c_26 (i : Nat) (e : Evidence) :
    review check_5c63d7728e3c_26 i e = positive check_5c63d7728e3c_26.mode ↔
    e.scope check_5c63d7728e3c_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c63d7728e3c_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c63d7728e3c_26 i e
example : tests check_5c63d7728e3c_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第二十九条（节选）　全民健身设施的管理责任单位按照下列规定确定：（一）政府投资的，由政府及其有关部门确定或者指定的单位负责；（二）社会捐赠的，由受捐赠单位负责；（三）社会力量投资和企业事业单位内部的，由产权人负责；（四）居住小区的，由业主共同决定自行管理或者由选聘的物业服务企业（其他管理人）负责。
按项核对办理规定
-/
def check_5c63d7728e3c_29 : Rule :=
  ⟨"全民健身设施的管理责任单位按照下列规定确定：", .standard, ["政府投资的，由政府及其有关部门确定或者指定的单位负责", "社会捐赠的，由受捐赠单位负责", "社会力量投资和企业事业单位内部的，由产权人负责", "居住小区的，由业主共同决定自行管理或者由选聘的物业服务企业（其他管理人）负责"]⟩
theorem rule_5c63d7728e3c_29 (i : Nat) (e : Evidence) :
    review check_5c63d7728e3c_29 i e = positive check_5c63d7728e3c_29.mode ↔
    e.scope check_5c63d7728e3c_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c63d7728e3c_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c63d7728e3c_29 i e
example : tests check_5c63d7728e3c_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第五条（节选）　县级以上地方人民政府有关部门按照下列规定，履行公共文化服务保障职责：（一）文化和旅游主管部门负责公共文化事业发展，推进公共文化服务体系建设，实施文化惠民工程，统筹推进基本公共文化服务标准化、均等化等工作，指导和组织开展群众性文化活动，承担综合协调具体职责；（二）新闻出版主管部门负责新闻出版公共文化服务，组织开展新闻出版公共文化服务体系建设，统筹规划和指导协调新闻出版公共文化事业发展，推进公共文化服务产品版权保护，指导和组织实施全民阅读、农家书屋管理等工作；（三）电影主管部门负责电影公共文化服务，组织开展电影公共文化服务体系建设，指导和协调推动电影公益放映等工作；（四）广播电视主管部门负责指导、推进广播电视公共服务体系建设，统筹推进广播电视公共服务标准化、均等化，协调推进广播电视公共服务基础设施建设；（五）体育主管部门负责推动公共体育服务体系建设，指导监督公共体育设施建设、管理等工作；（六）发展改革、财政、人力资源和社会保障、自然资源、住房和城乡建设、教育、科技、民政、文物等部门根据各自职责，协同做好公共文化服务工作。
按项核对办理规定
-/
def check_21e41f5ac9d3_5 : Rule :=
  ⟨"县级以上地方人民政府有关部门按照下列规定，履行公共文化服务保障职责：", .standard, ["文化和旅游主管部门负责公共文化事业发展，推进公共文化服务体系建设，实施文化惠民工程，统筹推进基本公共文化服务标准化、均等化等工作，指导和组织开展群众性文化活动，承担综合协调具体职责", "新闻出版主管部门负责新闻出版公共文化服务，组织开展新闻出版公共文化服务体系建设，统筹规划和指导协调新闻出版公共文化事业发展，推进公共文化服务产品版权保护，指导和组织实施全民阅读、农家书屋管理等工作", "电影主管部门负责电影公共文化服务，组织开展电影公共文化服务体系建设，指导和协调推动电影公益放映等工作", "广播电视主管部门负责指导、推进广播电视公共服务体系建设，统筹推进广播电视公共服务标准化、均等化，协调推进广播电视公共服务基础设施建设", "体育主管部门负责推动公共体育服务体系建设，指导监督公共体育设施建设、管理等工作", "发展改革、财政、人力资源和社会保障、自然资源、住房和城乡建设、教育、科技、民政、文物等部门根据各自职责，协同做好公共文化服务工作"]⟩
theorem rule_21e41f5ac9d3_5 (i : Nat) (e : Evidence) :
    review check_21e41f5ac9d3_5 i e = positive check_21e41f5ac9d3_5.mode ↔
    e.scope check_21e41f5ac9d3_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21e41f5ac9d3_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_21e41f5ac9d3_5 i e
example : tests check_21e41f5ac9d3_5 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第十三条（节选）　成员账户除记载《中华人民共和国农民专业合作社法》规定的内容外，还应当记载下列内容：(一)政府扶持农民专业合作社建设和发展补助资金形成的财产平均量化份额；(二)接受社会捐赠形成的财产平均量化份额；(三)从农民专业合作社得到的盈余返还份额。
按项核对办理要求
-/
def check_a8884e08eb54_13 : Rule :=
  ⟨"成员账户除记载《中华人民共和国农民专业合作社法》规定的内容外，还应当记载下列内容：", .duty, ["政府扶持农民专业合作社建设和发展补助资金形成的财产平均量化份额", "接受社会捐赠形成的财产平均量化份额", "从农民专业合作社得到的盈余返还份额"]⟩
theorem rule_a8884e08eb54_13 (i : Nat) (e : Evidence) :
    review check_a8884e08eb54_13 i e = positive check_a8884e08eb54_13.mode ↔
    e.scope check_a8884e08eb54_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8884e08eb54_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a8884e08eb54_13 i e
example : tests check_a8884e08eb54_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第十九条（节选）　宗地相邻各方缺席指界的，按下列办法处理：（一）一方缺席的，根据界线另一方所指界线或双方提供的权属图件上的界线确定；（二）双方缺席的，根据双方提供权属图件上的界线确定。
按项核对办理规定
-/
def check_2e6325da2d62_19 : Rule :=
  ⟨"宗地相邻各方缺席指界的，按下列办法处理：", .standard, ["一方缺席的，根据界线另一方所指界线或双方提供的权属图件上的界线确定", "双方缺席的，根据双方提供权属图件上的界线确定"]⟩
theorem rule_2e6325da2d62_19 (i : Nat) (e : Evidence) :
    review check_2e6325da2d62_19 i e = positive check_2e6325da2d62_19.mode ↔
    e.scope check_2e6325da2d62_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e6325da2d62_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e6325da2d62_19 i e
example : tests check_2e6325da2d62_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二十九条（节选）　土地使用权及其连同地上建筑物、其他附着物赠与、继承、析产、买卖、交换、分割、联建、联营、合资等涉及土地权属变更的，应当按下列规定提交变更依据材料：（一）买卖、交换、分割协议书，作价入股协议书，联建、联营或合资合同，继承、析产证明文书，经公证的赠与协议书；（二）有关土地税费的缴款凭据。
按项核对办理要求
-/
def check_2e6325da2d62_29 : Rule :=
  ⟨"土地使用权及其连同地上建筑物、其他附着物赠与、继承、析产、买卖、交换、分割、联建、联营、合资等涉及土地权属变更的，应当按下列规定提交变更依据材料：", .duty, ["买卖、交换、分割协议书，作价入股协议书，联建、联营或合资合同，继承、析产证明文书，经公证的赠与协议书", "有关土地税费的缴款凭据"]⟩
theorem rule_2e6325da2d62_29 (i : Nat) (e : Evidence) :
    review check_2e6325da2d62_29 i e = positive check_2e6325da2d62_29.mode ↔
    e.scope check_2e6325da2d62_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e6325da2d62_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e6325da2d62_29 i e
example : tests check_2e6325da2d62_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十一条（节选）　改组或新设立股份制企业涉及土地权属变更的，应当按下列规定提交文件：（一）成立股份制企业的批准文件；（二）房地产价格评估报告书；（三）土地使用权作价入股批准文件。
按项核对办理要求
-/
def check_2e6325da2d62_31 : Rule :=
  ⟨"改组或新设立股份制企业涉及土地权属变更的，应当按下列规定提交文件：", .duty, ["成立股份制企业的批准文件", "房地产价格评估报告书", "土地使用权作价入股批准文件"]⟩
theorem rule_2e6325da2d62_31 (i : Nat) (e : Evidence) :
    review check_2e6325da2d62_31 i e = positive check_2e6325da2d62_31.mode ↔
    e.scope check_2e6325da2d62_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e6325da2d62_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e6325da2d62_31 i e
example : tests check_2e6325da2d62_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第二十一条（节选）　为了公共利益的需要，征收农民集体所有土地的，按照下列程序依法办理:（一）发布土地征收预公告、开展拟征收土地现状调查和社会稳定风险评估；（二）拟订土地征收补偿安置方案并发布土地征收补偿安置方案公告；（三）办理土地征收补偿登记；（四）签订土地征收补偿安置协议；（五）提出土地征收申请；（六）批准土地征收；（七）发布土地征收公告；（八）支付应缴税费款和土地征收补偿安置费用;（九）交付土地。
按项核对办理规定
-/
def check_a6764ba02342_21 : Rule :=
  ⟨"为了公共利益的需要，征收农民集体所有土地的，按照下列程序依法办理:", .standard, ["发布土地征收预公告、开展拟征收土地现状调查和社会稳定风险评估", "拟订土地征收补偿安置方案并发布土地征收补偿安置方案公告", "办理土地征收补偿登记", "签订土地征收补偿安置协议", "提出土地征收申请", "批准土地征收", "发布土地征收公告", "支付应缴税费款和土地征收补偿安置费用", "交付土地"]⟩
theorem rule_a6764ba02342_21 (i : Nat) (e : Evidence) :
    review check_a6764ba02342_21 i e = positive check_a6764ba02342_21.mode ↔
    e.scope check_a6764ba02342_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a6764ba02342_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a6764ba02342_21 i e
example : tests check_a6764ba02342_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第四十三条（节选）　列入建设用地土壤污染风险管控和修复名录地块的责任主体应当依法将下列文件报所在地生态环境主管部门备案，上传土壤环境信息平台，并将其主要内容向社会公开：（一）土壤污染状况调查和风险评估报告；（二）风险管控方案和风险管控效果评估报告；（三）修复方案和修复效果评估报告。
按项核对办理要求
-/
def check_6460a94dc013_43 : Rule :=
  ⟨"列入建设用地土壤污染风险管控和修复名录地块的责任主体应当依法将下列文件报所在地生态环境主管部门备案，上传土壤环境信息平台，并将其主要内容向社会公开：", .duty, ["土壤污染状况调查和风险评估报告", "风险管控方案和风险管控效果评估报告", "修复方案和修复效果评估报告"]⟩
theorem rule_6460a94dc013_43 (i : Nat) (e : Evidence) :
    review check_6460a94dc013_43 i e = positive check_6460a94dc013_43.mode ↔
    e.scope check_6460a94dc013_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6460a94dc013_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6460a94dc013_43 i e
example : tests check_6460a94dc013_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第十六条（节选）　城市树木管理养护依下列规定：（一）由国家投资、群众义务种植的树木和风景林，由园林绿化主管部门所属专业管理机构管理养护；（二）各单位在其用地范围内种植的树木，由该单位管理养护；（三）居住小区、居住区内的树木，由房地产产权单位或街道种植的，归该产权单位或街道管理养护；（四）居民在私有房屋庭院或宅基地内种植的树木由居民管理养护。
按项核对办理规定
-/
def check_437065f75dd8_16 : Rule :=
  ⟨"城市树木管理养护依下列规定：", .standard, ["由国家投资、群众义务种植的树木和风景林，由园林绿化主管部门所属专业管理机构管理养护", "各单位在其用地范围内种植的树木，由该单位管理养护", "居住小区、居住区内的树木，由房地产产权单位或街道种植的，归该产权单位或街道管理养护", "居民在私有房屋庭院或宅基地内种植的树木由居民管理养护"]⟩
theorem rule_437065f75dd8_16 (i : Nat) (e : Evidence) :
    review check_437065f75dd8_16 i e = positive check_437065f75dd8_16.mode ↔
    e.scope check_437065f75dd8_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_437065f75dd8_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_437065f75dd8_16 i e
example : tests check_437065f75dd8_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第十六条（节选）　房屋产权证书应当载明下列主要事项：(一)房屋来源和产权人情况；(二)房屋所有权性质、坐落及房屋状况；(三)房屋设定抵押、典当情况；(四)房屋共有情况；(五)必须载明的其他事项。
按项核对办理要求
-/
def check_ce545c71258e_16 : Rule :=
  ⟨"房屋产权证书应当载明下列主要事项：", .duty, ["房屋来源和产权人情况", "房屋所有权性质、坐落及房屋状况", "房屋设定抵押、典当情况", "房屋共有情况", "必须载明的其他事项"]⟩
theorem rule_ce545c71258e_16 (i : Nat) (e : Evidence) :
    review check_ce545c71258e_16 i e = positive check_ce545c71258e_16.mode ↔
    e.scope check_ce545c71258e_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce545c71258e_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce545c71258e_16 i e
example : tests check_ce545c71258e_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第二十四条（节选）　购买按照住房制度改革政策出售的公有住房，申请房屋产权登记时应提交下列文件：(一)售房单位《房屋所有权证》；(二)售房单位《国有土地使用权证》；(三)购房合同；(四)购房发票；(五)单位售房证明书；(六)县级以上人民政府住房制度改革领导机构出具的产权核定意见。
按项核对办理要求
-/
def check_ce545c71258e_24 : Rule :=
  ⟨"购买按照住房制度改革政策出售的公有住房，申请房屋产权登记时应提交下列文件：", .duty, ["售房单位《房屋所有权证》", "售房单位《国有土地使用权证》", "购房合同", "购房发票", "单位售房证明书", "县级以上人民政府住房制度改革领导机构出具的产权核定意见"]⟩
theorem rule_ce545c71258e_24 (i : Nat) (e : Evidence) :
    review check_ce545c71258e_24 i e = positive check_ce545c71258e_24.mode ↔
    e.scope check_ce545c71258e_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce545c71258e_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce545c71258e_24 i e
example : tests check_ce545c71258e_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第九条（节选）　下列耕地应当划入基本农田保护区:（一）经国务院有关主管部门或者县级以上地方人民政府批准确定的粮、油、糖和其他需要保护的农产品生产基地内的耕地；（二）有良好的水利与水土保持设施的耕地，正在实施改造计划以及可以改造的中、低产田；（三）蔬菜生产基地；（四）农业科研、教学试验田和良种繁育基地。
按项核对办理要求
-/
def check_bd5961d96c6d_9 : Rule :=
  ⟨"下列耕地应当划入基本农田保护区:", .duty, ["经国务院有关主管部门或者县级以上地方人民政府批准确定的粮、油、糖和其他需要保护的农产品生产基地内的耕地", "有良好的水利与水土保持设施的耕地，正在实施改造计划以及可以改造的中、低产田", "蔬菜生产基地", "农业科研、教学试验田和良种繁育基地"]⟩
theorem rule_bd5961d96c6d_9 (i : Nat) (e : Evidence) :
    review check_bd5961d96c6d_9 i e = positive check_bd5961d96c6d_9.mode ↔
    e.scope check_bd5961d96c6d_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd5961d96c6d_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd5961d96c6d_9 i e
example : tests check_bd5961d96c6d_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十条（节选）　对见义勇为人员，应当给予以下单项或多项表彰奖励：(一)通报嘉奖；(二)颁发奖金；(三)记功；(四)授予荣誉称号。
按项核对办理要求
-/
def check_0f8ef197873c_10 : Rule :=
  ⟨"对见义勇为人员，应当给予以下单项或多项表彰奖励：", .duty, ["通报嘉奖", "颁发奖金", "记功", "授予荣誉称号"]⟩
theorem rule_0f8ef197873c_10 (i : Nat) (e : Evidence) :
    review check_0f8ef197873c_10 i e = positive check_0f8ef197873c_10.mode ↔
    e.scope check_0f8ef197873c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f8ef197873c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0f8ef197873c_10 i e
example : tests check_0f8ef197873c_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第四十一条（节选）　县级以上的地方各级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团应当对下列情形给予表扬和宣传：（一）代表提出的议案以及建议、批评和意见质量较高、发挥重要作用的；（二）代表小组、代表联系群众活动室（站、点）等工作成效明显的；（三）代表履职积极、成效突出的其他情形。
按项核对办理要求
-/
def check_79188b42c64e_41 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团应当对下列情形给予表扬和宣传：", .duty, ["代表提出的议案以及建议、批评和意见质量较高、发挥重要作用的", "代表小组、代表联系群众活动室（站、点）等工作成效明显的", "代表履职积极、成效突出的其他情形"]⟩
theorem rule_79188b42c64e_41 (i : Nat) (e : Evidence) :
    review check_79188b42c64e_41 i e = positive check_79188b42c64e_41.mode ↔
    e.scope check_79188b42c64e_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79188b42c64e_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_79188b42c64e_41 i e
example : tests check_79188b42c64e_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第十七条（节选）　常务委员会对专项工作报告，重点审议下列内容：（一）贯彻执行有关法律、法规和政策的情况；（二）专项工作的成效、存在的主要问题；（三）加强和改进专项工作的措施；（四）其他与专项工作报告相关的问题。
按项核对审议与决定事项
-/
def check_0b08bedcdc43_17 : Rule :=
  ⟨"常务委员会对专项工作报告，重点审议下列内容：", .agenda, ["贯彻执行有关法律、法规和政策的情况", "专项工作的成效、存在的主要问题", "加强和改进专项工作的措施", "其他与专项工作报告相关的问题"]⟩
theorem rule_0b08bedcdc43_17 (i : Nat) (e : Evidence) :
    review check_0b08bedcdc43_17 i e = positive check_0b08bedcdc43_17.mode ↔
    e.scope check_0b08bedcdc43_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b08bedcdc43_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b08bedcdc43_17 i e
example : tests check_0b08bedcdc43_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第十八条（节选）　设区的市、县级人民代表大会常务委员会可以听取和审议本行政区域内下列部门、机构遵守和执行有关法律、法规或者相关法律制度情况的专项工作报告：（一）负有社会管理职能，其职能属本级人民政府职责范围的省以下垂直领导部门；（二）设区的市人民政府派出机构；（三）设区的市人民政府有关部门派出机构。
按项核对可选方式
-/
def check_0b08bedcdc43_18 : Rule :=
  ⟨"设区的市、县级人民代表大会常务委员会可以听取和审议本行政区域内下列部门、机构遵守和执行有关法律、法规或者相关法律制度情况的专项工作报告：", .option, ["负有社会管理职能，其职能属本级人民政府职责范围的省以下垂直领导部门", "设区的市人民政府派出机构", "设区的市人民政府有关部门派出机构"]⟩
theorem rule_0b08bedcdc43_18 (i : Nat) (e : Evidence) :
    review check_0b08bedcdc43_18 i e = positive check_0b08bedcdc43_18.mode ↔
    e.scope check_0b08bedcdc43_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b08bedcdc43_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b08bedcdc43_18 i e
example : tests check_0b08bedcdc43_18 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十四条（节选）　质询案应当主要针对下列事项：（一）违反宪法、法律、法规的问题；（二）违反上级和本级人民代表大会及其常务委员会的决议、决定的问题；（三）行政、监察、审判、检察工作中的重大失误问题；（四）国家机关工作人员失职、渎职、徇私枉法问题；（五）常务委员会在执法检查或者调查研究中发现的突出问题；（六）人民群众反映强烈的其他问题。
按项核对办理要求
-/
def check_0b08bedcdc43_44 : Rule :=
  ⟨"质询案应当主要针对下列事项：", .duty, ["违反宪法、法律、法规的问题", "违反上级和本级人民代表大会及其常务委员会的决议、决定的问题", "行政、监察、审判、检察工作中的重大失误问题", "国家机关工作人员失职、渎职、徇私枉法问题", "常务委员会在执法检查或者调查研究中发现的突出问题", "人民群众反映强烈的其他问题"]⟩
theorem rule_0b08bedcdc43_44 (i : Nat) (e : Evidence) :
    review check_0b08bedcdc43_44 i e = positive check_0b08bedcdc43_44.mode ↔
    e.scope check_0b08bedcdc43_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b08bedcdc43_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b08bedcdc43_44 i e
example : tests check_0b08bedcdc43_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十三条（节选）　下列情形应当以规范汉字为基本用字：（一）公务用字；（二）学校及其他教育机构的教育教学用字；（三）汉语文出版物用字；（四）影视屏幕用字；（五）公共服务行业用字；（六）道路、建筑物的名称标志以及公共场所的设施用字；（七）广告、招牌用字；（八）商品包装、说明用字；（九）法人和其他组织的名称用字、人名用字；（十）汉字信息技术产品的用字；（十一）网站面向公众的用字。
按项核对办理要求
-/
def check_7c0a4edf3beb_13 : Rule :=
  ⟨"下列情形应当以规范汉字为基本用字：", .duty, ["公务用字", "学校及其他教育机构的教育教学用字", "汉语文出版物用字", "影视屏幕用字", "公共服务行业用字", "道路、建筑物的名称标志以及公共场所的设施用字", "广告、招牌用字", "商品包装、说明用字", "法人和其他组织的名称用字、人名用字", "汉字信息技术产品的用字", "网站面向公众的用字"]⟩
theorem rule_7c0a4edf3beb_13 (i : Nat) (e : Evidence) :
    review check_7c0a4edf3beb_13 i e = positive check_7c0a4edf3beb_13.mode ↔
    e.scope check_7c0a4edf3beb_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c0a4edf3beb_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c0a4edf3beb_13 i e
example : tests check_7c0a4edf3beb_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第二十九条（节选）　县级以上地方人民政府劳动行政部门应当会同同级地方工会和企业方面代表，建立健全协调劳动关系三方机制，共同研究解决下列劳动关系方面的重大问题：（一）研究分析劳动关系状况以及发展趋势，对劳动关系方面带有全局性、倾向性的问题进行协商；（二）本级政府准备制定的或者三方任何一方认为应当制定的调整劳动关系的规章、规范性文件的起草、修改，劳动标准条件的制定、修改；（三）调整劳动关系的法律、法规、规章、规范性文件的执行情况、存在问题及改进措施；（四）集体合同和劳动合同制度在本地区的推行、完善；（五）对具有重大影响的集体劳动争议和群体性事件进行调查研究，提出预防和解决的意见、建议；（六）其他重大劳动问题。
按项核对办理要求
-/
def check_e6a3cf3b0c02_29 : Rule :=
  ⟨"县级以上地方人民政府劳动行政部门应当会同同级地方工会和企业方面代表，建立健全协调劳动关系三方机制，共同研究解决下列劳动关系方面的重大问题：", .duty, ["研究分析劳动关系状况以及发展趋势，对劳动关系方面带有全局性、倾向性的问题进行协商", "本级政府准备制定的或者三方任何一方认为应当制定的调整劳动关系的规章、规范性文件的起草、修改，劳动标准条件的制定、修改", "调整劳动关系的法律、法规、规章、规范性文件的执行情况、存在问题及改进措施", "集体合同和劳动合同制度在本地区的推行、完善", "对具有重大影响的集体劳动争议和群体性事件进行调查研究，提出预防和解决的意见、建议", "其他重大劳动问题"]⟩
theorem rule_e6a3cf3b0c02_29 (i : Nat) (e : Evidence) :
    review check_e6a3cf3b0c02_29 i e = positive check_e6a3cf3b0c02_29.mode ↔
    e.scope check_e6a3cf3b0c02_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6a3cf3b0c02_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e6a3cf3b0c02_29 i e
example : tests check_e6a3cf3b0c02_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第三十三条（节选）　地方各级人民政府和有关部门应当采取下列措施，丰富残疾人的精神文化生活：(一)培养残疾人文艺体育人才；(二)组织和扶持残疾人开展群众性文化、体育、娱乐活动；(三)组织和扶持盲文读物、盲人有声读物和其他残疾人读物的编写和出版，县级以上公共图书馆根据盲人的实际需要设立盲文读物及盲人有声读物图书室；(四)其他措施。
按项核对办理要求
-/
def check_1b7ae0a399a8_33 : Rule :=
  ⟨"地方各级人民政府和有关部门应当采取下列措施，丰富残疾人的精神文化生活：", .duty, ["培养残疾人文艺体育人才", "组织和扶持残疾人开展群众性文化、体育、娱乐活动", "组织和扶持盲文读物、盲人有声读物和其他残疾人读物的编写和出版，县级以上公共图书馆根据盲人的实际需要设立盲文读物及盲人有声读物图书室", "其他措施"]⟩
theorem rule_1b7ae0a399a8_33 (i : Nat) (e : Evidence) :
    review check_1b7ae0a399a8_33 i e = positive check_1b7ae0a399a8_33.mode ↔
    e.scope check_1b7ae0a399a8_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b7ae0a399a8_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b7ae0a399a8_33 i e
example : tests check_1b7ae0a399a8_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四十一条（节选）　县级以上市场监督管理部门查处涉嫌侵害消费者权益的违法行为时，可以依法行使下列职权：（一）询问有关当事人、利害关系人、证人，并要求提供与涉嫌违法行为有关的证明材料或者其他资料；（二）检查与涉嫌违法行为有关的场所、财物，责令被检查人或者单位说明商品的来源和数量；（三）查阅、复制与涉嫌违法行为有关的合同、发票、账册、文件、广告宣传品和其他资料。
按项核对明列职责
-/
def check_daa5c4dc28a9_41 : Rule :=
  ⟨"县级以上市场监督管理部门查处涉嫌侵害消费者权益的违法行为时，可以依法行使下列职权：", .role, ["询问有关当事人、利害关系人、证人，并要求提供与涉嫌违法行为有关的证明材料或者其他资料", "检查与涉嫌违法行为有关的场所、财物，责令被检查人或者单位说明商品的来源和数量", "查阅、复制与涉嫌违法行为有关的合同、发票、账册、文件、广告宣传品和其他资料"]⟩
theorem rule_daa5c4dc28a9_41 (i : Nat) (e : Evidence) :
    review check_daa5c4dc28a9_41 i e = positive check_daa5c4dc28a9_41.mode ↔
    e.scope check_daa5c4dc28a9_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_daa5c4dc28a9_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_daa5c4dc28a9_41 i e
example : tests check_daa5c4dc28a9_41 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三条（节选）　家庭教育应当突出以下内容：（一）爱国主义、理想信念；（二）生命教育、身心健康；（三）社会公德、家庭美德、个人品德；（四）生理、卫生、安全、法律、科学常识；（五）生活技能、行为习惯、劳动素养；（六）其他有益于未成年人全面发展、健康成长的教育。
按项核对办理要求
-/
def check_a6192947366f_3 : Rule :=
  ⟨"家庭教育应当突出以下内容：", .duty, ["爱国主义、理想信念", "生命教育、身心健康", "社会公德、家庭美德、个人品德", "生理、卫生、安全、法律、科学常识", "生活技能、行为习惯、劳动素养", "其他有益于未成年人全面发展、健康成长的教育"]⟩
theorem rule_a6192947366f_3 (i : Nat) (e : Evidence) :
    review check_a6192947366f_3 i e = positive check_a6192947366f_3.mode ↔
    e.scope check_a6192947366f_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a6192947366f_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a6192947366f_3 i e
example : tests check_a6192947366f_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第五条（节选）　建设单位不得采取下列方式将建设工程肢解发包：（一）将应当由一个承包单位施工完成的建设工程分解成若干部分发包给不同的承包单位；（二）将一个单项工程的勘察或者设计分解成若干部分发包；（三）专业工程不按照工程项目需要任意划分标段分别发包。
按项核对明列禁止
-/
def check_e9cdd2da3691_5 : Rule :=
  ⟨"建设单位不得采取下列方式将建设工程肢解发包：", .ban, ["将应当由一个承包单位施工完成的建设工程分解成若干部分发包给不同的承包单位", "将一个单项工程的勘察或者设计分解成若干部分发包", "专业工程不按照工程项目需要任意划分标段分别发包"]⟩
theorem rule_e9cdd2da3691_5 (i : Nat) (e : Evidence) :
    review check_e9cdd2da3691_5 i e = positive check_e9cdd2da3691_5.mode ↔
    e.scope check_e9cdd2da3691_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9cdd2da3691_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e9cdd2da3691_5 i e
example : tests check_e9cdd2da3691_5 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第五条（节选）　台湾学生来福建省就学，应当向当地教育行政主管部门或者其指定的学校交验下列证件：（一）有效的身份证明和有效的台湾入出境证件；（二）台湾居民来往大陆通行证；（三）学历证明；（四）体格检查证明。
按项核对办理要求
-/
def check_51b8f05c8d4d_5 : Rule :=
  ⟨"台湾学生来福建省就学，应当向当地教育行政主管部门或者其指定的学校交验下列证件：", .duty, ["有效的身份证明和有效的台湾入出境证件", "台湾居民来往大陆通行证", "学历证明", "体格检查证明"]⟩
theorem rule_51b8f05c8d4d_5 (i : Nat) (e : Evidence) :
    review check_51b8f05c8d4d_5 i e = positive check_51b8f05c8d4d_5.mode ↔
    e.scope check_51b8f05c8d4d_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51b8f05c8d4d_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51b8f05c8d4d_5 i e
example : tests check_51b8f05c8d4d_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三十三条（节选）　投标人应当具备承担招标项目的能力和资格条件，并享有下列权利：（一）按照招标文件的要求和条件自主编制投标文件；（二）对招标文件中含义不明确的内容可以书面形式向招标人询问并获得不超出招标文件范围的明确答复；（三）在招标文件要求提交投标文件截止时间前可以补充、修改或者撤回已提交的投标文件；（四）对不合理对待提出投诉；（五）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_e6718b0a6d5c_33 : Rule :=
  ⟨"投标人应当具备承担招标项目的能力和资格条件，并享有下列权利：", .right, ["按照招标文件的要求和条件自主编制投标文件", "对招标文件中含义不明确的内容可以书面形式向招标人询问并获得不超出招标文件范围的明确答复", "在招标文件要求提交投标文件截止时间前可以补充、修改或者撤回已提交的投标文件", "对不合理对待提出投诉", "法律、法规规定的其他权利"]⟩
theorem rule_e6718b0a6d5c_33 (i : Nat) (e : Evidence) :
    review check_e6718b0a6d5c_33 i e = positive check_e6718b0a6d5c_33.mode ↔
    e.scope check_e6718b0a6d5c_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6718b0a6d5c_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e6718b0a6d5c_33 i e
example : tests check_e6718b0a6d5c_33 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第四十五条（节选）　拓印涉及下列事项的古代石刻等文物的，应当报省人民政府文物行政主管部门批准：（一）涉及我国疆域、外交、民族关系的古代石刻；（二）涉及天文、水文、地理等科学资料的石刻和未发表过的墓志铭石刻；（三）涉及我国书法艺术史上的名碑，以及宋和宋代以前的石刻；（四）涉及内容为图像的石刻、石雕和经幢等；（五）涉及全国重点文物保护单位的。
按项核对办理要求
-/
def check_a0463a945a8f_45 : Rule :=
  ⟨"拓印涉及下列事项的古代石刻等文物的，应当报省人民政府文物行政主管部门批准：", .duty, ["涉及我国疆域、外交、民族关系的古代石刻", "涉及天文、水文、地理等科学资料的石刻和未发表过的墓志铭石刻", "涉及我国书法艺术史上的名碑，以及宋和宋代以前的石刻", "涉及内容为图像的石刻、石雕和经幢等", "涉及全国重点文物保护单位的"]⟩
theorem rule_a0463a945a8f_45 (i : Nat) (e : Evidence) :
    review check_a0463a945a8f_45 i e = positive check_a0463a945a8f_45.mode ↔
    e.scope check_a0463a945a8f_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0463a945a8f_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0463a945a8f_45 i e
example : tests check_a0463a945a8f_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第四十八条（节选）　教育行政部门应当落实下列教育制度改革要求，促进义务教育优质均衡发展：（一）完善课程标准和课程体系，丰富课程资源，培养未成年学生的创新精神和实践能力；（二）建立科学的教育评价制度，采取措施督促学校减轻未成年学生过重的学习负担，不得把升学率作为考核学校工作的指标；（三）统筹推进城乡义务教育一体化，健全与人口变化相适应的教育资源配置机制，提升农村义务教育质量。
按项核对办理要求
-/
def check_db4030f7699c_48 : Rule :=
  ⟨"教育行政部门应当落实下列教育制度改革要求，促进义务教育优质均衡发展：", .duty, ["完善课程标准和课程体系，丰富课程资源，培养未成年学生的创新精神和实践能力", "建立科学的教育评价制度，采取措施督促学校减轻未成年学生过重的学习负担，不得把升学率作为考核学校工作的指标", "统筹推进城乡义务教育一体化，健全与人口变化相适应的教育资源配置机制，提升农村义务教育质量"]⟩
theorem rule_db4030f7699c_48 (i : Nat) (e : Evidence) :
    review check_db4030f7699c_48 i e = positive check_db4030f7699c_48.mode ↔
    e.scope check_db4030f7699c_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db4030f7699c_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_db4030f7699c_48 i e
example : tests check_db4030f7699c_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十五条（节选）　禁止在下列区域挖砂、取土、采石、挖土洗砂或者从事其他可能造成水土流失的活动:（一）小（1）型以上水库设计蓄水线以上、重要饮用水水源地一重山范围内的山坡地；（二）重点流域干流、一级支流两岸外延五百米或者一重山范围内；（三）铁路、公路两侧外延五十米范围内十度以上的山坡地。
按项核对明列禁止
-/
def check_2b2492101078_15 : Rule :=
  ⟨"禁止在下列区域挖砂、取土、采石、挖土洗砂或者从事其他可能造成水土流失的活动:", .ban, ["小（1）型以上水库设计蓄水线以上、重要饮用水水源地一重山范围内的山坡地", "重点流域干流、一级支流两岸外延五百米或者一重山范围内", "铁路、公路两侧外延五十米范围内十度以上的山坡地"]⟩
theorem rule_2b2492101078_15 (i : Nat) (e : Evidence) :
    review check_2b2492101078_15 i e = positive check_2b2492101078_15.mode ↔
    e.scope check_2b2492101078_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b2492101078_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2b2492101078_15 i e
example : tests check_2b2492101078_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十条（节选）　编制流域综合规划按照下列规定进行：（一）流域面积在五百平方公里以上的河流、跨设区的市的河流以及设区的市边界河流的流域综合规划，由省人民政府水行政主管部门会同发展和改革等有关部门以及流域内有关设区的市人民政府编制，报省人民政府批准；（二）流域面积在二百平方公里以上五百平方公里以下的河流、跨县（市、区）的河流以及县（市、区）边界河流的流域综合规划，由设区的市人民政府水行政主管部门会同发展和改革等有关部门以及流域内有关县（市、区）人民政府编制，报设区的市人民政府批准；（三）其他河流的流域综合规划，由县级人民政府水行政主管部门会同发展和改革等有关部门以及流域内有关乡（镇）人民政府编制，报县级人民政府批准。
按项核对办理规定
-/
def check_2cd644869775_10 : Rule :=
  ⟨"编制流域综合规划按照下列规定进行：", .standard, ["流域面积在五百平方公里以上的河流、跨设区的市的河流以及设区的市边界河流的流域综合规划，由省人民政府水行政主管部门会同发展和改革等有关部门以及流域内有关设区的市人民政府编制，报省人民政府批准", "流域面积在二百平方公里以上五百平方公里以下的河流、跨县（市、区）的河流以及县（市、区）边界河流的流域综合规划，由设区的市人民政府水行政主管部门会同发展和改革等有关部门以及流域内有关县（市、区）人民政府编制，报设区的市人民政府批准", "其他河流的流域综合规划，由县级人民政府水行政主管部门会同发展和改革等有关部门以及流域内有关乡（镇）人民政府编制，报县级人民政府批准"]⟩
theorem rule_2cd644869775_10 (i : Nat) (e : Evidence) :
    review check_2cd644869775_10 i e = positive check_2cd644869775_10.mode ↔
    e.scope check_2cd644869775_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2cd644869775_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2cd644869775_10 i e
example : tests check_2cd644869775_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第四十七条（节选）　测绘地理信息基础设施包括下列用于测绘地理信息活动的标志、场所：（一）永久性测量标志；（二）卫星导航定位基准站；（三）测绘专用仪器计量检定场；（四）法律、法规规定的其他测绘地理信息基础设施。
按项核对列明范围
-/
def check_5ca802163610_47 : Rule :=
  ⟨"测绘地理信息基础设施包括下列用于测绘地理信息活动的标志、场所：", .includeItem, ["永久性测量标志", "卫星导航定位基准站", "测绘专用仪器计量检定场", "法律、法规规定的其他测绘地理信息基础设施"]⟩
theorem rule_5ca802163610_47 (i : Nat) (e : Evidence) :
    review check_5ca802163610_47 i e = positive check_5ca802163610_47.mode ↔
    e.scope check_5ca802163610_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5ca802163610_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5ca802163610_47 i e
example : tests check_5ca802163610_47 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第三十六条（节选）　物业服务合同（包括前期物业服务合同）应当约定下列主要事项：（一）物业名称、地址、类型、建筑面积等物业的基本情况；（二）物业服务合同期限、服务事项和服务质量；（三）物业服务费的标准和收取办法；（四）物业水电公摊费分摊方式；（五）业主和物业服务企业的权利义务；（六）专项维修资金的使用；（七）物业服务人员办公用房、业主委员会办公用房管理、使用以及分配比例；（八）共用部位及共用设施设备的经营管理费用；（九）物业使用中对禁止性行为的管理措施；（十）争议处理方式；（十一）服务交接；（十二）违约责任。
按项核对办理要求
-/
def check_52156570acf2_36 : Rule :=
  ⟨"物业服务合同（包括前期物业服务合同）应当约定下列主要事项：", .duty, ["物业名称、地址、类型、建筑面积等物业的基本情况", "物业服务合同期限、服务事项和服务质量", "物业服务费的标准和收取办法", "物业水电公摊费分摊方式", "业主和物业服务企业的权利义务", "专项维修资金的使用", "物业服务人员办公用房、业主委员会办公用房管理、使用以及分配比例", "共用部位及共用设施设备的经营管理费用", "物业使用中对禁止性行为的管理措施", "争议处理方式", "服务交接", "违约责任"]⟩
theorem rule_52156570acf2_36 (i : Nat) (e : Evidence) :
    review check_52156570acf2_36 i e = positive check_52156570acf2_36.mode ↔
    e.scope check_52156570acf2_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52156570acf2_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_52156570acf2_36 i e
example : tests check_52156570acf2_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第四十四条（节选）　物业承接查验前二十日内，建设单位应当向物业服务企业移交下列资料，并将复印件或者电子文档交物业所在地乡（镇）人民政府或者街道办事处存档：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）设施设备清单及其安装、使用和维护保养等技术资料；（三）供水、供电、供气、供热、通信、有线电视等准许使用文件；（四）物业质量保修文件和物业使用说明文件；（五）物业管理用房的清单；（六）承接查验所必需的其他资料。
按项核对办理要求
-/
def check_52156570acf2_44 : Rule :=
  ⟨"物业承接查验前二十日内，建设单位应当向物业服务企业移交下列资料，并将复印件或者电子文档交物业所在地乡（镇）人民政府或者街道办事处存档：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "设施设备清单及其安装、使用和维护保养等技术资料", "供水、供电、供气、供热、通信、有线电视等准许使用文件", "物业质量保修文件和物业使用说明文件", "物业管理用房的清单", "承接查验所必需的其他资料"]⟩
theorem rule_52156570acf2_44 (i : Nat) (e : Evidence) :
    review check_52156570acf2_44 i e = positive check_52156570acf2_44.mode ↔
    e.scope check_52156570acf2_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52156570acf2_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_52156570acf2_44 i e
example : tests check_52156570acf2_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第二十六条（节选）　用户享有下列权利：(一)安全、连续用电；(二)使用符合国家标准或者电力行业标准的电能；(三)查询用电业务办理、用电量、电价和电费信息；(四)自主选择受电设施建设的设计、施工、监理和设备材料供应单位；(五)国家法律法规规定的其他权利。
按项核对权利行使
-/
def check_e3195043a382_26 : Rule :=
  ⟨"用户享有下列权利：", .right, ["安全、连续用电", "使用符合国家标准或者电力行业标准的电能", "查询用电业务办理、用电量、电价和电费信息", "自主选择受电设施建设的设计、施工、监理和设备材料供应单位", "国家法律法规规定的其他权利"]⟩
theorem rule_e3195043a382_26 (i : Nat) (e : Evidence) :
    review check_e3195043a382_26 i e = positive check_e3195043a382_26.mode ↔
    e.scope check_e3195043a382_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3195043a382_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e3195043a382_26 i e
example : tests check_e3195043a382_26 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第二十七条（节选）　供电企业不得实施下列损害用户权益的行为：(一)不执行国家规定的电价政策，擅自设立收费项目或者变更收费标准；(二)无正当理由拒绝受理用电申请或者供电；(三)不按照规定中止供电、限电；(四)违反国家规定擅自增设供电条件；(五)其他违反国家法律法规损害用户权益的行为。
按项核对明列禁止
-/
def check_e3195043a382_27 : Rule :=
  ⟨"供电企业不得实施下列损害用户权益的行为：", .ban, ["不执行国家规定的电价政策，擅自设立收费项目或者变更收费标准", "无正当理由拒绝受理用电申请或者供电", "不按照规定中止供电、限电", "违反国家规定擅自增设供电条件", "其他违反国家法律法规损害用户权益的行为"]⟩
theorem rule_e3195043a382_27 (i : Nat) (e : Evidence) :
    review check_e3195043a382_27 i e = positive check_e3195043a382_27.mode ↔
    e.scope check_e3195043a382_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3195043a382_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e3195043a382_27 i e
example : tests check_e3195043a382_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第十条（节选）　红色文化遗存实行认定制度，按照下列规定进行认定和公布：（一）设区的市范围内的红色文化遗存由设区的市人民政府确定的红色文化遗存管理部门认定和公布；（二）跨设区的市的红色文化遗存由省人民政府红色文化遗存管理部门认定和公布。
按项核对办理规定
-/
def check_3e274fecfd86_10 : Rule :=
  ⟨"红色文化遗存实行认定制度，按照下列规定进行认定和公布：", .standard, ["设区的市范围内的红色文化遗存由设区的市人民政府确定的红色文化遗存管理部门认定和公布", "跨设区的市的红色文化遗存由省人民政府红色文化遗存管理部门认定和公布"]⟩
theorem rule_3e274fecfd86_10 (i : Nat) (e : Evidence) :
    review check_3e274fecfd86_10 i e = positive check_3e274fecfd86_10.mode ↔
    e.scope check_3e274fecfd86_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e274fecfd86_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3e274fecfd86_10 i e
example : tests check_3e274fecfd86_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第四十六条（节选）　行政执法机关应当通过政府门户网站或者本机关网站，主动公示下列内容：（一）权责事项清单、随机抽查事项清单；（二）承办机构；（三）申请启动行政执法程序的有关内容；（四）办公地址、办公时间以及联系电话、传真号码、电子邮箱等联系方式；（五）投诉举报方式和途径；（六）其他依法应当主动公示的内容。
按项核对办理要求
-/
def check_10af3cef6da8_46 : Rule :=
  ⟨"行政执法机关应当通过政府门户网站或者本机关网站，主动公示下列内容：", .duty, ["权责事项清单、随机抽查事项清单", "承办机构", "申请启动行政执法程序的有关内容", "办公地址、办公时间以及联系电话、传真号码、电子邮箱等联系方式", "投诉举报方式和途径", "其他依法应当主动公示的内容"]⟩
theorem rule_10af3cef6da8_46 (i : Nat) (e : Evidence) :
    review check_10af3cef6da8_46 i e = positive check_10af3cef6da8_46.mode ↔
    e.scope check_10af3cef6da8_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_10af3cef6da8_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_10af3cef6da8_46 i e
example : tests check_10af3cef6da8_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第二十八条（节选）　出租汽车客运驾驶员营运时应当文明行车、优质服务并遵守下列规定：（一）随车携带《出租汽车车辆营运证》、《出租汽车驾驶员从业资格证》，按照规范放置道路运输管理机构配发的服务监督卡；（二）不得将出租汽车交给无《出租汽车驾驶员从业资格证》的人员驾驶从事经营活动；（三）按照规定使用经检定合格的里程计价器，并主动向乘客出具营运车票；（四）无正当理由不得拒载或者未经乘客同意招徕其他乘客同乘；（五）营运途中不得有甩客、无故绕行或者其他刁难、欺骗、勒索乘客的行为；（六）交接班前在车辆明显位置明示交接班时段和去向。
按项核对办理要求
-/
def check_5a4237eca946_28 : Rule :=
  ⟨"出租汽车客运驾驶员营运时应当文明行车、优质服务并遵守下列规定：", .duty, ["随车携带《出租汽车车辆营运证》、《出租汽车驾驶员从业资格证》，按照规范放置道路运输管理机构配发的服务监督卡", "不得将出租汽车交给无《出租汽车驾驶员从业资格证》的人员驾驶从事经营活动", "按照规定使用经检定合格的里程计价器，并主动向乘客出具营运车票", "无正当理由不得拒载或者未经乘客同意招徕其他乘客同乘", "营运途中不得有甩客、无故绕行或者其他刁难、欺骗、勒索乘客的行为", "交接班前在车辆明显位置明示交接班时段和去向"]⟩
theorem rule_5a4237eca946_28 (i : Nat) (e : Evidence) :
    review check_5a4237eca946_28 i e = positive check_5a4237eca946_28.mode ↔
    e.scope check_5a4237eca946_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a4237eca946_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5a4237eca946_28 i e
example : tests check_5a4237eca946_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第十条（节选）　江河防洪规划按照下列规定由县级以上地方人民政府水行政主管部门会同同级有关部门及有关地区编制，报同级人民政府批准，并报上一级人民政府水行政主管部门备案：（一）一级河道、二级河道的防洪规划由省人民政府水行政主管部门编制；（二）三级河道的防洪规划由设区的市人民政府水行政主管部门编制；（三）四级河道、五级河道的防洪规划由县（市、区）人民政府水行政主管部门编制。
按项核对办理规定
-/
def check_f0948cd3f72e_10 : Rule :=
  ⟨"江河防洪规划按照下列规定由县级以上地方人民政府水行政主管部门会同同级有关部门及有关地区编制，报同级人民政府批准，并报上一级人民政府水行政主管部门备案：", .standard, ["一级河道、二级河道的防洪规划由省人民政府水行政主管部门编制", "三级河道的防洪规划由设区的市人民政府水行政主管部门编制", "四级河道、五级河道的防洪规划由县（市、区）人民政府水行政主管部门编制"]⟩
theorem rule_f0948cd3f72e_10 (i : Nat) (e : Evidence) :
    review check_f0948cd3f72e_10 i e = positive check_f0948cd3f72e_10.mode ↔
    e.scope check_f0948cd3f72e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0948cd3f72e_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0948cd3f72e_10 i e
example : tests check_f0948cd3f72e_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十条（节选）　河道规划治导线按照下列规定拟定，报同级人民政府批准：（一）一级河道、二级河道中的晋江和九龙江下游的河道规划治导线由省人民政府水行政主管部门拟定；（二）除二级河道中的晋江和九龙江下游外的二级河道、三级河道的河道规划治导线由设区的市人民政府水行政主管部门拟定；（三）四级河道、五级河道的河道规划治导线由县（市、区）人民政府水行政主管部门拟定。
按项核对办理规定
-/
def check_f0948cd3f72e_20 : Rule :=
  ⟨"河道规划治导线按照下列规定拟定，报同级人民政府批准：", .standard, ["一级河道、二级河道中的晋江和九龙江下游的河道规划治导线由省人民政府水行政主管部门拟定", "除二级河道中的晋江和九龙江下游外的二级河道、三级河道的河道规划治导线由设区的市人民政府水行政主管部门拟定", "四级河道、五级河道的河道规划治导线由县（市、区）人民政府水行政主管部门拟定"]⟩
theorem rule_f0948cd3f72e_20 (i : Nat) (e : Evidence) :
    review check_f0948cd3f72e_20 i e = positive check_f0948cd3f72e_20.mode ↔
    e.scope check_f0948cd3f72e_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0948cd3f72e_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0948cd3f72e_20 i e
example : tests check_f0948cd3f72e_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第二十七条（节选）　鼓励和支持公民、法人和其他组织通过下列方式参与非物质文化遗产的传承与传播：（一）将持有的非物质文化遗产原始资料和实物捐赠或者委托政府设立的收藏、研究以及其他文化机构收藏、保管、展出；（二）兴办专题博物馆、专门展室，展示传播非物质文化遗产；（三）以非物质文化遗产为题材，弘扬中华优秀传统文化的文学艺术创作；（四）资助非物质文化遗产的传承和传播。
按项核对政策支持
-/
def check_a7b32e078eb1_27 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过下列方式参与非物质文化遗产的传承与传播：", .support, ["将持有的非物质文化遗产原始资料和实物捐赠或者委托政府设立的收藏、研究以及其他文化机构收藏、保管、展出", "兴办专题博物馆、专门展室，展示传播非物质文化遗产", "以非物质文化遗产为题材，弘扬中华优秀传统文化的文学艺术创作", "资助非物质文化遗产的传承和传播"]⟩
theorem rule_a7b32e078eb1_27 (i : Nat) (e : Evidence) :
    review check_a7b32e078eb1_27 i e = positive check_a7b32e078eb1_27.mode ↔
    e.scope check_a7b32e078eb1_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7b32e078eb1_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7b32e078eb1_27 i e
example : tests check_a7b32e078eb1_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第四十条（节选）　县级以上人大及其常委会对地方政府债务重点审查监督下列内容：（一）政府债务限额分配情况；（二）政府债务资金使用方向；（三）政府债务项目的合规性；（四）使用政府债务资金实施的重大建设项目进展情况；（五）政府债务风险防范化解等情况；（六）政府债务信息披露情况；（七）其他与政府债务有关的重要事项。
按项核对审议与决定事项
-/
def check_d4eef2272051_40 : Rule :=
  ⟨"县级以上人大及其常委会对地方政府债务重点审查监督下列内容：", .agenda, ["政府债务限额分配情况", "政府债务资金使用方向", "政府债务项目的合规性", "使用政府债务资金实施的重大建设项目进展情况", "政府债务风险防范化解等情况", "政府债务信息披露情况", "其他与政府债务有关的重要事项"]⟩
theorem rule_d4eef2272051_40 (i : Nat) (e : Evidence) :
    review check_d4eef2272051_40 i e = positive check_d4eef2272051_40.mode ↔
    e.scope check_d4eef2272051_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4eef2272051_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4eef2272051_40 i e
example : tests check_d4eef2272051_40 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第四十二条（节选）　县级以上地方人民政府应当完整、真实报告政府债务，细化、完善以下内容：（一）在预算草案及其报告中，反映上一年度政府债券发行、资金使用和偿还、债务风险、债务余额情况，本年度举借债务的主要用途等情况；（二）在预算调整方案及其报告中，反映本级人民政府举借债务的必要性和合法性，本地区及本级人民政府债务总体规模、结构和风险情况，上级人民政府下达本地区的政府债务限额、新增债务规模和限额分配等情况，本级人民政府债务限额和预计余额、新增债务规模和结构、项目安排等情况，本级人民政府债务资金主要使用方向、项目安排、偿还计划等情况；（三）在决算草案及其报告中，反映本级人民政府债务规模、结构、使用、偿还等情况。
按项核对办理要求
-/
def check_d4eef2272051_42 : Rule :=
  ⟨"县级以上地方人民政府应当完整、真实报告政府债务，细化、完善以下内容：", .duty, ["在预算草案及其报告中，反映上一年度政府债券发行、资金使用和偿还、债务风险、债务余额情况，本年度举借债务的主要用途等情况", "在预算调整方案及其报告中，反映本级人民政府举借债务的必要性和合法性，本地区及本级人民政府债务总体规模、结构和风险情况，上级人民政府下达本地区的政府债务限额、新增债务规模和限额分配等情况，本级人民政府债务限额和预计余额、新增债务规模和结构、项目安排等情况，本级人民政府债务资金主要使用方向、项目安排、偿还计划等情况", "在决算草案及其报告中，反映本级人民政府债务规模、结构、使用、偿还等情况"]⟩
theorem rule_d4eef2272051_42 (i : Nat) (e : Evidence) :
    review check_d4eef2272051_42 i e = positive check_d4eef2272051_42.mode ↔
    e.scope check_d4eef2272051_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4eef2272051_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4eef2272051_42 i e
example : tests check_d4eef2272051_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第四十八条（节选）　审计查出问题整改情况的报告应当与审计工作报告指出的问题和提出的建议相对应，重点说明下列内容：（一）本级人大常委会有关决议以及审议意见落实情况；（二）审计查出问题整改情况；（三）审计移交、移送违纪违法事项以及对相关责任人的处理情况；（四）尚未完成整改的主要问题及其原因；（五）进一步落实整改的措施以及建议；（六）其他需要报告的重要事项。
按项核对办理要求
-/
def check_d4eef2272051_48 : Rule :=
  ⟨"审计查出问题整改情况的报告应当与审计工作报告指出的问题和提出的建议相对应，重点说明下列内容：", .duty, ["本级人大常委会有关决议以及审议意见落实情况", "审计查出问题整改情况", "审计移交、移送违纪违法事项以及对相关责任人的处理情况", "尚未完成整改的主要问题及其原因", "进一步落实整改的措施以及建议", "其他需要报告的重要事项"]⟩
theorem rule_d4eef2272051_48 (i : Nat) (e : Evidence) :
    review check_d4eef2272051_48 i e = positive check_d4eef2272051_48.mode ↔
    e.scope check_d4eef2272051_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4eef2272051_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4eef2272051_48 i e
example : tests check_d4eef2272051_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十六条（节选）　风景名胜区内经核准的建设项目，应当依法履行下列基本建设程序后，方可开工建设：(一)建设单位或者个人持建设项目选址方案核准文件，向所在地人民政府城乡规划主管部门申请办理建设项目选址意见书和建设用地规划许可证；(二)建设单位或者个人取得建设用地规划许可证后，依法向所在地人民政府城乡规划主管部门申请办理建设工程规划许可证；(三)建设项目依法需要办理施工许可的，由取得建设工程规划许可证的建设单位或者个人向所在地人民政府住房和城乡建设主管部门申请办理建设工程施工许可。
按项核对办理要求
-/
def check_73e408255b19_26 : Rule :=
  ⟨"风景名胜区内经核准的建设项目，应当依法履行下列基本建设程序后，方可开工建设：", .duty, ["建设单位或者个人持建设项目选址方案核准文件，向所在地人民政府城乡规划主管部门申请办理建设项目选址意见书和建设用地规划许可证", "建设单位或者个人取得建设用地规划许可证后，依法向所在地人民政府城乡规划主管部门申请办理建设工程规划许可证", "建设项目依法需要办理施工许可的，由取得建设工程规划许可证的建设单位或者个人向所在地人民政府住房和城乡建设主管部门申请办理建设工程施工许可"]⟩
theorem rule_73e408255b19_26 (i : Nat) (e : Evidence) :
    review check_73e408255b19_26 i e = positive check_73e408255b19_26.mode ↔
    e.scope check_73e408255b19_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73e408255b19_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_73e408255b19_26 i e
example : tests check_73e408255b19_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
