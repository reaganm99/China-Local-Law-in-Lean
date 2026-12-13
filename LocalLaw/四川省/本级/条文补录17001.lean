import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十八条（节选）　劳动行政部门应当参加对安全设施的检查验收。
同一主体整组行为的履行义务
-/
def check_c96271d04ce1_18 : Rule :=
  ⟨"本条适用范围与共同条件", "劳动行政部门", "", "参加对安全设施的检查验收", .duty⟩
theorem rule_c96271d04ce1_18 (e : Evidence) :
    review check_c96271d04ce1_18 e = outcome check_c96271d04ce1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c96271d04ce1_18.context = .yes ∧ e.party check_c96271d04ce1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c96271d04ce1_18.action = .yes ∧ qualification check_c96271d04ce1_18 e = .yes :=
  review_iff check_c96271d04ce1_18 e
example : tests check_c96271d04ce1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第十八条（节选）　省、市（州）人民政府生态环境主管部门应当按照国务院生态环境主管部门的规定，根据有毒有害物质排放等情况，制定本行政区域土壤污染重点监管单位名录，向社会公开并适时更新。
同一主体整组行为的履行义务
-/
def check_bc2c28dcaf05_18 : Rule :=
  ⟨"本条适用范围与共同条件", "省、市（州）人民政府生态环境主管部门", "", "按照国务院生态环境主管部门的规定，根据有毒有害物质排放等情况，制定本行政区域土壤污染重点监管单位名录，向社会公开并适时更新", .duty⟩
theorem rule_bc2c28dcaf05_18 (e : Evidence) :
    review check_bc2c28dcaf05_18 e = outcome check_bc2c28dcaf05_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc2c28dcaf05_18.context = .yes ∧ e.party check_bc2c28dcaf05_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc2c28dcaf05_18.action = .yes ∧ qualification check_bc2c28dcaf05_18 e = .yes :=
  review_iff check_bc2c28dcaf05_18 e
example : tests check_bc2c28dcaf05_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十四条（节选）　从事废旧电子产品、电池回收利用，车船保养、清洗、修理、拆解及化学品贮存、运输、经营等活动的企业事业单位和个人，应当采取措施防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤和地下水造成污染。
同一主体整组行为的履行义务
-/
def check_bc2c28dcaf05_24 : Rule :=
  ⟨"从事废旧电子产品、电池回收利用", "车船保养、清洗、修理、拆解及化学品贮存、运输、经营等活动的企业事业单位和个人", "", "采取措施防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤和地下水造成污染", .duty⟩
theorem rule_bc2c28dcaf05_24 (e : Evidence) :
    review check_bc2c28dcaf05_24 e = outcome check_bc2c28dcaf05_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc2c28dcaf05_24.context = .yes ∧ e.party check_bc2c28dcaf05_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc2c28dcaf05_24.action = .yes ∧ qualification check_bc2c28dcaf05_24 e = .yes :=
  review_iff check_bc2c28dcaf05_24 e
example : tests check_bc2c28dcaf05_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第四十七条（节选）　地方各级人民政府应当深入挖掘古蜀文明、巴蜀文化、民族特色文化、四川历史名人文化等文化元素和内涵，将中华优秀传统文化融入景区，纳入旅游的线路设计、展陈展示、讲解体验等；
同一主体整组行为的履行义务
-/
def check_c49cfdfca5ba_47 : Rule :=
  ⟨"本条适用范围与共同条件", "地方各级人民政府", "", "深入挖掘古蜀文明、巴蜀文化、民族特色文化、四川历史名人文化等文化元素和内涵，将中华优秀传统文化融入景区，纳入旅游的线路设计、展陈展示、讲解体验等", .duty⟩
theorem rule_c49cfdfca5ba_47 (e : Evidence) :
    review check_c49cfdfca5ba_47 e = outcome check_c49cfdfca5ba_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_c49cfdfca5ba_47.context = .yes ∧ e.party check_c49cfdfca5ba_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c49cfdfca5ba_47.action = .yes ∧ qualification check_c49cfdfca5ba_47 e = .yes :=
  review_iff check_c49cfdfca5ba_47 e
example : tests check_c49cfdfca5ba_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第二十一条（节选）　国家机关决策和防灾减灾、国防建设、公共安全、环境保护、应急管理等公益事业需要使用水文监测资料的，水文机构应当按规定无偿提供。
同一主体整组行为的履行义务
-/
def check_4a58e0a5b1a2_21 : Rule :=
  ⟨"国家机关决策和防灾减灾、国防建设、公共安全、环境保护、应急管理等公益事业需要使用水文监测资料的", "水文机构", "", "按规定无偿提供", .duty⟩
theorem rule_4a58e0a5b1a2_21 (e : Evidence) :
    review check_4a58e0a5b1a2_21 e = outcome check_4a58e0a5b1a2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a58e0a5b1a2_21.context = .yes ∧ e.party check_4a58e0a5b1a2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a58e0a5b1a2_21.action = .yes ∧ qualification check_4a58e0a5b1a2_21 e = .yes :=
  review_iff check_4a58e0a5b1a2_21 e
example : tests check_4a58e0a5b1a2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第七十六条（节选）　因环境污染、生态破坏受到损害的单位和个人，有权依法要求污染者承担停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失等民事侵权责任。
同一主体整组行为的行使权利
-/
def check_e344322d1fe5_76 : Rule :=
  ⟨"本条适用范围与共同条件", "因环境污染、生态破坏受到损害的单位和个人", "", "依法要求污染者承担停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失等民事侵权责任", .right⟩
theorem rule_e344322d1fe5_76 (e : Evidence) :
    review check_e344322d1fe5_76 e = outcome check_e344322d1fe5_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_e344322d1fe5_76.context = .yes ∧ e.party check_e344322d1fe5_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e344322d1fe5_76.action = .yes ∧ qualification check_e344322d1fe5_76 e = .yes :=
  review_iff check_e344322d1fe5_76 e
example : tests check_e344322d1fe5_76 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第三十八条（节选）　公安机关、司法行政部门应当在强制隔离戒毒场所内开辟专门区域，或者设立专门的强制隔离戒毒场所，收戒病残强制隔离戒毒人员。
同一主体整组行为的履行义务
-/
def check_7458e3c7f8a3_38 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门", "", "在强制隔离戒毒场所内开辟专门区域，或者设立专门的强制隔离戒毒场所，收戒病残强制隔离戒毒人员", .duty⟩
theorem rule_7458e3c7f8a3_38 (e : Evidence) :
    review check_7458e3c7f8a3_38 e = outcome check_7458e3c7f8a3_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7458e3c7f8a3_38.context = .yes ∧ e.party check_7458e3c7f8a3_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7458e3c7f8a3_38.action = .yes ∧ qualification check_7458e3c7f8a3_38 e = .yes :=
  review_iff check_7458e3c7f8a3_38 e
example : tests check_7458e3c7f8a3_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第四十条（节选）　赤水河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府和街道办事处，可能发生水污染事故的企业事业单位和其他生产经营者，应当依法做好突发水污染事故的风险管控、应急准备、应急处置和事后恢复等工作。
同一主体整组行为的履行义务
-/
def check_f328f43bb027_40 : Rule :=
  ⟨"赤水河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府和街道办事处", "可能发生水污染事故的企业事业单位和其他生产经营者", "", "依法做好突发水污染事故的风险管控、应急准备、应急处置和事后恢复等工作", .duty⟩
theorem rule_f328f43bb027_40 (e : Evidence) :
    review check_f328f43bb027_40 e = outcome check_f328f43bb027_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_f328f43bb027_40.context = .yes ∧ e.party check_f328f43bb027_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f328f43bb027_40.action = .yes ∧ qualification check_f328f43bb027_40 e = .yes :=
  review_iff check_f328f43bb027_40 e
example : tests check_f328f43bb027_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
