import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四十五条（节选）　市、县（区）人民政府卫生健康主管部门应当对农贸市场病媒生物预防控制工作进行监督管理，指导开展爱国卫生活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_738bdd90df0a_45 : Rule :=
  ⟨"市、县（区）人民政府卫生健康主管部门", "市、县（区）人民政府卫生健康主管部门", "", "对农贸市场病媒生物预防控制工作进行监督管理，指导开展爱国卫生活动", .duty⟩
theorem rule_738bdd90df0a_45 (e : Evidence) :
    review check_738bdd90df0a_45 e = outcome check_738bdd90df0a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_738bdd90df0a_45.context = .yes ∧ e.party check_738bdd90df0a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_738bdd90df0a_45.action = .yes ∧ qualification check_738bdd90df0a_45 e = .yes :=
  review_iff check_738bdd90df0a_45 e
example : tests check_738bdd90df0a_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十一条（节选）　市人民代表大会在必要的时候，可以举行秘密会议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_04048ecbfdd0_21 : Rule :=
  ⟨"市人民代表大会在必要的时候，", "本分句依上下文确定的适用主体", "", "举行秘密会议", .choice⟩
theorem rule_04048ecbfdd0_21 (e : Evidence) :
    review check_04048ecbfdd0_21 e = outcome check_04048ecbfdd0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_04048ecbfdd0_21.context = .yes ∧ e.party check_04048ecbfdd0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04048ecbfdd0_21.action = .yes ∧ qualification check_04048ecbfdd0_21 e = .yes :=
  review_iff check_04048ecbfdd0_21 e
example : tests check_04048ecbfdd0_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第十二条（节选）　公民、法人和其他组织索取书面信息资料，有关机关应当提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9422a839238_12 : Rule :=
  ⟨"公民、法人和其他组织索取书面信息资料", "有关机关", "", "提供", .duty⟩
theorem rule_f9422a839238_12 (e : Evidence) :
    review check_f9422a839238_12 e = outcome check_f9422a839238_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_12.context = .yes ∧ e.party check_f9422a839238_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_12.action = .yes ∧ qualification check_f9422a839238_12 e = .yes :=
  review_iff check_f9422a839238_12 e
example : tests check_f9422a839238_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第五条（节选）　街道办事处、镇（乡）人民政府应当配合有关部门做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9646b249413f_5 : Rule :=
  ⟨"街道办事处、镇（乡）人民政府", "街道办事处、镇（乡）人民政府", "", "配合有关部门做好养犬管理工作", .duty⟩
theorem rule_9646b249413f_5 (e : Evidence) :
    review check_9646b249413f_5 e = outcome check_9646b249413f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9646b249413f_5.context = .yes ∧ e.party check_9646b249413f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9646b249413f_5.action = .yes ∧ qualification check_9646b249413f_5 e = .yes :=
  review_iff check_9646b249413f_5 e
example : tests check_9646b249413f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第十七条（节选）　历史文化名城保护规划的编制应当注重整体保护，保持和延续其传统格局、历史风貌和空间尺度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b54e1fab548_17 : Rule :=
  ⟨"历史文化名城保护规划的编制", "本分句依上下文确定的适用主体", "", "注重整体保护，保持和延续其传统格局、历史风貌和空间尺度", .duty⟩
theorem rule_1b54e1fab548_17 (e : Evidence) :
    review check_1b54e1fab548_17 e = outcome check_1b54e1fab548_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b54e1fab548_17.context = .yes ∧ e.party check_1b54e1fab548_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b54e1fab548_17.action = .yes ∧ qualification check_1b54e1fab548_17 e = .yes :=
  review_iff check_1b54e1fab548_17 e
example : tests check_1b54e1fab548_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十条（节选）　新城区开发、旧城区改造、居住小区建设和飞机场、火车站、长途汽车站、码头、大型商业中心、大型文化娱乐场所、旅游景点和体育场馆等工程项目在规划、建设时，应当按照公共汽车电车客运发展规划，配套建设公共汽车电车站点以及相应的停车场，并与主体工程同步设计、同步施工、同步验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abe2e8cb0423_10 : Rule :=
  ⟨"新城区开发、旧城区改造、居住小区建设和飞机场、火车站、长途汽车站、码头、大型商业中心、大型文化娱乐场所、旅游景点和体育场馆等工程项目在规划、建设时，", "本分句依上下文确定的适用主体", "", "按照公共汽车电车客运发展规划，配套建设公共汽车电车站点以及相应的停车场，并与主体工程同步设计、同步施工、同步验收", .duty⟩
theorem rule_abe2e8cb0423_10 (e : Evidence) :
    review check_abe2e8cb0423_10 e = outcome check_abe2e8cb0423_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_10.context = .yes ∧ e.party check_abe2e8cb0423_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_10.action = .yes ∧ qualification check_abe2e8cb0423_10 e = .yes :=
  review_iff check_abe2e8cb0423_10 e
example : tests check_abe2e8cb0423_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十九条（节选）　市客运管理机构组织调解时，可以参照道路交通事故处理的有关标准进行调解。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abe2e8cb0423_29 : Rule :=
  ⟨"市客运管理机构组织调解时，", "本分句依上下文确定的适用主体", "", "参照道路交通事故处理的有关标准进行调解", .choice⟩
theorem rule_abe2e8cb0423_29 (e : Evidence) :
    review check_abe2e8cb0423_29 e = outcome check_abe2e8cb0423_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_abe2e8cb0423_29.context = .yes ∧ e.party check_abe2e8cb0423_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abe2e8cb0423_29.action = .yes ∧ qualification check_abe2e8cb0423_29 e = .yes :=
  review_iff check_abe2e8cb0423_29 e
example : tests check_abe2e8cb0423_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十七条（节选）　城市其他绿化用地，任何单位和个人不得擅自占用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6ecceefda9d_27 : Rule :=
  ⟨"城市其他绿化用地", "任何单位和个人", "", "擅自占用", .ban⟩
theorem rule_a6ecceefda9d_27 (e : Evidence) :
    review check_a6ecceefda9d_27 e = outcome check_a6ecceefda9d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6ecceefda9d_27.context = .yes ∧ e.party check_a6ecceefda9d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6ecceefda9d_27.action = .yes ∧ qualification check_a6ecceefda9d_27 e = .yes :=
  review_iff check_a6ecceefda9d_27 e
example : tests check_a6ecceefda9d_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第三十四条（节选）　城市绿化主管部门应当对单位绿化及树木更新改造提供技术指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6ecceefda9d_34 : Rule :=
  ⟨"城市绿化主管部门", "城市绿化主管部门", "", "对单位绿化及树木更新改造提供技术指导", .duty⟩
theorem rule_a6ecceefda9d_34 (e : Evidence) :
    review check_a6ecceefda9d_34 e = outcome check_a6ecceefda9d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6ecceefda9d_34.context = .yes ∧ e.party check_a6ecceefda9d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6ecceefda9d_34.action = .yes ∧ qualification check_a6ecceefda9d_34 e = .yes :=
  review_iff check_a6ecceefda9d_34 e
example : tests check_a6ecceefda9d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第二十一条（节选）　城市道路养护、维修专用车辆应当使用统一标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40c423ded152_21 : Rule :=
  ⟨"城市道路养护、维修专用车辆", "本分句依上下文确定的适用主体", "", "使用统一标志", .duty⟩
theorem rule_40c423ded152_21 (e : Evidence) :
    review check_40c423ded152_21 e = outcome check_40c423ded152_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_40c423ded152_21.context = .yes ∧ e.party check_40c423ded152_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40c423ded152_21.action = .yes ∧ qualification check_40c423ded152_21 e = .yes :=
  review_iff check_40c423ded152_21 e
example : tests check_40c423ded152_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三十二条（节选）　因管线发生事故需要紧急抢修的，管线单位可以先行挖掘城市道路抢修，同时通知城市道路主管部门、公安交通管理部门和市城市管理行政执法部门，并在二十四小时内补办相关审批手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40c423ded152_32 : Rule :=
  ⟨"因管线发生事故需要紧急抢修的", "管线单位", "", "先行挖掘城市道路抢修，同时通知城市道路主管部门、公安交通管理部门和市城市管理行政执法部门，并在二十四小时内补办相关审批手续", .choice⟩
theorem rule_40c423ded152_32 (e : Evidence) :
    review check_40c423ded152_32 e = outcome check_40c423ded152_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_40c423ded152_32.context = .yes ∧ e.party check_40c423ded152_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40c423ded152_32.action = .yes ∧ qualification check_40c423ded152_32 e = .yes :=
  review_iff check_40c423ded152_32 e
example : tests check_40c423ded152_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第三十七条（节选）　履带车或者超重、超高、超长车辆需要在城市道路上行驶的，应当经城市道路主管部门同意，采取保护措施，并按照公安交通管理部门指定的时间、路线行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40c423ded152_37 : Rule :=
  ⟨"履带车或者超重、超高、超长车辆需要在城市道路上行驶的，", "本分句依上下文确定的适用主体", "", "经城市道路主管部门同意，采取保护措施，并按照公安交通管理部门指定的时间、路线行驶", .duty⟩
theorem rule_40c423ded152_37 (e : Evidence) :
    review check_40c423ded152_37 e = outcome check_40c423ded152_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_40c423ded152_37.context = .yes ∧ e.party check_40c423ded152_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40c423ded152_37.action = .yes ∧ qualification check_40c423ded152_37 e = .yes :=
  review_iff check_40c423ded152_37 e
example : tests check_40c423ded152_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第四十二条（节选）　经检测评估为危险桥梁、隧道的，负责桥梁、隧道养护、维修的单位应当采取紧急措施，并向城市道路主管部门和公安交通管理部门报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40c423ded152_42 : Rule :=
  ⟨"经检测评估为危险桥梁、隧道的", "负责桥梁、隧道养护、维修的单位", "", "采取紧急措施，并向城市道路主管部门和公安交通管理部门报告", .duty⟩
theorem rule_40c423ded152_42 (e : Evidence) :
    review check_40c423ded152_42 e = outcome check_40c423ded152_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_40c423ded152_42.context = .yes ∧ e.party check_40c423ded152_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40c423ded152_42.action = .yes ∧ qualification check_40c423ded152_42 e = .yes :=
  review_iff check_40c423ded152_42 e
example : tests check_40c423ded152_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第十三条（节选）　对河道、湖泊应当加强防护，确保行洪畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0baf3510cd0c_13 : Rule :=
  ⟨"对河道、湖泊", "本分句依上下文确定的适用主体", "", "加强防护，确保行洪畅通", .duty⟩
theorem rule_0baf3510cd0c_13 (e : Evidence) :
    review check_0baf3510cd0c_13 e = outcome check_0baf3510cd0c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_13.context = .yes ∧ e.party check_0baf3510cd0c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_13.action = .yes ∧ qualification check_0baf3510cd0c_13 e = .yes :=
  review_iff check_0baf3510cd0c_13 e
example : tests check_0baf3510cd0c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第二十一条（节选）　其他小型水闸、泵站可以参照本条第一款、第二款的规定划定管理范围和保护范围。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0baf3510cd0c_21 : Rule :=
  ⟨"其他小型水闸、泵站", "本分句依上下文确定的适用主体", "", "参照本条第一款、第二款的规定划定管理范围和保护范围", .choice⟩
theorem rule_0baf3510cd0c_21 (e : Evidence) :
    review check_0baf3510cd0c_21 e = outcome check_0baf3510cd0c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_21.context = .yes ∧ e.party check_0baf3510cd0c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_21.action = .yes ∧ qualification check_0baf3510cd0c_21 e = .yes :=
  review_iff check_0baf3510cd0c_21 e
example : tests check_0baf3510cd0c_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第三十九条（节选）　城市水毁防洪工程设施的修复，应当优先列入有关部门的年度建设计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0baf3510cd0c_39 : Rule :=
  ⟨"城市水毁防洪工程设施的修复，", "本分句依上下文确定的适用主体", "优先", "列入有关部门的年度建设计划", .duty⟩
theorem rule_0baf3510cd0c_39 (e : Evidence) :
    review check_0baf3510cd0c_39 e = outcome check_0baf3510cd0c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_39.context = .yes ∧ e.party check_0baf3510cd0c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_39.action = .yes ∧ qualification check_0baf3510cd0c_39 e = .yes :=
  review_iff check_0baf3510cd0c_39 e
example : tests check_0baf3510cd0c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第四十四条（节选）　任何单位和个人都应当依照本条例第四十三条规定缴纳防洪费用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0baf3510cd0c_44 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "", "依照本条例第四十三条规定缴纳防洪费用", .duty⟩
theorem rule_0baf3510cd0c_44 (e : Evidence) :
    review check_0baf3510cd0c_44 e = outcome check_0baf3510cd0c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_0baf3510cd0c_44.context = .yes ∧ e.party check_0baf3510cd0c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0baf3510cd0c_44.action = .yes ∧ qualification check_0baf3510cd0c_44 e = .yes :=
  review_iff check_0baf3510cd0c_44 e
example : tests check_0baf3510cd0c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第十八条（节选）　娱乐场所从业人员和其他进入娱乐场所的人员，应当遵守法律、法规，协助公安机关维护娱乐场所治安秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a1376be7a81_18 : Rule :=
  ⟨"娱乐场所从业人员和其他进入娱乐场所的人员，", "本分句依上下文确定的适用主体", "", "遵守法律、法规，协助公安机关维护娱乐场所治安秩序", .duty⟩
theorem rule_5a1376be7a81_18 (e : Evidence) :
    review check_5a1376be7a81_18 e = outcome check_5a1376be7a81_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1376be7a81_18.context = .yes ∧ e.party check_5a1376be7a81_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1376be7a81_18.action = .yes ∧ qualification check_5a1376be7a81_18 e = .yes :=
  review_iff check_5a1376be7a81_18 e
example : tests check_5a1376be7a81_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第三条（节选）　安全生产管理应当以人为本，坚持安全第一、预防为主的方针，在政府统一领导下，实行生产经营单位全面负责、部门依法监管、群众参与监督、社会支持的安全生产管理体制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4731334622b0_3 : Rule :=
  ⟨"安全生产管理", "安全生产管理", "", "以人为本，坚持安全第一、预防为主的方针，在政府统一领导下，实行生产经营单位全面负责、部门依法监管、群众参与监督、社会支持的安全生产管理体制", .duty⟩
theorem rule_4731334622b0_3 (e : Evidence) :
    review check_4731334622b0_3 e = outcome check_4731334622b0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_3.context = .yes ∧ e.party check_4731334622b0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_3.action = .yes ∧ qualification check_4731334622b0_3 e = .yes :=
  review_iff check_4731334622b0_3 e
example : tests check_4731334622b0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第十六条（节选）　矿山、建筑施工单位和危险物品的生产、经营、储存单位，从业人员100人以上的，应当设置安全生产管理机构或者配备两名以上专职安全生产管理人员；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4731334622b0_16 : Rule :=
  ⟨"矿山、建筑施工单位和危险物品的生产、经营、储存单位，从业人员100人以上的，", "本分句依上下文确定的适用主体", "", "设置安全生产管理机构或者配备两名以上专职安全生产管理人员", .duty⟩
theorem rule_4731334622b0_16 (e : Evidence) :
    review check_4731334622b0_16 e = outcome check_4731334622b0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_16.context = .yes ∧ e.party check_4731334622b0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_16.action = .yes ∧ qualification check_4731334622b0_16 e = .yes :=
  review_iff check_4731334622b0_16 e
example : tests check_4731334622b0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十三条（节选）　登记建档应当包括危险源的名称、地点、性质、可能造成的危害和安全措施、应急措施等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4731334622b0_23 : Rule :=
  ⟨"登记建档", "本分句依上下文确定的适用主体", "", "包括危险源的名称、地点、性质、可能造成的危害和安全措施、应急措施等内容", .duty⟩
theorem rule_4731334622b0_23 (e : Evidence) :
    review check_4731334622b0_23 e = outcome check_4731334622b0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_23.context = .yes ∧ e.party check_4731334622b0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_23.action = .yes ∧ qualification check_4731334622b0_23 e = .yes :=
  review_iff check_4731334622b0_23 e
example : tests check_4731334622b0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十四条（节选）　专门人员应当在作业前向作业人员详细说明作业安全要求，并记录在案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4731334622b0_24 : Rule :=
  ⟨"专门人员", "专门人员", "", "在作业前向作业人员详细说明作业安全要求，并记录在案", .duty⟩
theorem rule_4731334622b0_24 (e : Evidence) :
    review check_4731334622b0_24 e = outcome check_4731334622b0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_24.context = .yes ∧ e.party check_4731334622b0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_24.action = .yes ∧ qualification check_4731334622b0_24 e = .yes :=
  review_iff check_4731334622b0_24 e
example : tests check_4731334622b0_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十六条（节选）　生产经营单位发生事故后，现场人员应当立即报告单位主要负责人或者有关主管人员；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4731334622b0_26 : Rule :=
  ⟨"生产经营单位发生事故后", "现场人员", "立即", "报告单位主要负责人或者有关主管人员", .duty⟩
theorem rule_4731334622b0_26 (e : Evidence) :
    review check_4731334622b0_26 e = outcome check_4731334622b0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_26.context = .yes ∧ e.party check_4731334622b0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_26.action = .yes ∧ qualification check_4731334622b0_26 e = .yes :=
  review_iff check_4731334622b0_26 e
example : tests check_4731334622b0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第三十二条（节选）　安全生产监督管理部门和其他负有安全生产监督管理职责的部门对检查中发现的和生产经营单位上报的生产安全事故隐患，应当按照职责分工及时登记建档，下发整改通知书，监督生产经营单位及时整改；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4731334622b0_32 : Rule :=
  ⟨"安全生产监督管理部门和其他负有安全生产监督管理职责的部门对检查中发现的和生产经营单位上报的生产安全事故隐患，", "本分句依上下文确定的适用主体", "", "按照职责分工及时登记建档，下发整改通知书，监督生产经营单位及时整改", .duty⟩
theorem rule_4731334622b0_32 (e : Evidence) :
    review check_4731334622b0_32 e = outcome check_4731334622b0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4731334622b0_32.context = .yes ∧ e.party check_4731334622b0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4731334622b0_32.action = .yes ∧ qualification check_4731334622b0_32 e = .yes :=
  review_iff check_4731334622b0_32 e
example : tests check_4731334622b0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第八条（节选）　工业园区应当大力发展循环经济，使用清洁能源，维护工业园区区域生物多样性，尽可能地保持原有的地形地貌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c695ef1562d_8 : Rule :=
  ⟨"工业园区", "本分句依上下文确定的适用主体", "", "大力发展循环经济，使用清洁能源，维护工业园区区域生物多样性，尽可能地保持原有的地形地貌", .duty⟩
theorem rule_6c695ef1562d_8 (e : Evidence) :
    review check_6c695ef1562d_8 e = outcome check_6c695ef1562d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c695ef1562d_8.context = .yes ∧ e.party check_6c695ef1562d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c695ef1562d_8.action = .yes ∧ qualification check_6c695ef1562d_8 e = .yes :=
  review_iff check_6c695ef1562d_8 e
example : tests check_6c695ef1562d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第十五条（节选）　工业园区企业产生的工业固体废物和生活垃圾应当组织进行集中处置，防止产生二次污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c695ef1562d_15 : Rule :=
  ⟨"工业园区企业产生的工业固体废物和生活垃圾", "本分句依上下文确定的适用主体", "", "组织进行集中处置，防止产生二次污染", .duty⟩
theorem rule_6c695ef1562d_15 (e : Evidence) :
    review check_6c695ef1562d_15 e = outcome check_6c695ef1562d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c695ef1562d_15.context = .yes ∧ e.party check_6c695ef1562d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c695ef1562d_15.action = .yes ∧ qualification check_6c695ef1562d_15 e = .yes :=
  review_iff check_6c695ef1562d_15 e
example : tests check_6c695ef1562d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十六条（节选）　城市供水、排水、供气、供电、通信、消防等依附于城市道路的各种管线、杆线等设施的建设，应当与城市道路建设相协调，坚持先地下后地上的施工原则，与城市道路同步建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_626236e74fa5_16 : Rule :=
  ⟨"城市供水、排水、供气、供电、通信、消防等依附于城市道路的各种管线、杆线等设施的建设，", "本分句依上下文确定的适用主体", "", "与城市道路建设相协调，坚持先地下后地上的施工原则，与城市道路同步建设", .duty⟩
theorem rule_626236e74fa5_16 (e : Evidence) :
    review check_626236e74fa5_16 e = outcome check_626236e74fa5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_626236e74fa5_16.context = .yes ∧ e.party check_626236e74fa5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626236e74fa5_16.action = .yes ∧ qualification check_626236e74fa5_16 e = .yes :=
  review_iff check_626236e74fa5_16 e
example : tests check_626236e74fa5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十三条（节选）　因管线发生突发性事故需要挖掘道路紧急抢修的，管线管理单位可以采取紧急措施先行挖掘，同时通知市政行政管理部门和公安交通管理部门，并在24小时内补办道路挖掘手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_626236e74fa5_23 : Rule :=
  ⟨"因管线发生突发性事故需要挖掘道路紧急抢修的", "管线管理单位", "", "采取紧急措施先行挖掘，同时通知市政行政管理部门和公安交通管理部门，并在24小时内补办道路挖掘手续", .choice⟩
theorem rule_626236e74fa5_23 (e : Evidence) :
    review check_626236e74fa5_23 e = outcome check_626236e74fa5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_626236e74fa5_23.context = .yes ∧ e.party check_626236e74fa5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626236e74fa5_23.action = .yes ∧ qualification check_626236e74fa5_23 e = .yes :=
  review_iff check_626236e74fa5_23 e
example : tests check_626236e74fa5_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第十一条（节选）　房屋转让或者出租、出借时，房屋所有权人应当将持有房屋期间知晓的房屋结构改造情况等基本事项，在房屋买卖合同、租赁合同中注明或者以其他方式书面告知受让人或者承租人、借用人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b95c3b1f5bf4_11 : Rule :=
  ⟨"房屋转让或者出租、出借时", "房屋所有权人", "", "将持有房屋期间知晓的房屋结构改造情况等基本事项，在房屋买卖合同、租赁合同中注明或者以其他方式书面告知受让人或者承租人、借用人", .duty⟩
theorem rule_b95c3b1f5bf4_11 (e : Evidence) :
    review check_b95c3b1f5bf4_11 e = outcome check_b95c3b1f5bf4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b95c3b1f5bf4_11.context = .yes ∧ e.party check_b95c3b1f5bf4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b95c3b1f5bf4_11.action = .yes ∧ qualification check_b95c3b1f5bf4_11 e = .yes :=
  review_iff check_b95c3b1f5bf4_11 e
example : tests check_b95c3b1f5bf4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第十九条（节选）　对经安全性检测存在安全隐患的建筑幕墙，房屋使用安全责任人应当及时设置明显的警示标志，按照检测处理意见立即采取安全处理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b95c3b1f5bf4_19 : Rule :=
  ⟨"对经安全性检测存在安全隐患的建筑幕墙", "房屋使用安全责任人", "及时", "设置明显的警示标志，按照检测处理意见立即采取安全处理措施", .duty⟩
theorem rule_b95c3b1f5bf4_19 (e : Evidence) :
    review check_b95c3b1f5bf4_19 e = outcome check_b95c3b1f5bf4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b95c3b1f5bf4_19.context = .yes ∧ e.party check_b95c3b1f5bf4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b95c3b1f5bf4_19.action = .yes ∧ qualification check_b95c3b1f5bf4_19 e = .yes :=
  review_iff check_b95c3b1f5bf4_19 e
example : tests check_b95c3b1f5bf4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第二十四条（节选）　因工程建设造成房屋损坏的，建设单位应当承担治理修复、赔偿等民事责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b95c3b1f5bf4_24 : Rule :=
  ⟨"因工程建设造成房屋损坏的", "建设单位", "", "承担治理修复、赔偿等民事责任", .duty⟩
theorem rule_b95c3b1f5bf4_24 (e : Evidence) :
    review check_b95c3b1f5bf4_24 e = outcome check_b95c3b1f5bf4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b95c3b1f5bf4_24.context = .yes ∧ e.party check_b95c3b1f5bf4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b95c3b1f5bf4_24.action = .yes ∧ qualification check_b95c3b1f5bf4_24 e = .yes :=
  review_iff check_b95c3b1f5bf4_24 e
example : tests check_b95c3b1f5bf4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十六条（节选）　市、区（县）人民政府房产主管部门应当会同建设、自然资源、城市管理、应急管理、公安等部门以及消防救援机构建立房屋安全联合执法机制，依法查处危害房屋安全的违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b95c3b1f5bf4_36 : Rule :=
  ⟨"市、区（县）人民政府房产主管部门", "市、区（县）人民政府房产主管部门", "", "会同建设、自然资源、城市管理、应急管理、公安等部门以及消防救援机构建立房屋安全联合执法机制，依法查处危害房屋安全的违法行为", .duty⟩
theorem rule_b95c3b1f5bf4_36 (e : Evidence) :
    review check_b95c3b1f5bf4_36 e = outcome check_b95c3b1f5bf4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b95c3b1f5bf4_36.context = .yes ∧ e.party check_b95c3b1f5bf4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b95c3b1f5bf4_36.action = .yes ∧ qualification check_b95c3b1f5bf4_36 e = .yes :=
  review_iff check_b95c3b1f5bf4_36 e
example : tests check_b95c3b1f5bf4_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第十七条（节选）　其他服务行业，应当提供优先、优质服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_608bec242744_17 : Rule :=
  ⟨"其他服务行业，", "本分句依上下文确定的适用主体", "", "提供优先、优质服务", .duty⟩
theorem rule_608bec242744_17 (e : Evidence) :
    review check_608bec242744_17 e = outcome check_608bec242744_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_608bec242744_17.context = .yes ∧ e.party check_608bec242744_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_608bec242744_17.action = .yes ∧ qualification check_608bec242744_17 e = .yes :=
  review_iff check_608bec242744_17 e
example : tests check_608bec242744_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二十九条（节选）　残疾军人报考本市录取权限范围内的中等学校时，经过统一考试，可以适当放宽录取条件。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_608bec242744_29 : Rule :=
  ⟨"残疾军人报考本市录取权限范围内的中等学校时，经过统一考试，", "本分句依上下文确定的适用主体", "", "适当放宽录取条件", .choice⟩
theorem rule_608bec242744_29 (e : Evidence) :
    review check_608bec242744_29 e = outcome check_608bec242744_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_608bec242744_29.context = .yes ∧ e.party check_608bec242744_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_608bec242744_29.action = .yes ∧ qualification check_608bec242744_29 e = .yes :=
  review_iff check_608bec242744_29 e
example : tests check_608bec242744_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第三十一条（节选）　一级至六级残疾军人以外的享受抚恤金或者定期定量补助、生活补助的优抚对象，在城镇就业的，参加城镇职工基本医疗保险，按照规定缴费，所在单位确有困难的，户籍所在地的县、区人民政府应当通过多种渠道筹资帮助其参加城镇职工基本医疗保险；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_608bec242744_31 : Rule :=
  ⟨"一级至六级残疾军人以外的享受抚恤金或者定期定量补助、生活补助的优抚对象，在城镇就业的，参加城镇职工基本医疗保险，按照规定缴费，所在单位确有困难的", "户籍所在地的县、区人民政府", "", "通过多种渠道筹资帮助其参加城镇职工基本医疗保险", .duty⟩
theorem rule_608bec242744_31 (e : Evidence) :
    review check_608bec242744_31 e = outcome check_608bec242744_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_608bec242744_31.context = .yes ∧ e.party check_608bec242744_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_608bec242744_31.action = .yes ∧ qualification check_608bec242744_31 e = .yes :=
  review_iff check_608bec242744_31 e
example : tests check_608bec242744_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十五条（节选）　城市管理、环境保护、市场和质量监督、民政、公安、文化、体育、旅游等部门,应当建立完善日常检查制度,及时发现、制止、查处相关领域的不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba6bf778f9ca_35 : Rule :=
  ⟨"城市管理、环境保护、市场和质量监督、民政、公安、文化、体育、旅游等部门,", "本分句依上下文确定的适用主体", "", "建立完善日常检查制度,及时发现、制止、查处相关领域的不文明行为", .duty⟩
theorem rule_ba6bf778f9ca_35 (e : Evidence) :
    review check_ba6bf778f9ca_35 e = outcome check_ba6bf778f9ca_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba6bf778f9ca_35.context = .yes ∧ e.party check_ba6bf778f9ca_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba6bf778f9ca_35.action = .yes ∧ qualification check_ba6bf778f9ca_35 e = .yes :=
  review_iff check_ba6bf778f9ca_35 e
example : tests check_ba6bf778f9ca_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第三条（节选）　在本市行政区域内从事森林公园规划、建设、管理和在森林公园内进行游览观光、科普教育和生产经营活动的单位和个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edc15a268f3c_3 : Rule :=
  ⟨"在本市行政区域内从事森林公园规划、建设、管理和在森林公园内进行游览观光、科普教育和生产经营活动的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_edc15a268f3c_3 (e : Evidence) :
    review check_edc15a268f3c_3 e = outcome check_edc15a268f3c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_edc15a268f3c_3.context = .yes ∧ e.party check_edc15a268f3c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edc15a268f3c_3.action = .yes ∧ qualification check_edc15a268f3c_3 e = .yes :=
  review_iff check_edc15a268f3c_3 e
example : tests check_edc15a268f3c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十条（节选）　遗体防腐、整容、更衣等业务和接运、火化遗体，由殡葬服务单位承办，其他非殡葬单位不得经营。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0929beb286f5_10 : Rule :=
  ⟨"遗体防腐、整容、更衣等业务和接运、火化遗体，由殡葬服务单位承办", "其他非殡葬单位", "", "经营", .ban⟩
theorem rule_0929beb286f5_10 (e : Evidence) :
    review check_0929beb286f5_10 e = outcome check_0929beb286f5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_10.context = .yes ∧ e.party check_0929beb286f5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_10.action = .yes ∧ qualification check_0929beb286f5_10 e = .yes :=
  review_iff check_0929beb286f5_10 e
example : tests check_0929beb286f5_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十二条（节选）　无名尸体由当地公安机关出具证明并派人到当地殡葬服务单位办理手续，殡葬服务单位应当立即派车会同公安人员前往现场接运尸体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0929beb286f5_12 : Rule :=
  ⟨"无名尸体由当地公安机关出具证明并派人到当地殡葬服务单位办理手续", "殡葬服务单位", "立即", "派车会同公安人员前往现场接运尸体", .duty⟩
theorem rule_0929beb286f5_12 (e : Evidence) :
    review check_0929beb286f5_12 e = outcome check_0929beb286f5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_12.context = .yes ∧ e.party check_0929beb286f5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_12.action = .yes ∧ qualification check_0929beb286f5_12 e = .yes :=
  review_iff check_0929beb286f5_12 e
example : tests check_0929beb286f5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十三条（节选）　非正常死亡的，丧主或者有关单位应当凭公安机关出具的死亡证明到当地殡葬服务单位办理接运遗体手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0929beb286f5_13 : Rule :=
  ⟨"非正常死亡的", "丧主或者有关单位", "", "凭公安机关出具的死亡证明到当地殡葬服务单位办理接运遗体手续", .duty⟩
theorem rule_0929beb286f5_13 (e : Evidence) :
    review check_0929beb286f5_13 e = outcome check_0929beb286f5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_13.context = .yes ∧ e.party check_0929beb286f5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_13.action = .yes ∧ qualification check_0929beb286f5_13 e = .yes :=
  review_iff check_0929beb286f5_13 e
example : tests check_0929beb286f5_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十六条（节选）　享受国家定期抚恤的烈属和革命伤残军人、老复员军人以及分散供养的长期救济对象、孤老、五保户死亡后，殡葬服务单位应当凭相关证件或者县（区）民政主管部门出具的生活困难证明，减免遗体接运费、火化费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0929beb286f5_16 : Rule :=
  ⟨"享受国家定期抚恤的烈属和革命伤残军人、老复员军人以及分散供养的长期救济对象、孤老、五保户死亡后", "殡葬服务单位", "", "凭相关证件或者县（区）民政主管部门出具的生活困难证明，减免遗体接运费、火化费", .duty⟩
theorem rule_0929beb286f5_16 (e : Evidence) :
    review check_0929beb286f5_16 e = outcome check_0929beb286f5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0929beb286f5_16.context = .yes ∧ e.party check_0929beb286f5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0929beb286f5_16.action = .yes ∧ qualification check_0929beb286f5_16 e = .yes :=
  review_iff check_0929beb286f5_16 e
example : tests check_0929beb286f5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第二十八条（节选）　市、县（区）农业主管部门和其他有关部门，应当采取措施，指导农业生产者科学、合理地施用化肥和农药，控制化肥和农药的过量使用，科学确定畜禽、水产养殖品种、密度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05eb593f5e0d_28 : Rule :=
  ⟨"市、县（区）农业主管部门和其他有关部门，", "本分句依上下文确定的适用主体", "", "采取措施，指导农业生产者科学、合理地施用化肥和农药，控制化肥和农药的过量使用，科学确定畜禽、水产养殖品种、密度", .duty⟩
theorem rule_05eb593f5e0d_28 (e : Evidence) :
    review check_05eb593f5e0d_28 e = outcome check_05eb593f5e0d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_05eb593f5e0d_28.context = .yes ∧ e.party check_05eb593f5e0d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05eb593f5e0d_28.action = .yes ∧ qualification check_05eb593f5e0d_28 e = .yes :=
  review_iff check_05eb593f5e0d_28 e
example : tests check_05eb593f5e0d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第九条（节选）　公安机关消防机构应当公布举报、投诉电话和电子邮箱，受理对消防违法行为和火灾隐患的举报、投诉，及时调查核实，反馈查处结果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41fd782ea5b0_9 : Rule :=
  ⟨"公安机关消防机构", "公安机关消防机构", "", "公布举报、投诉电话和电子邮箱，受理对消防违法行为和火灾隐患的举报、投诉，及时调查核实，反馈查处结果", .duty⟩
theorem rule_41fd782ea5b0_9 (e : Evidence) :
    review check_41fd782ea5b0_9 e = outcome check_41fd782ea5b0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_41fd782ea5b0_9.context = .yes ∧ e.party check_41fd782ea5b0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41fd782ea5b0_9.action = .yes ∧ qualification check_41fd782ea5b0_9 e = .yes :=
  review_iff check_41fd782ea5b0_9 e
example : tests check_41fd782ea5b0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第二十一条（节选）　设有消防控制室的单位，应当二十四小时安排人员值班；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41fd782ea5b0_21 : Rule :=
  ⟨"设有消防控制室的单位，", "本分句依上下文确定的适用主体", "", "二十四小时安排人员值班", .duty⟩
theorem rule_41fd782ea5b0_21 (e : Evidence) :
    review check_41fd782ea5b0_21 e = outcome check_41fd782ea5b0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_41fd782ea5b0_21.context = .yes ∧ e.party check_41fd782ea5b0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41fd782ea5b0_21.action = .yes ∧ qualification check_41fd782ea5b0_21 e = .yes :=
  review_iff check_41fd782ea5b0_21 e
example : tests check_41fd782ea5b0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第二十二条（节选）　城市轨道交通工程应当同时设计、建设消防站。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41fd782ea5b0_22 : Rule :=
  ⟨"城市轨道交通工程", "本分句依上下文确定的适用主体", "", "同时设计、建设消防站", .duty⟩
theorem rule_41fd782ea5b0_22 (e : Evidence) :
    review check_41fd782ea5b0_22 e = outcome check_41fd782ea5b0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_41fd782ea5b0_22.context = .yes ∧ e.party check_41fd782ea5b0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41fd782ea5b0_22.action = .yes ∧ qualification check_41fd782ea5b0_22 e = .yes :=
  review_iff check_41fd782ea5b0_22 e
example : tests check_41fd782ea5b0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第二十二条（节选）　燃气运输应当遵守国家有关危险货物运输安全的规定，使用符合国家规定的专用车辆船舶，聘用具有从业资格证的驾驶人员、装卸管理人员和押运人员，并取得危险物品运输许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dfc427545f59_22 : Rule :=
  ⟨"燃气运输", "本分句依上下文确定的适用主体", "", "遵守国家有关危险货物运输安全的规定，使用符合国家规定的专用车辆船舶，聘用具有从业资格证的驾驶人员、装卸管理人员和押运人员，并取得危险物品运输许可", .duty⟩
theorem rule_dfc427545f59_22 (e : Evidence) :
    review check_dfc427545f59_22 e = outcome check_dfc427545f59_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfc427545f59_22.context = .yes ∧ e.party check_dfc427545f59_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfc427545f59_22.action = .yes ∧ qualification check_dfc427545f59_22 e = .yes :=
  review_iff check_dfc427545f59_22 e
example : tests check_dfc427545f59_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第九条（节选）　市、县（区）人民政府卫生健康、发展改革、住房和城乡建设、生态环境、市场监督管理、城市管理和综合执法、农业农村、教育、体育、财政、文广新旅、交通运输、人力资源和社会保障、自然资源、应急管理等部门以及其他成员单位，应当根据法律、法规的规定，按照各自职责分工做好爱国卫生工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_467c592e8ec3_9 : Rule :=
  ⟨"市、县（区）人民政府卫生健康、发展改革、住房和城乡建设、生态环境、市场监督管理、城市管理和综合执法、农业农村、教育、体育、财政、文广新旅、交通运输、人力资源和社会保障、自然资源、应急管理等部门以及其他成员单位，", "本分句依上下文确定的适用主体", "", "根据法律、法规的规定，按照各自职责分工做好爱国卫生工作", .duty⟩
theorem rule_467c592e8ec3_9 (e : Evidence) :
    review check_467c592e8ec3_9 e = outcome check_467c592e8ec3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_467c592e8ec3_9.context = .yes ∧ e.party check_467c592e8ec3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467c592e8ec3_9.action = .yes ∧ qualification check_467c592e8ec3_9 e = .yes :=
  review_iff check_467c592e8ec3_9 e
example : tests check_467c592e8ec3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第十五条（节选）　个人应当做好住宅内的病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_467c592e8ec3_15 : Rule :=
  ⟨"个人", "个人", "", "做好住宅内的病媒生物预防控制工作", .duty⟩
theorem rule_467c592e8ec3_15 (e : Evidence) :
    review check_467c592e8ec3_15 e = outcome check_467c592e8ec3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_467c592e8ec3_15.context = .yes ∧ e.party check_467c592e8ec3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467c592e8ec3_15.action = .yes ∧ qualification check_467c592e8ec3_15 e = .yes :=
  review_iff check_467c592e8ec3_15 e
example : tests check_467c592e8ec3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第十六条（节选）　市、县（区）疾病预防控制机构应当提供病媒生物预防控制技术指导和专业培训，建立病媒生物监测网络，定期将监测结果报告本级人民政府卫生健康主管部门和上级疾病预防控制机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_467c592e8ec3_16 : Rule :=
  ⟨"市、县（区）疾病预防控制机构", "市、县（区）疾病预防控制机构", "", "提供病媒生物预防控制技术指导和专业培训，建立病媒生物监测网络，定期将监测结果报告本级人民政府卫生健康主管部门和上级疾病预防控制机构", .duty⟩
theorem rule_467c592e8ec3_16 (e : Evidence) :
    review check_467c592e8ec3_16 e = outcome check_467c592e8ec3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_467c592e8ec3_16.context = .yes ∧ e.party check_467c592e8ec3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467c592e8ec3_16.action = .yes ∧ qualification check_467c592e8ec3_16 e = .yes :=
  review_iff check_467c592e8ec3_16 e
example : tests check_467c592e8ec3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十条（节选）　市、县（区）人民政府卫生健康主管部门应当加强健康教育和健康促进相关知识的宣传，加强对公众健康素养的监测评价，及时向社会发布疾病相关防治信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_467c592e8ec3_20 : Rule :=
  ⟨"市、县（区）人民政府卫生健康主管部门", "市、县（区）人民政府卫生健康主管部门", "", "加强健康教育和健康促进相关知识的宣传，加强对公众健康素养的监测评价，及时向社会发布疾病相关防治信息", .duty⟩
theorem rule_467c592e8ec3_20 (e : Evidence) :
    review check_467c592e8ec3_20 e = outcome check_467c592e8ec3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_467c592e8ec3_20.context = .yes ∧ e.party check_467c592e8ec3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467c592e8ec3_20.action = .yes ∧ qualification check_467c592e8ec3_20 e = .yes :=
  review_iff check_467c592e8ec3_20 e
example : tests check_467c592e8ec3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十三条（节选）　车站、机场、港口、广场和公园等公共场所设立的电子屏幕或者公益广告等应当包含健康教育和健康促进的内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_467c592e8ec3_23 : Rule :=
  ⟨"车站、机场、港口、广场和公园等公共场所设立的电子屏幕或者公益广告等", "本分句依上下文确定的适用主体", "", "包含健康教育和健康促进的内容", .duty⟩
theorem rule_467c592e8ec3_23 (e : Evidence) :
    review check_467c592e8ec3_23 e = outcome check_467c592e8ec3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_467c592e8ec3_23.context = .yes ∧ e.party check_467c592e8ec3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467c592e8ec3_23.action = .yes ∧ qualification check_467c592e8ec3_23 e = .yes :=
  review_iff check_467c592e8ec3_23 e
example : tests check_467c592e8ec3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第二十四条（节选）　机关、团体、企业事业单位和其他组织应当对本单位工作人员进行健康教育，预防控制职业伤害、职业病以及其他相关疾病发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_467c592e8ec3_24 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "对本单位工作人员进行健康教育，预防控制职业伤害、职业病以及其他相关疾病发生", .duty⟩
theorem rule_467c592e8ec3_24 (e : Evidence) :
    review check_467c592e8ec3_24 e = outcome check_467c592e8ec3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_467c592e8ec3_24.context = .yes ∧ e.party check_467c592e8ec3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467c592e8ec3_24.action = .yes ∧ qualification check_467c592e8ec3_24 e = .yes :=
  review_iff check_467c592e8ec3_24 e
example : tests check_467c592e8ec3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第十二条（节选）　电梯制造单位应当为新安装的载人电梯配备具有运行参数采集、网络远程传输等功能的电梯运行监测装置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b990ed5de5e_12 : Rule :=
  ⟨"电梯制造单位", "电梯制造单位", "", "为新安装的载人电梯配备具有运行参数采集、网络远程传输等功能的电梯运行监测装置", .duty⟩
theorem rule_0b990ed5de5e_12 (e : Evidence) :
    review check_0b990ed5de5e_12 e = outcome check_0b990ed5de5e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b990ed5de5e_12.context = .yes ∧ e.party check_0b990ed5de5e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b990ed5de5e_12.action = .yes ∧ qualification check_0b990ed5de5e_12 e = .yes :=
  review_iff check_0b990ed5de5e_12 e
example : tests check_0b990ed5de5e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第二十九条（节选）　电梯应当经由依法取得相应许可的检验机构开展监督检验和定期检验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b990ed5de5e_29 : Rule :=
  ⟨"电梯", "本分句依上下文确定的适用主体", "", "经由依法取得相应许可的检验机构开展监督检验和定期检验", .duty⟩
theorem rule_0b990ed5de5e_29 (e : Evidence) :
    review check_0b990ed5de5e_29 e = outcome check_0b990ed5de5e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b990ed5de5e_29.context = .yes ∧ e.party check_0b990ed5de5e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b990ed5de5e_29.action = .yes ∧ qualification check_0b990ed5de5e_29 e = .yes :=
  review_iff check_0b990ed5de5e_29 e
example : tests check_0b990ed5de5e_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第十三条（节选）　企事业单位从事技术转让、技术开发、技术咨询、技术服务、新产品开发及高新技术进出口业务等，按照国家有关规定减免或者返还的税金，除按照法律、法规以及政策规定分配给个人的之外，应当用于科学技术投入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6314b74d9d4b_13 : Rule :=
  ⟨"企事业单位从事技术转让、技术开发、技术咨询、技术服务、新产品开发及高新技术进出口业务等，按照国家有关规定减免或者返还的税金，除按照法律、法规以及政策规定分配给个人的之外，", "本分句依上下文确定的适用主体", "", "用于科学技术投入", .duty⟩
theorem rule_6314b74d9d4b_13 (e : Evidence) :
    review check_6314b74d9d4b_13 e = outcome check_6314b74d9d4b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6314b74d9d4b_13.context = .yes ∧ e.party check_6314b74d9d4b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6314b74d9d4b_13.action = .yes ∧ qualification check_6314b74d9d4b_13 e = .yes :=
  review_iff check_6314b74d9d4b_13 e
example : tests check_6314b74d9d4b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十三条（节选）　见义勇为负伤人员住院治疗期间，所在单位不得扣减其工资、奖金和降低其福利待遇；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d688e19a9fb_23 : Rule :=
  ⟨"见义勇为负伤人员住院治疗期间", "所在单位", "", "扣减其工资、奖金和降低其福利待遇", .ban⟩
theorem rule_9d688e19a9fb_23 (e : Evidence) :
    review check_9d688e19a9fb_23 e = outcome check_9d688e19a9fb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d688e19a9fb_23.context = .yes ∧ e.party check_9d688e19a9fb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d688e19a9fb_23.action = .yes ∧ qualification check_9d688e19a9fb_23 e = .yes :=
  review_iff check_9d688e19a9fb_23 e
example : tests check_9d688e19a9fb_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第十九条（节选）　轨道交通建设期间，公安交通管理部门应当会同建设、城市管理、交通运输等部门和轨道交通经营单位制定交通疏导方案，避免或者减少轨道交通工程施工对城市交通造成的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28c96519ed73_19 : Rule :=
  ⟨"轨道交通建设期间", "公安交通管理部门", "", "会同建设、城市管理、交通运输等部门和轨道交通经营单位制定交通疏导方案，避免或者减少轨道交通工程施工对城市交通造成的影响", .duty⟩
theorem rule_28c96519ed73_19 (e : Evidence) :
    review check_28c96519ed73_19 e = outcome check_28c96519ed73_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c96519ed73_19.context = .yes ∧ e.party check_28c96519ed73_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c96519ed73_19.action = .yes ∧ qualification check_28c96519ed73_19 e = .yes :=
  review_iff check_28c96519ed73_19 e
example : tests check_28c96519ed73_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第五十条（节选）　因自然灾害、恶劣气象条件或者重大安全事故以及其他突发事件，严重影响轨道交通安全的，轨道交通经营单位应当停止线路运营或者部分路段运营，及时疏散乘客，向社会公告，并向市人民政府和有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28c96519ed73_50 : Rule :=
  ⟨"因自然灾害、恶劣气象条件或者重大安全事故以及其他突发事件，严重影响轨道交通安全的", "轨道交通经营单位", "", "停止线路运营或者部分路段运营，及时疏散乘客，向社会公告，并向市人民政府和有关部门报告", .duty⟩
theorem rule_28c96519ed73_50 (e : Evidence) :
    review check_28c96519ed73_50 e = outcome check_28c96519ed73_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c96519ed73_50.context = .yes ∧ e.party check_28c96519ed73_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c96519ed73_50.action = .yes ∧ qualification check_28c96519ed73_50 e = .yes :=
  review_iff check_28c96519ed73_50 e
example : tests check_28c96519ed73_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第四条（节选）　东湖区、青山湖区人民政府和市城乡规划、国土资源、水务、环境保护、卫生、园林绿化、公安、民政、工商等行政管理部门，应当按照各自职责，做好青山湖保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69694ad9599f_4 : Rule :=
  ⟨"东湖区、青山湖区人民政府和市城乡规划、国土资源、水务、环境保护、卫生、园林绿化、公安、民政、工商等行政管理部门，", "本分句依上下文确定的适用主体", "", "按照各自职责，做好青山湖保护工作", .duty⟩
theorem rule_69694ad9599f_4 (e : Evidence) :
    review check_69694ad9599f_4 e = outcome check_69694ad9599f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_69694ad9599f_4.context = .yes ∧ e.party check_69694ad9599f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69694ad9599f_4.action = .yes ∧ qualification check_69694ad9599f_4 e = .yes :=
  review_iff check_69694ad9599f_4 e
example : tests check_69694ad9599f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第九条（节选）　市城市管理主管部门或者其他有关行政管理部门对青山湖保护范围内的污染环境、破坏景观、影响调蓄、妨碍排水以及不符合详细规划的建筑物、构筑物，应当责令限期拆除或者治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69694ad9599f_9 : Rule :=
  ⟨"市城市管理主管部门或者其他有关行政管理部门对青山湖保护范围内的污染环境、破坏景观、影响调蓄、妨碍排水以及不符合详细规划的建筑物、构筑物，", "本分句依上下文确定的适用主体", "", "责令限期拆除或者治理", .duty⟩
theorem rule_69694ad9599f_9 (e : Evidence) :
    review check_69694ad9599f_9 e = outcome check_69694ad9599f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_69694ad9599f_9.context = .yes ∧ e.party check_69694ad9599f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69694ad9599f_9.action = .yes ∧ qualification check_69694ad9599f_9 e = .yes :=
  review_iff check_69694ad9599f_9 e
example : tests check_69694ad9599f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十一条（节选）　组织和个人可以依法在高新区投资，兴办企业。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_047e107cf487_11 : Rule :=
  ⟨"组织和个人", "组织和个人", "依法", "在高新区投资，兴办企业", .choice⟩
theorem rule_047e107cf487_11 (e : Evidence) :
    review check_047e107cf487_11 e = outcome check_047e107cf487_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_11.context = .yes ∧ e.party check_047e107cf487_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_11.action = .yes ∧ qualification check_047e107cf487_11 e = .yes :=
  review_iff check_047e107cf487_11 e
example : tests check_047e107cf487_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十五条（节选）　网络信息经营者对网络信息的知识产权应当采取保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_047e107cf487_35 : Rule :=
  ⟨"网络信息经营者对网络信息的知识产权", "本分句依上下文确定的适用主体", "", "采取保护措施", .duty⟩
theorem rule_047e107cf487_35 (e : Evidence) :
    review check_047e107cf487_35 e = outcome check_047e107cf487_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_35.context = .yes ∧ e.party check_047e107cf487_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_35.action = .yes ∧ qualification check_047e107cf487_35 e = .yes :=
  review_iff check_047e107cf487_35 e
example : tests check_047e107cf487_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十七条（节选）　企业和其他市场主体的商业秘密受法律保护，任何组织和个人不得以任何方式侵犯他人的商业秘密。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_047e107cf487_37 : Rule :=
  ⟨"企业和其他市场主体的商业秘密受法律保护", "任何组织和个人", "", "以任何方式侵犯他人的商业秘密", .ban⟩
theorem rule_047e107cf487_37 (e : Evidence) :
    review check_047e107cf487_37 e = outcome check_047e107cf487_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_37.context = .yes ∧ e.party check_047e107cf487_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_37.action = .yes ∧ qualification check_047e107cf487_37 e = .yes :=
  review_iff check_047e107cf487_37 e
example : tests check_047e107cf487_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十八条（节选）　竞业限制条款或者竞业限制合同应当明确竞业限制的范围和期限。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_047e107cf487_38 : Rule :=
  ⟨"竞业限制条款或者竞业限制合同", "竞业限制条款或者竞业限制合同", "", "明确竞业限制的范围和期限", .duty⟩
theorem rule_047e107cf487_38 (e : Evidence) :
    review check_047e107cf487_38 e = outcome check_047e107cf487_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_047e107cf487_38.context = .yes ∧ e.party check_047e107cf487_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047e107cf487_38.action = .yes ∧ qualification check_047e107cf487_38 e = .yes :=
  review_iff check_047e107cf487_38 e
example : tests check_047e107cf487_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
