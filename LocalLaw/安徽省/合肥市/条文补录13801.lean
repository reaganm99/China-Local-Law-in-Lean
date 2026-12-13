import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十六条（节选）　其他机动车辆不得进入。
适用语境与禁止行为
-/
def check_bc246a44de47_16 : Rule :=
  ⟨"其他机动车辆", "其他机动车辆", "", "进入", .ban⟩
theorem rule_bc246a44de47_16 (e : Evidence) :
    review check_bc246a44de47_16 e = outcome check_bc246a44de47_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc246a44de47_16.context = .yes ∧ e.party check_bc246a44de47_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc246a44de47_16.action = .yes ∧ qualification check_bc246a44de47_16 e = .yes :=
  review_iff check_bc246a44de47_16 e
example : tests check_bc246a44de47_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第三十二条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会法制委员会、市人民代表大会常务委员会有关工作委员会以及县（市）区人民代表大会常务委员会可以向市人民代表大会常务委员会提出对本市法规解释的要求。
适用语境与选择办理
-/
def check_85032ca7f8cb_32 : Rule :=
  ⟨"市人民政府、市中级人民法院、市人民检察院和市人民代表大会法制委员会、市人民代表大会常务委员会有关工作委员会以及县（市）区人民代表大会常务委员会", "市人民政府、市中级人民法院、市人民检察院和市人民代表大会法制委员会、市人民代表大会常务委员会有关工作委员会以及县（市）区人民代表大会常务委员会", "", "向市人民代表大会常务委员会提出对本市法规解释的要求", .choice⟩
theorem rule_85032ca7f8cb_32 (e : Evidence) :
    review check_85032ca7f8cb_32 e = outcome check_85032ca7f8cb_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_85032ca7f8cb_32.context = .yes ∧ e.party check_85032ca7f8cb_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85032ca7f8cb_32.action = .yes ∧ qualification check_85032ca7f8cb_32 e = .yes :=
  review_iff check_85032ca7f8cb_32 e
example : tests check_85032ca7f8cb_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第六条（节选）　工商联、工会、共青团、妇联、残联以及其他社会组织，应当协同做好促进民营经济发展工作，并维护民营经济组织的合法权益。
适用语境与履行义务
-/
def check_a9054735f30c_6 : Rule :=
  ⟨"工商联、工会、共青团、妇联、残联以及其他社会组织", "工商联、工会、共青团、妇联、残联以及其他社会组织", "", "协同做好促进民营经济发展工作，并维护民营经济组织的合法权益", .duty⟩
theorem rule_a9054735f30c_6 (e : Evidence) :
    review check_a9054735f30c_6 e = outcome check_a9054735f30c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9054735f30c_6.context = .yes ∧ e.party check_a9054735f30c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9054735f30c_6.action = .yes ∧ qualification check_a9054735f30c_6 e = .yes :=
  review_iff check_a9054735f30c_6 e
example : tests check_a9054735f30c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第四十五条（节选）　本条例规定设立的专项资金、纾困救助基金，以及给予民营经济组织的各项奖励、优惠、补贴等，市、县（市）区人民政府应当在本条例颁布实施后六个月内制定具体实施细则。
适用语境与履行义务
-/
def check_a9054735f30c_45 : Rule :=
  ⟨"本条例规定设立的专项资金、纾困救助基金，以及给予民营经济组织的各项奖励、优惠、补贴等", "市、县（市）区人民政府", "", "在本条例颁布实施后六个月内制定具体实施细则", .duty⟩
theorem rule_a9054735f30c_45 (e : Evidence) :
    review check_a9054735f30c_45 e = outcome check_a9054735f30c_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9054735f30c_45.context = .yes ∧ e.party check_a9054735f30c_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9054735f30c_45.action = .yes ∧ qualification check_a9054735f30c_45 e = .yes :=
  review_iff check_a9054735f30c_45 e
example : tests check_a9054735f30c_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第四条（节选）　市、县（市）区人民政府应当加强领导，建立养犬管理工作协调机制，将养犬管理作为创建文明城市和社会综合治理的重要内容。
适用语境与履行义务
-/
def check_0ed234e1bec3_4 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "加强领导，建立养犬管理工作协调机制，将养犬管理作为创建文明城市和社会综合治理的重要内容", .duty⟩
theorem rule_0ed234e1bec3_4 (e : Evidence) :
    review check_0ed234e1bec3_4 e = outcome check_0ed234e1bec3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ed234e1bec3_4.context = .yes ∧ e.party check_0ed234e1bec3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ed234e1bec3_4.action = .yes ∧ qualification check_0ed234e1bec3_4 e = .yes :=
  review_iff check_0ed234e1bec3_4 e
example : tests check_0ed234e1bec3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第六条（节选）　经济信息化行政部门应当对电力、通信、工业地下管线实施行业监督和管理。
适用语境与履行义务
-/
def check_7e4dea7042cf_6 : Rule :=
  ⟨"经济信息化行政部门", "经济信息化行政部门", "", "对电力、通信、工业地下管线实施行业监督和管理", .duty⟩
theorem rule_7e4dea7042cf_6 (e : Evidence) :
    review check_7e4dea7042cf_6 e = outcome check_7e4dea7042cf_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e4dea7042cf_6.context = .yes ∧ e.party check_7e4dea7042cf_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e4dea7042cf_6.action = .yes ∧ qualification check_7e4dea7042cf_6 e = .yes :=
  review_iff check_7e4dea7042cf_6 e
example : tests check_7e4dea7042cf_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第十三条（节选）　编制控制性详细规划，可以根据实际情况，结合城市空间布局、规划管理要求，以及社区边界、城乡建设要求等，将建设地区划分为若干规划控制单元，组织编制单元规划。
适用语境与选择办理
-/
def check_17f0adbb0342_13 : Rule :=
  ⟨"编制控制性详细规划", "编制控制性详细规划", "", "根据实际情况，结合城市空间布局、规划管理要求，以及社区边界、城乡建设要求等，将建设地区划分为若干规划控制单元，组织编制单元规划", .choice⟩
theorem rule_17f0adbb0342_13 (e : Evidence) :
    review check_17f0adbb0342_13 e = outcome check_17f0adbb0342_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_17f0adbb0342_13.context = .yes ∧ e.party check_17f0adbb0342_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17f0adbb0342_13.action = .yes ∧ qualification check_17f0adbb0342_13 e = .yes :=
  review_iff check_17f0adbb0342_13 e
example : tests check_17f0adbb0342_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第十二条（节选）　城市新建区绿化用地面积应当不低于总用地面积的百分之三十八，改建区绿化用地面积不低于总用地面积的百分之二十五。
适用语境与履行义务
-/
def check_b01603cd0151_12 : Rule :=
  ⟨"城市新建区绿化用地面积", "城市新建区绿化用地面积", "", "不低于总用地面积的百分之三十八，改建区绿化用地面积不低于总用地面积的百分之二十五", .duty⟩
theorem rule_b01603cd0151_12 (e : Evidence) :
    review check_b01603cd0151_12 e = outcome check_b01603cd0151_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b01603cd0151_12.context = .yes ∧ e.party check_b01603cd0151_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b01603cd0151_12.action = .yes ∧ qualification check_b01603cd0151_12 e = .yes :=
  review_iff check_b01603cd0151_12 e
example : tests check_b01603cd0151_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第十条（节选）　企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，市、县（市）区人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品。
适用语境与选择办理
-/
def check_efcd18cdaea5_10 : Rule :=
  ⟨"企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，市、县（市）区人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，市、县（市）区人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "", "依法查封、扣押有关场所、船舶、设施、设备、工具、物品", .choice⟩
theorem rule_efcd18cdaea5_10 (e : Evidence) :
    review check_efcd18cdaea5_10 e = outcome check_efcd18cdaea5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_efcd18cdaea5_10.context = .yes ∧ e.party check_efcd18cdaea5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efcd18cdaea5_10.action = .yes ∧ qualification check_efcd18cdaea5_10 e = .yes :=
  review_iff check_efcd18cdaea5_10 e
example : tests check_efcd18cdaea5_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第四条（节选）　交通运输部门应当加强对从事机动车排放维修经营活动的监督管理。
适用语境与履行义务
-/
def check_9fa3009e1518_4 : Rule :=
  ⟨"交通运输部门", "交通运输部门", "", "加强对从事机动车排放维修经营活动的监督管理", .duty⟩
theorem rule_9fa3009e1518_4 (e : Evidence) :
    review check_9fa3009e1518_4 e = outcome check_9fa3009e1518_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa3009e1518_4.context = .yes ∧ e.party check_9fa3009e1518_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa3009e1518_4.action = .yes ∧ qualification check_9fa3009e1518_4 e = .yes :=
  review_iff check_9fa3009e1518_4 e
example : tests check_9fa3009e1518_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第三条（节选）　保护水环境应当坚持科学规划、统一管理、分级负责、综合治理、公众参与的原则。
适用语境与履行义务
-/
def check_9dc5c5065217_3 : Rule :=
  ⟨"保护水环境", "保护水环境", "", "坚持科学规划、统一管理、分级负责、综合治理、公众参与的原则", .duty⟩
theorem rule_9dc5c5065217_3 (e : Evidence) :
    review check_9dc5c5065217_3 e = outcome check_9dc5c5065217_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc5c5065217_3.context = .yes ∧ e.party check_9dc5c5065217_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc5c5065217_3.action = .yes ∧ qualification check_9dc5c5065217_3 e = .yes :=
  review_iff check_9dc5c5065217_3 e
example : tests check_9dc5c5065217_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第十六条（节选）　奖励应当以精神鼓励为主，适当予以物质奖励。
适用语境与履行义务
-/
def check_4563cd8632d4_16 : Rule :=
  ⟨"奖励", "奖励", "", "以精神鼓励为主，适当予以物质奖励", .duty⟩
theorem rule_4563cd8632d4_16 (e : Evidence) :
    review check_4563cd8632d4_16 e = outcome check_4563cd8632d4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4563cd8632d4_16.context = .yes ∧ e.party check_4563cd8632d4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4563cd8632d4_16.action = .yes ∧ qualification check_4563cd8632d4_16 e = .yes :=
  review_iff check_4563cd8632d4_16 e
example : tests check_4563cd8632d4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十三条（节选）　建筑物所有权人或者使用权人与物业服务企业签订物业服务合同时，可以约定载明符合绿色建筑特点的物业管理内容，并做好建筑物的围护结构、用能设备、可再生能源设备等日常维护工作。
适用语境与选择办理
-/
def check_70211215ceab_23 : Rule :=
  ⟨"建筑物所有权人或者使用权人与物业服务企业签订物业服务合同时", "建筑物所有权人或者使用权人与物业服务企业签订物业服务合同时", "", "约定载明符合绿色建筑特点的物业管理内容，并做好建筑物的围护结构、用能设备、可再生能源设备等日常维护工作", .choice⟩
theorem rule_70211215ceab_23 (e : Evidence) :
    review check_70211215ceab_23 e = outcome check_70211215ceab_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_70211215ceab_23.context = .yes ∧ e.party check_70211215ceab_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70211215ceab_23.action = .yes ∧ qualification check_70211215ceab_23 e = .yes :=
  review_iff check_70211215ceab_23 e
example : tests check_70211215ceab_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十五条（节选）　建筑能耗监测系统应当与建筑智能化系统统一设计、同步安装。
适用语境与履行义务
-/
def check_70211215ceab_25 : Rule :=
  ⟨"建筑能耗监测系统", "建筑能耗监测系统", "", "与建筑智能化系统统一设计、同步安装", .duty⟩
theorem rule_70211215ceab_25 (e : Evidence) :
    review check_70211215ceab_25 e = outcome check_70211215ceab_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_70211215ceab_25.context = .yes ∧ e.party check_70211215ceab_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70211215ceab_25.action = .yes ∧ qualification check_70211215ceab_25 e = .yes :=
  review_iff check_70211215ceab_25 e
example : tests check_70211215ceab_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
