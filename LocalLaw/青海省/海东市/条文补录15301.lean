import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十四条（节选）　市、县（区）人民政府及其相关部门应当根据地方特色美化绿化景区景点以及村庄庭院，按照国家标准建设和配备旅游公厕，定期组织垃圾清理，防止孳生病媒生物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63da0db82e1a_14 : Rule :=
  ⟨"市、县（区）人民政府及其相关部门", "市、县（区）人民政府及其相关部门", "", "根据地方特色美化绿化景区景点以及村庄庭院，按照国家标准建设和配备旅游公厕，定期组织垃圾清理，防止孳生病媒生物", .duty⟩
theorem rule_63da0db82e1a_14 (e : Evidence) :
    review check_63da0db82e1a_14 e = outcome check_63da0db82e1a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_63da0db82e1a_14.context = .yes ∧ e.party check_63da0db82e1a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63da0db82e1a_14.action = .yes ∧ qualification check_63da0db82e1a_14 e = .yes :=
  review_iff check_63da0db82e1a_14 e
example : tests check_63da0db82e1a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十八条（节选）　乡村旅游景点、民宿、乡村酒店等区域发生地质灾害、森林草原火灾以及其他影响旅游安全灾害的，应当在完成灾害治理、消除风险隐患，符合安全条件后恢复开放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63da0db82e1a_28 : Rule :=
  ⟨"乡村旅游景点、民宿、乡村酒店等区域发生地质灾害、森林草原火灾以及其他影响旅游安全灾害的，", "本分句依上下文确定的适用主体", "", "在完成灾害治理、消除风险隐患，符合安全条件后恢复开放", .duty⟩
theorem rule_63da0db82e1a_28 (e : Evidence) :
    review check_63da0db82e1a_28 e = outcome check_63da0db82e1a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_63da0db82e1a_28.context = .yes ∧ e.party check_63da0db82e1a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63da0db82e1a_28.action = .yes ∧ qualification check_63da0db82e1a_28 e = .yes :=
  review_iff check_63da0db82e1a_28 e
example : tests check_63da0db82e1a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十一条（节选）　市、县（区）人民政府以及有关部门、乡镇人民政府（街道办事处）应当重点做好城镇、学校、医院、养老院、旅游景区、餐饮娱乐经营场所等人口密集区和文物保护单位、交通干线、工矿企业、大中型工程建设等的地质灾害预防工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_90613f378254_11 : Rule :=
  ⟨"市、县（区）人民政府以及有关部门、乡镇人民政府（街道办事处）", "本分句依上下文确定的适用主体", "", "重点做好城镇、学校、医院、养老院、旅游景区、餐饮娱乐经营场所等人口密集区和文物保护单位、交通干线、工矿企业、大中型工程建设等的地质灾害预防工作", .duty⟩
theorem rule_90613f378254_11 (e : Evidence) :
    review check_90613f378254_11 e = outcome check_90613f378254_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_90613f378254_11.context = .yes ∧ e.party check_90613f378254_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90613f378254_11.action = .yes ∧ qualification check_90613f378254_11 e = .yes :=
  review_iff check_90613f378254_11 e
example : tests check_90613f378254_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十二条（节选）　在地质灾害易发区域实施控制或者减轻山体崩塌、滑坡、泥石流、地面沉降塌陷等地质灾害或者地质灾害隐患的治理工程，应当在可行性研究阶段进行地质灾害危险性评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_90613f378254_12 : Rule :=
  ⟨"在地质灾害易发区域实施控制或者减轻山体崩塌、滑坡、泥石流、地面沉降塌陷等地质灾害或者地质灾害隐患的治理工程，", "本分句依上下文确定的适用主体", "", "在可行性研究阶段进行地质灾害危险性评估", .duty⟩
theorem rule_90613f378254_12 (e : Evidence) :
    review check_90613f378254_12 e = outcome check_90613f378254_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_90613f378254_12.context = .yes ∧ e.party check_90613f378254_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90613f378254_12.action = .yes ∧ qualification check_90613f378254_12 e = .yes :=
  review_iff check_90613f378254_12 e
example : tests check_90613f378254_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第三十四条（节选）　携犬类宠物外出须用束犬链牵领，携大型犬外出应当由成年人牵领并加戴嘴套，主动、自觉避让行人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acc75c4018f7_34 : Rule :=
  ⟨"携犬类宠物外出须用束犬链牵领，携大型犬外出", "本分句依上下文确定的适用主体", "", "由成年人牵领并加戴嘴套，主动、自觉避让行人", .duty⟩
theorem rule_acc75c4018f7_34 (e : Evidence) :
    review check_acc75c4018f7_34 e = outcome check_acc75c4018f7_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc75c4018f7_34.context = .yes ∧ e.party check_acc75c4018f7_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc75c4018f7_34.action = .yes ∧ qualification check_acc75c4018f7_34 e = .yes :=
  review_iff check_acc75c4018f7_34 e
example : tests check_acc75c4018f7_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第三十五条（节选）　单位举办焰火晚会或者其他大型烟花燃放活动应当经公安机关批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acc75c4018f7_35 : Rule :=
  ⟨"单位举办焰火晚会或者其他大型烟花燃放活动", "单位举办焰火晚会或者其他大型烟花燃放活动", "", "经公安机关批准", .duty⟩
theorem rule_acc75c4018f7_35 (e : Evidence) :
    review check_acc75c4018f7_35 e = outcome check_acc75c4018f7_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc75c4018f7_35.context = .yes ∧ e.party check_acc75c4018f7_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc75c4018f7_35.action = .yes ∧ qualification check_acc75c4018f7_35 e = .yes :=
  review_iff check_acc75c4018f7_35 e
example : tests check_acc75c4018f7_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第十八条（节选）　给排水、供电、供气、供热、供油等单位，应当履行安全生产主体责任，加强管理区域内管线和设施设备的安全隐患排查和整治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f044ec505346_18 : Rule :=
  ⟨"给排水、供电、供气、供热、供油等单位，", "本分句依上下文确定的适用主体", "", "履行安全生产主体责任，加强管理区域内管线和设施设备的安全隐患排查和整治", .duty⟩
theorem rule_f044ec505346_18 (e : Evidence) :
    review check_f044ec505346_18 e = outcome check_f044ec505346_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f044ec505346_18.context = .yes ∧ e.party check_f044ec505346_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f044ec505346_18.action = .yes ∧ qualification check_f044ec505346_18 e = .yes :=
  review_iff check_f044ec505346_18 e
example : tests check_f044ec505346_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第十九条（节选）　精神卫生专业机构应当加强心理健康科普宣传，规范开展心理辅导活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_872408d1a3ee_19 : Rule :=
  ⟨"精神卫生专业机构", "精神卫生专业机构", "", "加强心理健康科普宣传，规范开展心理辅导活动", .duty⟩
theorem rule_872408d1a3ee_19 (e : Evidence) :
    review check_872408d1a3ee_19 e = outcome check_872408d1a3ee_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_872408d1a3ee_19.context = .yes ∧ e.party check_872408d1a3ee_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872408d1a3ee_19.action = .yes ∧ qualification check_872408d1a3ee_19 e = .yes :=
  review_iff check_872408d1a3ee_19 e
example : tests check_872408d1a3ee_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第二十一条（节选）　新闻媒体应当开设卫生健康教育栏目，开展健康知识的公益宣传，引导全社会养成文明健康绿色环保的生活方式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_872408d1a3ee_21 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "开设卫生健康教育栏目，开展健康知识的公益宣传，引导全社会养成文明健康绿色环保的生活方式", .duty⟩
theorem rule_872408d1a3ee_21 (e : Evidence) :
    review check_872408d1a3ee_21 e = outcome check_872408d1a3ee_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_872408d1a3ee_21.context = .yes ∧ e.party check_872408d1a3ee_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872408d1a3ee_21.action = .yes ∧ qualification check_872408d1a3ee_21 e = .yes :=
  review_iff check_872408d1a3ee_21 e
example : tests check_872408d1a3ee_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第二十八条（节选）　市、县（区）人民政府卫生健康主管部门应当建立和完善病媒生物监测网络，组织疾病预防控制机构定期开展病媒生物密度监测，并向同级爱卫会报送监测结果和评估报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_872408d1a3ee_28 : Rule :=
  ⟨"市、县（区）人民政府卫生健康主管部门", "市、县（区）人民政府卫生健康主管部门", "", "建立和完善病媒生物监测网络，组织疾病预防控制机构定期开展病媒生物密度监测，并向同级爱卫会报送监测结果和评估报告", .duty⟩
theorem rule_872408d1a3ee_28 (e : Evidence) :
    review check_872408d1a3ee_28 e = outcome check_872408d1a3ee_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_872408d1a3ee_28.context = .yes ∧ e.party check_872408d1a3ee_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872408d1a3ee_28.action = .yes ∧ qualification check_872408d1a3ee_28 e = .yes :=
  review_iff check_872408d1a3ee_28 e
example : tests check_872408d1a3ee_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第二十九条（节选）　责任单位应当落实病媒生物预防控制措施，清理病媒生物孳生地，控制病媒生物密度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_872408d1a3ee_29 : Rule :=
  ⟨"责任单位", "责任单位", "", "落实病媒生物预防控制措施，清理病媒生物孳生地，控制病媒生物密度", .duty⟩
theorem rule_872408d1a3ee_29 (e : Evidence) :
    review check_872408d1a3ee_29 e = outcome check_872408d1a3ee_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_872408d1a3ee_29.context = .yes ∧ e.party check_872408d1a3ee_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872408d1a3ee_29.action = .yes ∧ qualification check_872408d1a3ee_29 e = .yes :=
  review_iff check_872408d1a3ee_29 e
example : tests check_872408d1a3ee_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十一条（节选）　市、区人民政府应当强化食品药品安全监督管理工作，统一领导、组织、协调本行政区域的食品药品安全突发事件应对工作，建立健全食品药品安全全程监督管理工作机制和信息共享机制，充分发挥互联网+智慧监管的作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb8826a2bb84_21 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "强化食品药品安全监督管理工作，统一领导、组织、协调本行政区域的食品药品安全突发事件应对工作，建立健全食品药品安全全程监督管理工作机制和信息共享机制，充分发挥互联网+智慧监管的作用", .duty⟩
theorem rule_bb8826a2bb84_21 (e : Evidence) :
    review check_bb8826a2bb84_21 e = outcome check_bb8826a2bb84_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb8826a2bb84_21.context = .yes ∧ e.party check_bb8826a2bb84_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb8826a2bb84_21.action = .yes ∧ qualification check_bb8826a2bb84_21 e = .yes :=
  review_iff check_bb8826a2bb84_21 e
example : tests check_bb8826a2bb84_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十九条（节选）　单位举办焰火晚会或者其他大型烟花燃放活动应当经公安部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb8826a2bb84_29 : Rule :=
  ⟨"单位举办焰火晚会或者其他大型烟花燃放活动", "单位举办焰火晚会或者其他大型烟花燃放活动", "", "经公安部门批准", .duty⟩
theorem rule_bb8826a2bb84_29 (e : Evidence) :
    review check_bb8826a2bb84_29 e = outcome check_bb8826a2bb84_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb8826a2bb84_29.context = .yes ∧ e.party check_bb8826a2bb84_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb8826a2bb84_29.action = .yes ∧ qualification check_bb8826a2bb84_29 e = .yes :=
  review_iff check_bb8826a2bb84_29 e
example : tests check_bb8826a2bb84_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
