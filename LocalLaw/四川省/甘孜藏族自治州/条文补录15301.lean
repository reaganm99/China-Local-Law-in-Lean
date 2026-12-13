import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第六条（节选）　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a74a7de74706_6 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_a74a7de74706_6 (e : Evidence) :
    review check_a74a7de74706_6 e = outcome check_a74a7de74706_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a74a7de74706_6.context = .yes ∧ e.party check_a74a7de74706_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a74a7de74706_6.action = .yes ∧ qualification check_a74a7de74706_6 e = .yes :=
  review_iff check_a74a7de74706_6 e
example : tests check_a74a7de74706_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十五条（节选）　自治州、县（市）人民政府应当组织自然资源、应急管理等部门，开展传统村落地质灾害隐患排查、监测预警、预防治理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a9fd1a0ccfc_25 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "组织自然资源、应急管理等部门，开展传统村落地质灾害隐患排查、监测预警、预防治理工作", .duty⟩
theorem rule_1a9fd1a0ccfc_25 (e : Evidence) :
    review check_1a9fd1a0ccfc_25 e = outcome check_1a9fd1a0ccfc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a9fd1a0ccfc_25.context = .yes ∧ e.party check_1a9fd1a0ccfc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a9fd1a0ccfc_25.action = .yes ∧ qualification check_1a9fd1a0ccfc_25 e = .yes :=
  review_iff check_1a9fd1a0ccfc_25 e
example : tests check_1a9fd1a0ccfc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十四条（节选）　自治州、县（市）人民政府应当支持传统村落发展乡村旅游、红色旅游、康养休闲、中藏医药、特色农牧业、民族民间手工业等产业，强化地域特色，创建地理标志品牌，建设具有影响力的红色文化品牌和红色旅游目的地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a9fd1a0ccfc_34 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "支持传统村落发展乡村旅游、红色旅游、康养休闲、中藏医药、特色农牧业、民族民间手工业等产业，强化地域特色，创建地理标志品牌，建设具有影响力的红色文化品牌和红色旅游目的地", .duty⟩
theorem rule_1a9fd1a0ccfc_34 (e : Evidence) :
    review check_1a9fd1a0ccfc_34 e = outcome check_1a9fd1a0ccfc_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a9fd1a0ccfc_34.context = .yes ∧ e.party check_1a9fd1a0ccfc_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a9fd1a0ccfc_34.action = .yes ∧ qualification check_1a9fd1a0ccfc_34 e = .yes :=
  review_iff check_1a9fd1a0ccfc_34 e
example : tests check_1a9fd1a0ccfc_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十八条（节选）　自治州、县（市）人民政府及有关部门、医疗机构、金融机构、公共服务企业等，应当完善办事流程，简化办事程序，推进网上预约、网上办理等信息化、智能化和大数据技术应用，提供便捷高效服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dbdef0fec394_28 : Rule :=
  ⟨"自治州、县（市）人民政府及有关部门、医疗机构、金融机构、公共服务企业等，", "本分句依上下文确定的适用主体", "", "完善办事流程，简化办事程序，推进网上预约、网上办理等信息化、智能化和大数据技术应用，提供便捷高效服务", .duty⟩
theorem rule_dbdef0fec394_28 (e : Evidence) :
    review check_dbdef0fec394_28 e = outcome check_dbdef0fec394_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbdef0fec394_28.context = .yes ∧ e.party check_dbdef0fec394_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbdef0fec394_28.action = .yes ∧ qualification check_dbdef0fec394_28 e = .yes :=
  review_iff check_dbdef0fec394_28 e
example : tests check_dbdef0fec394_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第七条（节选）　县（市）人民政府应当建立违规野外用火有奖举报制度，鼓励举报违规野外用火行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_7 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "建立违规野外用火有奖举报制度，鼓励举报违规野外用火行为", .duty⟩
theorem rule_e735523eaed2_7 (e : Evidence) :
    review check_e735523eaed2_7 e = outcome check_e735523eaed2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_7.context = .yes ∧ e.party check_e735523eaed2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_7.action = .yes ∧ qualification check_e735523eaed2_7 e = .yes :=
  review_iff check_e735523eaed2_7 e
example : tests check_e735523eaed2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第八条（节选）　自治州、县（市）、乡（镇）人民政府应当建立森林草原防灭火行政首长负责制，推行林长制，组织落实森林草原防灭火责任和措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_8 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", "自治州、县（市）、乡（镇）人民政府", "", "建立森林草原防灭火行政首长负责制，推行林长制，组织落实森林草原防灭火责任和措施", .duty⟩
theorem rule_e735523eaed2_8 (e : Evidence) :
    review check_e735523eaed2_8 e = outcome check_e735523eaed2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_8.context = .yes ∧ e.party check_e735523eaed2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_8.action = .yes ∧ qualification check_e735523eaed2_8 e = .yes :=
  review_iff check_e735523eaed2_8 e
example : tests check_e735523eaed2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第九条（节选）　森林草原防灭火指挥机构应当建立专职指挥制度，设置指挥长和专职副指挥长。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_9 : Rule :=
  ⟨"森林草原防灭火指挥机构", "森林草原防灭火指挥机构", "", "建立专职指挥制度，设置指挥长和专职副指挥长", .duty⟩
theorem rule_e735523eaed2_9 (e : Evidence) :
    review check_e735523eaed2_9 e = outcome check_e735523eaed2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_9.context = .yes ∧ e.party check_e735523eaed2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_9.action = .yes ∧ qualification check_e735523eaed2_9 e = .yes :=
  review_iff check_e735523eaed2_9 e
example : tests check_e735523eaed2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十二条（节选）　发现森林草原火灾隐患的，自治州、县（市）人民政府林业和草原行政主管部门应当及时向有关责任单位和责任人下达森林草原火灾隐患整改通知书，责令限期整改，消除隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_22 : Rule :=
  ⟨"发现森林草原火灾隐患的", "自治州、县（市）人民政府林业和草原行政主管部门", "及时", "向有关责任单位和责任人下达森林草原火灾隐患整改通知书，责令限期整改，消除隐患", .duty⟩
theorem rule_e735523eaed2_22 (e : Evidence) :
    review check_e735523eaed2_22 e = outcome check_e735523eaed2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_22.context = .yes ∧ e.party check_e735523eaed2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_22.action = .yes ∧ qualification check_e735523eaed2_22 e = .yes :=
  review_iff check_e735523eaed2_22 e
example : tests check_e735523eaed2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二十九条（节选）　开发区、工业区等功能区应当按照行政管理负责制，承担相关森林草原防火责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_29 : Rule :=
  ⟨"开发区、工业区等功能区", "本分句依上下文确定的适用主体", "", "按照行政管理负责制，承担相关森林草原防火责任", .duty⟩
theorem rule_e735523eaed2_29 (e : Evidence) :
    review check_e735523eaed2_29 e = outcome check_e735523eaed2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_29.context = .yes ∧ e.party check_e735523eaed2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_29.action = .yes ∧ qualification check_e735523eaed2_29 e = .yes :=
  review_iff check_e735523eaed2_29 e
example : tests check_e735523eaed2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第三十五条（节选）　任何单位和个人发现森林草原火灾应当立即报警。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_35 : Rule :=
  ⟨"任何单位和个人发现森林草原火灾", "本分句依上下文确定的适用主体", "", "立即报警", .duty⟩
theorem rule_e735523eaed2_35 (e : Evidence) :
    review check_e735523eaed2_35 e = outcome check_e735523eaed2_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_35.context = .yes ∧ e.party check_e735523eaed2_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_35.action = .yes ∧ qualification check_e735523eaed2_35 e = .yes :=
  review_iff check_e735523eaed2_35 e
example : tests check_e735523eaed2_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第三十八条（节选）　火灾扑救工作应当有具有专业知识和扑救经验的人员参与指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_38 : Rule :=
  ⟨"火灾扑救工作", "火灾扑救工作", "", "有具有专业知识和扑救经验的人员参与指挥", .duty⟩
theorem rule_e735523eaed2_38 (e : Evidence) :
    review check_e735523eaed2_38 e = outcome check_e735523eaed2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_38.context = .yes ∧ e.party check_e735523eaed2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_38.action = .yes ∧ qualification check_e735523eaed2_38 e = .yes :=
  review_iff check_e735523eaed2_38 e
example : tests check_e735523eaed2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十一条（节选）　火灾扑灭后，应当及时返还被征用的物资、设备和交通运输工具，并依照有关法律规定给予补偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_41 : Rule :=
  ⟨"火灾扑灭后，", "本分句依上下文确定的适用主体", "及时", "返还被征用的物资、设备和交通运输工具，并依照有关法律规定给予补偿", .duty⟩
theorem rule_e735523eaed2_41 (e : Evidence) :
    review check_e735523eaed2_41 e = outcome check_e735523eaed2_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_41.context = .yes ∧ e.party check_e735523eaed2_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_41.action = .yes ∧ qualification check_e735523eaed2_41 e = .yes :=
  review_iff check_e735523eaed2_41 e
example : tests check_e735523eaed2_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十四条（节选）　森林草原火灾调查结果应当建立档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_44 : Rule :=
  ⟨"森林草原火灾调查结果", "森林草原火灾调查结果", "", "建立档案", .duty⟩
theorem rule_e735523eaed2_44 (e : Evidence) :
    review check_e735523eaed2_44 e = outcome check_e735523eaed2_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_44.context = .yes ∧ e.party check_e735523eaed2_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_44.action = .yes ∧ qualification check_e735523eaed2_44 e = .yes :=
  review_iff check_e735523eaed2_44 e
example : tests check_e735523eaed2_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十五条（节选）　因火灾造成生活困难的群众，当地政府应当给予基本生活救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_45 : Rule :=
  ⟨"因火灾造成生活困难的群众", "当地政府", "", "给予基本生活救助", .duty⟩
theorem rule_e735523eaed2_45 (e : Evidence) :
    review check_e735523eaed2_45 e = outcome check_e735523eaed2_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_45.context = .yes ∧ e.party check_e735523eaed2_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_45.action = .yes ∧ qualification check_e735523eaed2_45 e = .yes :=
  review_iff check_e735523eaed2_45 e
example : tests check_e735523eaed2_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十六条（节选）　森林草原火灾发生后，有关地方人民政府应当及时制定森林草原恢复计划，组织和指导有关部门、单位或者个人通过更新造林、补播草籽和人工种草等技术措施，恢复森林草场植被。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_46 : Rule :=
  ⟨"森林草原火灾发生后", "有关地方人民政府", "及时", "制定森林草原恢复计划，组织和指导有关部门、单位或者个人通过更新造林、补播草籽和人工种草等技术措施，恢复森林草场植被", .duty⟩
theorem rule_e735523eaed2_46 (e : Evidence) :
    review check_e735523eaed2_46 e = outcome check_e735523eaed2_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_46.context = .yes ∧ e.party check_e735523eaed2_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_46.action = .yes ∧ qualification check_e735523eaed2_46 e = .yes :=
  review_iff check_e735523eaed2_46 e
example : tests check_e735523eaed2_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十七条（节选）　森林草原火灾扑灭后，承担森林草原火灾保险的保险机构应当按照有关规定，及时查勘定损，按照理赔标准进行赔付。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e735523eaed2_47 : Rule :=
  ⟨"森林草原火灾扑灭后", "承担森林草原火灾保险的保险机构", "", "按照有关规定，及时查勘定损，按照理赔标准进行赔付", .duty⟩
theorem rule_e735523eaed2_47 (e : Evidence) :
    review check_e735523eaed2_47 e = outcome check_e735523eaed2_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e735523eaed2_47.context = .yes ∧ e.party check_e735523eaed2_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e735523eaed2_47.action = .yes ∧ qualification check_e735523eaed2_47 e = .yes :=
  review_iff check_e735523eaed2_47 e
example : tests check_e735523eaed2_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第十三条（节选）　自治州、县（市）人民政府应当建立饮用水水源污染事故应急机制，制定饮用水水源污染事故应急预案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_723ccc214c44_13 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "建立饮用水水源污染事故应急机制，制定饮用水水源污染事故应急预案", .duty⟩
theorem rule_723ccc214c44_13 (e : Evidence) :
    review check_723ccc214c44_13 e = outcome check_723ccc214c44_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_723ccc214c44_13.context = .yes ∧ e.party check_723ccc214c44_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_723ccc214c44_13.action = .yes ∧ qualification check_723ccc214c44_13 e = .yes :=
  review_iff check_723ccc214c44_13 e
example : tests check_723ccc214c44_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
