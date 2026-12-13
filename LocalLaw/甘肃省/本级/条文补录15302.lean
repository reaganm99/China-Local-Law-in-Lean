import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第十四条（节选）　气象灾害监测、预警设施受法律保护，任何组织或者个人不得侵占、损毁或者擅自移动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbe069d32dbf_14 : Rule :=
  ⟨"气象灾害监测、预警设施受法律保护", "任何组织或者个人", "", "侵占、损毁或者擅自移动", .ban⟩
theorem rule_fbe069d32dbf_14 (e : Evidence) :
    review check_fbe069d32dbf_14 e = outcome check_fbe069d32dbf_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe069d32dbf_14.context = .yes ∧ e.party check_fbe069d32dbf_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe069d32dbf_14.action = .yes ∧ qualification check_fbe069d32dbf_14 e = .yes :=
  review_iff check_fbe069d32dbf_14 e
example : tests check_fbe069d32dbf_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第二十六条（节选）　各类建（构）筑物、场所和设施应当依照法律法规和国家规定安装符合国家有关防雷标准的雷电防护装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbe069d32dbf_26 : Rule :=
  ⟨"各类建（构）筑物、场所和设施", "各类建（构）筑物、场所和设施", "", "依照法律法规和国家规定安装符合国家有关防雷标准的雷电防护装置", .duty⟩
theorem rule_fbe069d32dbf_26 (e : Evidence) :
    review check_fbe069d32dbf_26 e = outcome check_fbe069d32dbf_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe069d32dbf_26.context = .yes ∧ e.party check_fbe069d32dbf_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe069d32dbf_26.action = .yes ∧ qualification check_fbe069d32dbf_26 e = .yes :=
  review_iff check_fbe069d32dbf_26 e
example : tests check_fbe069d32dbf_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第三十二条（节选）　县级以上人民政府应急、自然资源、生态环境、农业农村、交通运输、卫生健康、住建、民政、水利、公安等有关部门应当依照法律法规和国家有关规定，在各自职责范围内，做好气象灾害应急工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbe069d32dbf_32 : Rule :=
  ⟨"县级以上人民政府应急、自然资源、生态环境、农业农村、交通运输、卫生健康、住建、民政、水利、公安等有关部门", "县级以上人民政府应急、自然资源、生态环境、农业农村、交通运输、卫生健康、住建、民政、水利、公安等有关部门", "", "依照法律法规和国家有关规定，在各自职责范围内，做好气象灾害应急工作", .duty⟩
theorem rule_fbe069d32dbf_32 (e : Evidence) :
    review check_fbe069d32dbf_32 e = outcome check_fbe069d32dbf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbe069d32dbf_32.context = .yes ∧ e.party check_fbe069d32dbf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbe069d32dbf_32.action = .yes ∧ qualification check_fbe069d32dbf_32 e = .yes :=
  review_iff check_fbe069d32dbf_32 e
example : tests check_fbe069d32dbf_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二十九条（节选）　黄河流域县级以上人民政府应当因地制宜组织建设高标准淤地坝，加强病险淤地坝除险加固和老旧淤地坝提升改造，加快黄土高原重要淤地坝安全监测和预警设施建设，提升预报、预警、预演、预案能力，将黄土高原淤地坝工程防汛纳入防汛责任体系，落实工程所在地政府淤地坝运行管理主体责任，建立健全淤地坝日常维修养护机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf5fd5d5fa35_29 : Rule :=
  ⟨"黄河流域县级以上人民政府", "黄河流域县级以上人民政府", "", "因地制宜组织建设高标准淤地坝，加强病险淤地坝除险加固和老旧淤地坝提升改造，加快黄土高原重要淤地坝安全监测和预警设施建设，提升预报、预警、预演、预案能力，将黄土高原淤地坝工程防汛纳入防汛责任体系，落实工程所在地政府淤地坝运行管理主体责任，建立健全淤地坝日常维修养护机制", .duty⟩
theorem rule_bf5fd5d5fa35_29 (e : Evidence) :
    review check_bf5fd5d5fa35_29 e = outcome check_bf5fd5d5fa35_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf5fd5d5fa35_29.context = .yes ∧ e.party check_bf5fd5d5fa35_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf5fd5d5fa35_29.action = .yes ∧ qualification check_bf5fd5d5fa35_29 e = .yes :=
  review_iff check_bf5fd5d5fa35_29 e
example : tests check_bf5fd5d5fa35_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第三十二条（节选）　在饮用水水源保护区，各级人民政府及有关部门应当组织单位和个人，采取预防保护、自然修复和综合治理措施，配套建设植物过滤带，积极推广沼气，开展生态清洁小流域建设，严格控制化肥和农药的使用，减少水土流失引起的面源污染，保护饮用水水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf5fd5d5fa35_32 : Rule :=
  ⟨"在饮用水水源保护区", "各级人民政府及有关部门", "", "组织单位和个人，采取预防保护、自然修复和综合治理措施，配套建设植物过滤带，积极推广沼气，开展生态清洁小流域建设，严格控制化肥和农药的使用，减少水土流失引起的面源污染，保护饮用水水源", .duty⟩
theorem rule_bf5fd5d5fa35_32 (e : Evidence) :
    review check_bf5fd5d5fa35_32 e = outcome check_bf5fd5d5fa35_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf5fd5d5fa35_32.context = .yes ∧ e.party check_bf5fd5d5fa35_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf5fd5d5fa35_32.action = .yes ∧ qualification check_bf5fd5d5fa35_32 e = .yes :=
  review_iff check_bf5fd5d5fa35_32 e
example : tests check_bf5fd5d5fa35_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第十二条（节选）　进行工程建设，应当避开永久性测量标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7426b1d4b6c0_12 : Rule :=
  ⟨"进行工程建设，", "本分句依上下文确定的适用主体", "", "避开永久性测量标志", .duty⟩
theorem rule_7426b1d4b6c0_12 (e : Evidence) :
    review check_7426b1d4b6c0_12 e = outcome check_7426b1d4b6c0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7426b1d4b6c0_12.context = .yes ∧ e.party check_7426b1d4b6c0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7426b1d4b6c0_12.action = .yes ∧ qualification check_7426b1d4b6c0_12 e = .yes :=
  review_iff check_7426b1d4b6c0_12 e
example : tests check_7426b1d4b6c0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十七条（节选）　消费者协会发布消费警示、提示，披露消费者投诉情况和公布典型案例，应当合法、客观、公正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0d85173c229_57 : Rule :=
  ⟨"消费者协会发布消费警示、提示，披露消费者投诉情况和公布典型案例，", "本分句依上下文确定的适用主体", "", "合法、客观、公正", .duty⟩
theorem rule_f0d85173c229_57 (e : Evidence) :
    review check_f0d85173c229_57 e = outcome check_f0d85173c229_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0d85173c229_57.context = .yes ∧ e.party check_f0d85173c229_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0d85173c229_57.action = .yes ∧ qualification check_f0d85173c229_57 e = .yes :=
  review_iff check_f0d85173c229_57 e
example : tests check_f0d85173c229_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当指导、支持和帮助村民委员会、居民委员会和驻地单位开展群众性消防活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94c68ecf1065_12 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "", "指导、支持和帮助村民委员会、居民委员会和驻地单位开展群众性消防活动", .duty⟩
theorem rule_94c68ecf1065_12 (e : Evidence) :
    review check_94c68ecf1065_12 e = outcome check_94c68ecf1065_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_12.context = .yes ∧ e.party check_94c68ecf1065_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_12.action = .yes ∧ qualification check_94c68ecf1065_12 e = .yes :=
  review_iff check_94c68ecf1065_12 e
example : tests check_94c68ecf1065_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二十二条（节选）　同一建筑物有多个所有权人的，各所有权人应当共同负责建筑物的消防安全，落实消防安全管理责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94c68ecf1065_22 : Rule :=
  ⟨"同一建筑物有多个所有权人的", "各所有权人", "共同", "负责建筑物的消防安全，落实消防安全管理责任", .duty⟩
theorem rule_94c68ecf1065_22 (e : Evidence) :
    review check_94c68ecf1065_22 e = outcome check_94c68ecf1065_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_22.context = .yes ∧ e.party check_94c68ecf1065_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_22.action = .yes ∧ qualification check_94c68ecf1065_22 e = .yes :=
  review_iff check_94c68ecf1065_22 e
example : tests check_94c68ecf1065_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第三十八条（节选）　电器产品的安装、使用及其线路的设计、敷设、维护保养、检测，应当符合消防技术标准和有关管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94c68ecf1065_38 : Rule :=
  ⟨"电器产品的安装、使用及其线路的设计、敷设、维护保养、检测，", "本分句依上下文确定的适用主体", "", "符合消防技术标准和有关管理规定", .duty⟩
theorem rule_94c68ecf1065_38 (e : Evidence) :
    review check_94c68ecf1065_38 e = outcome check_94c68ecf1065_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_38.context = .yes ∧ e.party check_94c68ecf1065_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_38.action = .yes ∧ qualification check_94c68ecf1065_38 e = .yes :=
  review_iff check_94c68ecf1065_38 e
example : tests check_94c68ecf1065_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十一条（节选）　县级以上人民政府直接举办的大型群众性活动，应当按照国家规定，责成公安机关制定安全工作方案并组织实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94c68ecf1065_41 : Rule :=
  ⟨"县级以上人民政府直接举办的大型群众性活动，", "本分句依上下文确定的适用主体", "", "按照国家规定，责成公安机关制定安全工作方案并组织实施", .duty⟩
theorem rule_94c68ecf1065_41 (e : Evidence) :
    review check_94c68ecf1065_41 e = outcome check_94c68ecf1065_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_41.context = .yes ∧ e.party check_94c68ecf1065_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_41.action = .yes ∧ qualification check_94c68ecf1065_41 e = .yes :=
  review_iff check_94c68ecf1065_41 e
example : tests check_94c68ecf1065_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十二条（节选）　因施工等特殊情况确需明火作业的，应当按照规定事先办理审批手续，采取相应的消防安全措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94c68ecf1065_42 : Rule :=
  ⟨"因施工等特殊情况确需明火作业的，", "本分句依上下文确定的适用主体", "", "按照规定事先办理审批手续，采取相应的消防安全措施", .duty⟩
theorem rule_94c68ecf1065_42 (e : Evidence) :
    review check_94c68ecf1065_42 e = outcome check_94c68ecf1065_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_42.context = .yes ∧ e.party check_94c68ecf1065_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_42.action = .yes ∧ qualification check_94c68ecf1065_42 e = .yes :=
  review_iff check_94c68ecf1065_42 e
example : tests check_94c68ecf1065_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六十一条（节选）　专职消防队的建立，应当符合国家有关规定，并报当地消防救援机构验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94c68ecf1065_61 : Rule :=
  ⟨"专职消防队的建立，", "本分句依上下文确定的适用主体", "", "符合国家有关规定，并报当地消防救援机构验收", .duty⟩
theorem rule_94c68ecf1065_61 (e : Evidence) :
    review check_94c68ecf1065_61 e = outcome check_94c68ecf1065_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_61.context = .yes ∧ e.party check_94c68ecf1065_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_61.action = .yes ∧ qualification check_94c68ecf1065_61 e = .yes :=
  review_iff check_94c68ecf1065_61 e
example : tests check_94c68ecf1065_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六十八条（节选）　消防救援机构有权根据需要封闭火灾现场。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94c68ecf1065_68 : Rule :=
  ⟨"消防救援机构", "消防救援机构", "", "根据需要封闭火灾现场", .right⟩
theorem rule_94c68ecf1065_68 (e : Evidence) :
    review check_94c68ecf1065_68 e = outcome check_94c68ecf1065_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_68.context = .yes ∧ e.party check_94c68ecf1065_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_68.action = .yes ∧ qualification check_94c68ecf1065_68 e = .yes :=
  review_iff check_94c68ecf1065_68 e
example : tests check_94c68ecf1065_68 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第十六条（节选）　已经灭失或者形态已经发生改变的涉案财物，可以根据提出机关确认的证据材料，比照价格认定基准日同类实物形态的价格水平进行价格认定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1aced5cf45ae_16 : Rule :=
  ⟨"已经灭失或者形态已经发生改变的涉案财物，", "本分句依上下文确定的适用主体", "", "根据提出机关确认的证据材料，比照价格认定基准日同类实物形态的价格水平进行价格认定", .choice⟩
theorem rule_1aced5cf45ae_16 (e : Evidence) :
    review check_1aced5cf45ae_16 e = outcome check_1aced5cf45ae_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aced5cf45ae_16.context = .yes ∧ e.party check_1aced5cf45ae_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aced5cf45ae_16.action = .yes ∧ qualification check_1aced5cf45ae_16 e = .yes :=
  review_iff check_1aced5cf45ae_16 e
example : tests check_1aced5cf45ae_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第三十八条（节选）　县级以上人民政府疾病预防控制部门发现生活饮用水水质异常，应当及时开展调查，采集水样进行检验和评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_793aa82f8cb6_38 : Rule :=
  ⟨"县级以上人民政府疾病预防控制部门发现生活饮用水水质异常，", "本分句依上下文确定的适用主体", "及时", "开展调查，采集水样进行检验和评估", .duty⟩
theorem rule_793aa82f8cb6_38 (e : Evidence) :
    review check_793aa82f8cb6_38 e = outcome check_793aa82f8cb6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_793aa82f8cb6_38.context = .yes ∧ e.party check_793aa82f8cb6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_793aa82f8cb6_38.action = .yes ∧ qualification check_793aa82f8cb6_38 e = .yes :=
  review_iff check_793aa82f8cb6_38 e
example : tests check_793aa82f8cb6_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第三条（节选）　生物多样性保护应当坚持尊重自然、保护优先，政府主导、公众参与，科学管理、分类施策，持续利用、惠益分享的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c5596222b0_3 : Rule :=
  ⟨"生物多样性保护", "生物多样性保护", "", "坚持尊重自然、保护优先，政府主导、公众参与，科学管理、分类施策，持续利用、惠益分享的原则", .duty⟩
theorem rule_85c5596222b0_3 (e : Evidence) :
    review check_85c5596222b0_3 e = outcome check_85c5596222b0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c5596222b0_3.context = .yes ∧ e.party check_85c5596222b0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c5596222b0_3.action = .yes ∧ qualification check_85c5596222b0_3 e = .yes :=
  review_iff check_85c5596222b0_3 e
example : tests check_85c5596222b0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第十三条（节选）　县级以上人民政府及其有关部门应当根据生态系统整体性和流域系统性保护要求，在典型生态系统、生态环境敏感区、重点保护野生动植物天然集中分布区和重要栖息地等区域，科学构建生态廊道，畅通河西走廊生态廊道、黄河干流生态廊道、湟水河-大通河生态廊道、陇南山地-秦岭西段廊道，为雪豹等高原物种、普氏野马等荒漠物种、黑鹳等鸟类、洄游鱼类和大熊猫、金丝猴等野生动物季节性迁徙及其种群生存空间提供保障，提高生态系统完整性和连通性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c5596222b0_13 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "根据生态系统整体性和流域系统性保护要求，在典型生态系统、生态环境敏感区、重点保护野生动植物天然集中分布区和重要栖息地等区域，科学构建生态廊道，畅通河西走廊生态廊道、黄河干流生态廊道、湟水河-大通河生态廊道、陇南山地-秦岭西段廊道，为雪豹等高原物种、普氏野马等荒漠物种、黑鹳等鸟类、洄游鱼类和大熊猫、金丝猴等野生动物季节性迁徙及其种群生存空间提供保障，提高生态系统完整性和连通性", .duty⟩
theorem rule_85c5596222b0_13 (e : Evidence) :
    review check_85c5596222b0_13 e = outcome check_85c5596222b0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c5596222b0_13.context = .yes ∧ e.party check_85c5596222b0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c5596222b0_13.action = .yes ∧ qualification check_85c5596222b0_13 e = .yes :=
  review_iff check_85c5596222b0_13 e
example : tests check_85c5596222b0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第十七条（节选）　县级以上人民政府及生态环境、农业农村、林草、自然资源等部门，应当做好野生生物资源及其原生境的就地保护，加强对大熊猫、雪豹、野骆驼、红豆杉、象鼻兰、发菜等本地区珍稀、濒危物种的保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c5596222b0_17 : Rule :=
  ⟨"县级以上人民政府及生态环境、农业农村、林草、自然资源等部门，", "本分句依上下文确定的适用主体", "", "做好野生生物资源及其原生境的就地保护，加强对大熊猫、雪豹、野骆驼、红豆杉、象鼻兰、发菜等本地区珍稀、濒危物种的保护", .duty⟩
theorem rule_85c5596222b0_17 (e : Evidence) :
    review check_85c5596222b0_17 e = outcome check_85c5596222b0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c5596222b0_17.context = .yes ∧ e.party check_85c5596222b0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c5596222b0_17.action = .yes ∧ qualification check_85c5596222b0_17 e = .yes :=
  review_iff check_85c5596222b0_17 e
example : tests check_85c5596222b0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第三十六条（节选）　省人民政府生态环境、农业农村、林草、自然资源等部门，应当依托重要生态系统和重点生物类群观测设施、定位观测站和观测样区，建立健全生物多样性观测监测体系，开展生物多样性观测、监测，利用卫星遥感、物联网、人工智能等技术手段，对重点生态系统和物种实施动态监测，提升监测水平和预警能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c5596222b0_36 : Rule :=
  ⟨"省人民政府生态环境、农业农村、林草、自然资源等部门，", "本分句依上下文确定的适用主体", "", "依托重要生态系统和重点生物类群观测设施、定位观测站和观测样区，建立健全生物多样性观测监测体系，开展生物多样性观测、监测，利用卫星遥感、物联网、人工智能等技术手段，对重点生态系统和物种实施动态监测，提升监测水平和预警能力", .duty⟩
theorem rule_85c5596222b0_36 (e : Evidence) :
    review check_85c5596222b0_36 e = outcome check_85c5596222b0_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c5596222b0_36.context = .yes ∧ e.party check_85c5596222b0_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c5596222b0_36.action = .yes ∧ qualification check_85c5596222b0_36 e = .yes :=
  review_iff check_85c5596222b0_36 e
example : tests check_85c5596222b0_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第三十五条（节选）　超过四米高度的车辆或者机械通过架空电力线路时，必须采取安全措施，并经县级以上人民政府电力管理部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_24a561237054_35 : Rule :=
  ⟨"超过四米高度的车辆或者机械通过架空电力线路时，", "本分句依上下文确定的适用主体", "", "采取安全措施，并经县级以上人民政府电力管理部门批准", .duty⟩
theorem rule_24a561237054_35 (e : Evidence) :
    review check_24a561237054_35 e = outcome check_24a561237054_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_24a561237054_35.context = .yes ∧ e.party check_24a561237054_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24a561237054_35.action = .yes ∧ qualification check_24a561237054_35 e = .yes :=
  review_iff check_24a561237054_35 e
example : tests check_24a561237054_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第三十八条（节选）　10千伏以上电网设施周围五百米范围内的废品收购站、露天垃圾消纳点、塑料大棚、彩钢房以及遮阳网、防尘网、塑料薄膜等轻质物体的所有权人或者管理人应当采取及时清理或者加固防护等措施，防止危及电网设施安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_24a561237054_38 : Rule :=
  ⟨"10千伏以上电网设施周围五百米范围内的废品收购站、露天垃圾消纳点、塑料大棚、彩钢房以及遮阳网、防尘网、塑料薄膜等轻质物体的所有权人或者管理人", "10千伏以上电网设施周围五百米范围内的废品收购站、露天垃圾消纳点、塑料大棚、彩钢房以及遮阳网、防尘网、塑料薄膜等轻质物体的所有权人或者管理人", "", "采取及时清理或者加固防护等措施，防止危及电网设施安全", .duty⟩
theorem rule_24a561237054_38 (e : Evidence) :
    review check_24a561237054_38 e = outcome check_24a561237054_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_24a561237054_38.context = .yes ∧ e.party check_24a561237054_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24a561237054_38.action = .yes ∧ qualification check_24a561237054_38 e = .yes :=
  review_iff check_24a561237054_38 e
example : tests check_24a561237054_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第九条（节选）　各级社会治安综合治理中心应当发挥矛盾纠纷多元化解“一站式”平台作用，整合相关部门、单位和调解组织等资源力量，明确责任分工、对接流程，建立健全管理机制，综合运用各种方式推动矛盾纠纷排查化解，为当事人提供便捷、高效的解纷服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a64da2d4846_9 : Rule :=
  ⟨"各级社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "发挥矛盾纠纷多元化解“一站式”平台作用，整合相关部门、单位和调解组织等资源力量，明确责任分工、对接流程，建立健全管理机制，综合运用各种方式推动矛盾纠纷排查化解，为当事人提供便捷、高效的解纷服务", .duty⟩
theorem rule_0a64da2d4846_9 (e : Evidence) :
    review check_0a64da2d4846_9 e = outcome check_0a64da2d4846_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a64da2d4846_9.context = .yes ∧ e.party check_0a64da2d4846_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a64da2d4846_9.action = .yes ∧ qualification check_0a64da2d4846_9 e = .yes :=
  review_iff check_0a64da2d4846_9 e
example : tests check_0a64da2d4846_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十六条（节选）　省、市（州）社会治安综合治理中心应当依托信息化系统，加强分析预警，提示、督促相关地区和部门开展矛盾纠纷排查化解工作，协调做好跨区域、跨部门矛盾纠纷调处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a64da2d4846_36 : Rule :=
  ⟨"省、市（州）社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "依托信息化系统，加强分析预警，提示、督促相关地区和部门开展矛盾纠纷排查化解工作，协调做好跨区域、跨部门矛盾纠纷调处", .duty⟩
theorem rule_0a64da2d4846_36 (e : Evidence) :
    review check_0a64da2d4846_36 e = outcome check_0a64da2d4846_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a64da2d4846_36.context = .yes ∧ e.party check_0a64da2d4846_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a64da2d4846_36.action = .yes ∧ qualification check_0a64da2d4846_36 e = .yes :=
  review_iff check_0a64da2d4846_36 e
example : tests check_0a64da2d4846_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四十二条（节选）　各级社会治安综合治理中心应当对经调解或者行政裁决、行政复议、仲裁、诉讼等法定途径仍未化解的矛盾纠纷实行清单化管理，建立跟踪督办机制，协调有关部门做好风险管控。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a64da2d4846_42 : Rule :=
  ⟨"各级社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "对经调解或者行政裁决、行政复议、仲裁、诉讼等法定途径仍未化解的矛盾纠纷实行清单化管理，建立跟踪督办机制，协调有关部门做好风险管控", .duty⟩
theorem rule_0a64da2d4846_42 (e : Evidence) :
    review check_0a64da2d4846_42 e = outcome check_0a64da2d4846_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a64da2d4846_42.context = .yes ∧ e.party check_0a64da2d4846_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a64da2d4846_42.action = .yes ∧ qualification check_0a64da2d4846_42 e = .yes :=
  review_iff check_0a64da2d4846_42 e
example : tests check_0a64da2d4846_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十四条（节选）　记录失信信息应当以具有法律效力的文书为依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8569de9331d4_14 : Rule :=
  ⟨"记录失信信息", "记录失信信息", "", "以具有法律效力的文书为依据", .duty⟩
theorem rule_8569de9331d4_14 (e : Evidence) :
    review check_8569de9331d4_14 e = outcome check_8569de9331d4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8569de9331d4_14.context = .yes ∧ e.party check_8569de9331d4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8569de9331d4_14.action = .yes ∧ qualification check_8569de9331d4_14 e = .yes :=
  review_iff check_8569de9331d4_14 e
example : tests check_8569de9331d4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第十五条（节选）　特困人员供养应当与城乡居民基本养老保险、基本医疗保障、最低生活保障、孤儿基本生活保障等制度相衔接。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_341d47226214_15 : Rule :=
  ⟨"特困人员供养", "本分句依上下文确定的适用主体", "", "与城乡居民基本养老保险、基本医疗保障、最低生活保障、孤儿基本生活保障等制度相衔接", .duty⟩
theorem rule_341d47226214_15 (e : Evidence) :
    review check_341d47226214_15 e = outcome check_341d47226214_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_341d47226214_15.context = .yes ∧ e.party check_341d47226214_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_341d47226214_15.action = .yes ∧ qualification check_341d47226214_15 e = .yes :=
  review_iff check_341d47226214_15 e
example : tests check_341d47226214_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第二十七条（节选）　高等院校、科研院所、制药企业等核磁共振波谱仪持有部门，应当落实实名登记、图谱报备、一机一人管理制度，及时向所在地县（市、区）人民政府公安机关备案检测委托人信息和检测结果，发现违法使用行为和外接检测的异常情况，立即报告公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1856cfe5cbc9_27 : Rule :=
  ⟨"高等院校、科研院所、制药企业等核磁共振波谱仪持有部门，", "本分句依上下文确定的适用主体", "", "落实实名登记、图谱报备、一机一人管理制度，及时向所在地县（市、区）人民政府公安机关备案检测委托人信息和检测结果，发现违法使用行为和外接检测的异常情况，立即报告公安机关", .duty⟩
theorem rule_1856cfe5cbc9_27 (e : Evidence) :
    review check_1856cfe5cbc9_27 e = outcome check_1856cfe5cbc9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1856cfe5cbc9_27.context = .yes ∧ e.party check_1856cfe5cbc9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1856cfe5cbc9_27.action = .yes ∧ qualification check_1856cfe5cbc9_27 e = .yes :=
  review_iff check_1856cfe5cbc9_27 e
example : tests check_1856cfe5cbc9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十条（节选）　科研院所、高等院校、医疗卫生等单位，应当组织和支持科技人员、教师、学生、卫生医务人员及其他科普工作者深入社区、乡村开展科普活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2745e50a0608_20 : Rule :=
  ⟨"科研院所、高等院校、医疗卫生等单位，", "本分句依上下文确定的适用主体", "", "组织和支持科技人员、教师、学生、卫生医务人员及其他科普工作者深入社区、乡村开展科普活动", .duty⟩
theorem rule_2745e50a0608_20 (e : Evidence) :
    review check_2745e50a0608_20 e = outcome check_2745e50a0608_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2745e50a0608_20.context = .yes ∧ e.party check_2745e50a0608_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2745e50a0608_20.action = .yes ∧ qualification check_2745e50a0608_20 e = .yes :=
  review_iff check_2745e50a0608_20 e
example : tests check_2745e50a0608_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第七条（节选）　文化和旅游、文物、退役军人事务、档案等红色资源管理部门（以下简称红色资源管理部门）应当在同级红色资源保护传承工作协调机制的统筹、协调和指导下，根据各自职责负责本行政区域内红色资源管理、保护和传承工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_746700117999_7 : Rule :=
  ⟨"文化和旅游、文物、退役军人事务、档案等红色资源管理部门（以下简称红色资源管理部门）", "本分句依上下文确定的适用主体", "", "在同级红色资源保护传承工作协调机制的统筹、协调和指导下，根据各自职责负责本行政区域内红色资源管理、保护和传承工作", .duty⟩
theorem rule_746700117999_7 (e : Evidence) :
    review check_746700117999_7 e = outcome check_746700117999_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_746700117999_7.context = .yes ∧ e.party check_746700117999_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_746700117999_7.action = .yes ∧ qualification check_746700117999_7 e = .yes :=
  review_iff check_746700117999_7 e
example : tests check_746700117999_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第八条（节选）　省人民政府依照有关规定，可以建设或者批准设立边民互市贸易区（点）、边境经济合作区等区域。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ee18854a5aa_8 : Rule :=
  ⟨"省人民政府依照有关规定，", "本分句依上下文确定的适用主体", "", "建设或者批准设立边民互市贸易区（点）、边境经济合作区等区域", .choice⟩
theorem rule_1ee18854a5aa_8 (e : Evidence) :
    review check_1ee18854a5aa_8 e = outcome check_1ee18854a5aa_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee18854a5aa_8.context = .yes ∧ e.party check_1ee18854a5aa_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee18854a5aa_8.action = .yes ∧ qualification check_1ee18854a5aa_8 e = .yes :=
  review_iff check_1ee18854a5aa_8 e
example : tests check_1ee18854a5aa_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第十五条（节选）　任何组织或者个人不得在陆地国界附近通过声音、光照、展示标示物、投掷或者传递物品、放置漂流物或者空飘物等方式从事危害国家安全或者影响我国与邻国友好关系的活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ee18854a5aa_15 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "在陆地国界附近通过声音、光照、展示标示物、投掷或者传递物品、放置漂流物或者空飘物等方式从事危害国家安全或者影响我国与邻国友好关系的活动", .ban⟩
theorem rule_1ee18854a5aa_15 (e : Evidence) :
    review check_1ee18854a5aa_15 e = outcome check_1ee18854a5aa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee18854a5aa_15.context = .yes ∧ e.party check_1ee18854a5aa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee18854a5aa_15.action = .yes ∧ qualification check_1ee18854a5aa_15 e = .yes :=
  review_iff check_1ee18854a5aa_15 e
example : tests check_1ee18854a5aa_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第十九条（节选）　公安边境管理部门实施边境检查时，发现携带、载运违禁物品的，应当依法扣押、处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ee18854a5aa_19 : Rule :=
  ⟨"公安边境管理部门实施边境检查时，发现携带、载运违禁物品的，", "本分句依上下文确定的适用主体", "依法", "扣押、处理", .duty⟩
theorem rule_1ee18854a5aa_19 (e : Evidence) :
    review check_1ee18854a5aa_19 e = outcome check_1ee18854a5aa_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee18854a5aa_19.context = .yes ∧ e.party check_1ee18854a5aa_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee18854a5aa_19.action = .yes ∧ qualification check_1ee18854a5aa_19 e = .yes :=
  review_iff check_1ee18854a5aa_19 e
example : tests check_1ee18854a5aa_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第二十条（节选）　公安边境管理部门根据边境管理需要，可以在边境管理区或者出入边境管理区交通要道设立临时边境检查点，依法实施检查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ee18854a5aa_20 : Rule :=
  ⟨"公安边境管理部门根据边境管理需要，", "本分句依上下文确定的适用主体", "", "在边境管理区或者出入边境管理区交通要道设立临时边境检查点，依法实施检查", .choice⟩
theorem rule_1ee18854a5aa_20 (e : Evidence) :
    review check_1ee18854a5aa_20 e = outcome check_1ee18854a5aa_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee18854a5aa_20.context = .yes ∧ e.party check_1ee18854a5aa_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee18854a5aa_20.action = .yes ∧ qualification check_1ee18854a5aa_20 e = .yes :=
  review_iff check_1ee18854a5aa_20 e
example : tests check_1ee18854a5aa_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十七条（节选）　交通警察可以对行驶记录仪记录的机动车行驶速度、连续驾驶时间等行驶状态信息进行检查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d78b626194_27 : Rule :=
  ⟨"交通警察", "本分句依上下文确定的适用主体", "", "对行驶记录仪记录的机动车行驶速度、连续驾驶时间等行驶状态信息进行检查", .choice⟩
theorem rule_00d78b626194_27 (e : Evidence) :
    review check_00d78b626194_27 e = outcome check_00d78b626194_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_27.context = .yes ∧ e.party check_00d78b626194_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_27.action = .yes ∧ qualification check_00d78b626194_27 e = .yes :=
  review_iff check_00d78b626194_27 e
example : tests check_00d78b626194_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十条（节选）　报废机动车回收企业对回收的报废机动车，应当向机动车所有人出具《报废机动车回收证明》，收回机动车登记证书、号牌、行驶证，并按照国家有关规定及时向公安机关交通管理部门办理注销登记，将注销证明转交机动车所有人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d78b626194_30 : Rule :=
  ⟨"报废机动车回收企业对回收的报废机动车，", "本分句依上下文确定的适用主体", "", "向机动车所有人出具《报废机动车回收证明》，收回机动车登记证书、号牌、行驶证，并按照国家有关规定及时向公安机关交通管理部门办理注销登记，将注销证明转交机动车所有人", .duty⟩
theorem rule_00d78b626194_30 (e : Evidence) :
    review check_00d78b626194_30 e = outcome check_00d78b626194_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_30.context = .yes ∧ e.party check_00d78b626194_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_30.action = .yes ∧ qualification check_00d78b626194_30 e = .yes :=
  review_iff check_00d78b626194_30 e
example : tests check_00d78b626194_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第六十七条（节选）　机动车运载超限的不可解体的物品，影响交通安全的，应当按照公安机关交通管理部门指定的时间、路线、速度行驶，悬挂明显标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d78b626194_67 : Rule :=
  ⟨"机动车运载超限的不可解体的物品，影响交通安全的，", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门指定的时间、路线、速度行驶，悬挂明显标志", .duty⟩
theorem rule_00d78b626194_67 (e : Evidence) :
    review check_00d78b626194_67 e = outcome check_00d78b626194_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_67.context = .yes ∧ e.party check_00d78b626194_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_67.action = .yes ∧ qualification check_00d78b626194_67 e = .yes :=
  review_iff check_00d78b626194_67 e
example : tests check_00d78b626194_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第七十九条（节选）　行人通过路口或者横过道路，应当走人行横道或者过街设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d78b626194_79 : Rule :=
  ⟨"行人通过路口或者横过道路，", "本分句依上下文确定的适用主体", "", "走人行横道或者过街设施", .duty⟩
theorem rule_00d78b626194_79 (e : Evidence) :
    review check_00d78b626194_79 e = outcome check_00d78b626194_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_79.context = .yes ∧ e.party check_00d78b626194_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_79.action = .yes ∧ qualification check_00d78b626194_79 e = .yes :=
  review_iff check_00d78b626194_79 e
example : tests check_00d78b626194_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第八十二条（节选）　公安机关交通管理部门接到交通事故报警后，应当立即派交通警察赶赴现场，先组织抢救受伤人员，并采取措施，尽快恢复交通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d78b626194_82 : Rule :=
  ⟨"公安机关交通管理部门接到交通事故报警后，", "本分句依上下文确定的适用主体", "立即", "派交通警察赶赴现场，先组织抢救受伤人员，并采取措施，尽快恢复交通", .duty⟩
theorem rule_00d78b626194_82 (e : Evidence) :
    review check_00d78b626194_82 e = outcome check_00d78b626194_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_82.context = .yes ∧ e.party check_00d78b626194_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_82.action = .yes ∧ qualification check_00d78b626194_82 e = .yes :=
  review_iff check_00d78b626194_82 e
example : tests check_00d78b626194_82 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第八十八条（节选）　发生道路交通事故，造成车辆损坏或者在道路上散落物品，妨碍其他车辆正常通行的，当事人应当按照公安机关交通管理部门的要求及时清除障碍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d78b626194_88 : Rule :=
  ⟨"发生道路交通事故，造成车辆损坏或者在道路上散落物品，妨碍其他车辆正常通行的", "当事人", "", "按照公安机关交通管理部门的要求及时清除障碍", .duty⟩
theorem rule_00d78b626194_88 (e : Evidence) :
    review check_00d78b626194_88 e = outcome check_00d78b626194_88.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_88.context = .yes ∧ e.party check_00d78b626194_88.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_88.action = .yes ∧ qualification check_00d78b626194_88 e = .yes :=
  review_iff check_00d78b626194_88 e
example : tests check_00d78b626194_88 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九十三条（节选）　参加机动车交通事故责任强制保险的机动车发生交通事故，因抢救受伤人员需要保险公司支付或者垫付抢救费用的，保险公司在接到公安机关交通管理部门的书面通知后，应当及时在机动车交通事故责任强制保险责任限额范围内予以支付或者垫付。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d78b626194_93 : Rule :=
  ⟨"参加机动车交通事故责任强制保险的机动车发生交通事故，因抢救受伤人员需要保险公司支付或者垫付抢救费用的，保险公司在接到公安机关交通管理部门的书面通知后，", "本分句依上下文确定的适用主体", "及时", "在机动车交通事故责任强制保险责任限额范围内予以支付或者垫付", .duty⟩
theorem rule_00d78b626194_93 (e : Evidence) :
    review check_00d78b626194_93 e = outcome check_00d78b626194_93.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_93.context = .yes ∧ e.party check_00d78b626194_93.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_93.action = .yes ∧ qualification check_00d78b626194_93 e = .yes :=
  review_iff check_00d78b626194_93 e
example : tests check_00d78b626194_93 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百零四条（节选）　公安机关交通管理部门及其交通警察对道路交通安全违法行为情节轻微，未影响道路通行的，应当指出违法行为，给予口头警告后放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d78b626194_104 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察对道路交通安全违法行为情节轻微，未影响道路通行的，", "本分句依上下文确定的适用主体", "", "指出违法行为，给予口头警告后放行", .duty⟩
theorem rule_00d78b626194_104 (e : Evidence) :
    review check_00d78b626194_104 e = outcome check_00d78b626194_104.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_104.context = .yes ∧ e.party check_00d78b626194_104.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_104.action = .yes ∧ qualification check_00d78b626194_104 e = .yes :=
  review_iff check_00d78b626194_104 e
example : tests check_00d78b626194_104 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第十四条（节选）　班车客运、包车客运、旅游客运、出租汽车客运和危险货物运输经营者应当分别为旅客或者危险货物投保承运人责任险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e792596ecdc_14 : Rule :=
  ⟨"班车客运、包车客运、旅游客运、出租汽车客运和危险货物运输经营者", "班车客运、包车客运、旅游客运、出租汽车客运和危险货物运输经营者", "分别", "为旅客或者危险货物投保承运人责任险", .duty⟩
theorem rule_1e792596ecdc_14 (e : Evidence) :
    review check_1e792596ecdc_14 e = outcome check_1e792596ecdc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e792596ecdc_14.context = .yes ∧ e.party check_1e792596ecdc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e792596ecdc_14.action = .yes ∧ qualification check_1e792596ecdc_14 e = .yes :=
  review_iff check_1e792596ecdc_14 e
example : tests check_1e792596ecdc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第三十八条（节选）　快件延误、丢失、损毁或者内件短少的，对保价的快件，应当按照经营快递业务的企业与寄件人约定的保价规则确定赔偿责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8bdce6e75612_38 : Rule :=
  ⟨"快件延误、丢失、损毁或者内件短少的，对保价的快件，", "本分句依上下文确定的适用主体", "", "按照经营快递业务的企业与寄件人约定的保价规则确定赔偿责任", .duty⟩
theorem rule_8bdce6e75612_38 (e : Evidence) :
    review check_8bdce6e75612_38 e = outcome check_8bdce6e75612_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bdce6e75612_38.context = .yes ∧ e.party check_8bdce6e75612_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bdce6e75612_38.action = .yes ∧ qualification check_8bdce6e75612_38 e = .yes :=
  review_iff check_8bdce6e75612_38 e
example : tests check_8bdce6e75612_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第四十四条（节选）　制定地震应急预案的单位每年应当组织至少一次地震应急演练，根据实际情况适时修订地震应急预案，并按照原程序报送备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f8d478bc6cb_44 : Rule :=
  ⟨"制定地震应急预案的单位每年", "本分句依上下文确定的适用主体", "", "组织至少一次地震应急演练，根据实际情况适时修订地震应急预案，并按照原程序报送备案", .duty⟩
theorem rule_6f8d478bc6cb_44 (e : Evidence) :
    review check_6f8d478bc6cb_44 e = outcome check_6f8d478bc6cb_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f8d478bc6cb_44.context = .yes ∧ e.party check_6f8d478bc6cb_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f8d478bc6cb_44.action = .yes ∧ qualification check_6f8d478bc6cb_44 e = .yes :=
  review_iff check_6f8d478bc6cb_44 e
example : tests check_6f8d478bc6cb_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第七条（节选）　省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门应当对本行政区域内的陇剧资源进行调查，开展档案资料、口述历史、珍贵实物的征集、抢救和保护，建立陇剧档案资料库。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41afca0ff24d_7 : Rule :=
  ⟨"省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门", "省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门", "", "对本行政区域内的陇剧资源进行调查，开展档案资料、口述历史、珍贵实物的征集、抢救和保护，建立陇剧档案资料库", .duty⟩
theorem rule_41afca0ff24d_7 (e : Evidence) :
    review check_41afca0ff24d_7 e = outcome check_41afca0ff24d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_41afca0ff24d_7.context = .yes ∧ e.party check_41afca0ff24d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41afca0ff24d_7.action = .yes ∧ qualification check_41afca0ff24d_7 e = .yes :=
  review_iff check_41afca0ff24d_7 e
example : tests check_41afca0ff24d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第四十二条（节选）　对具有生产性质和市场需求的传统技艺、传统美术、传统医药类等非物质文化遗产代表性项目，县级以上人民政府应当引导、扶持相关市场主体在有效传承其核心技艺和文化内涵的前提下，实行生产性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ff8b573fae6_42 : Rule :=
  ⟨"对具有生产性质和市场需求的传统技艺、传统美术、传统医药类等非物质文化遗产代表性项目", "县级以上人民政府", "", "引导、扶持相关市场主体在有效传承其核心技艺和文化内涵的前提下，实行生产性保护", .duty⟩
theorem rule_3ff8b573fae6_42 (e : Evidence) :
    review check_3ff8b573fae6_42 e = outcome check_3ff8b573fae6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff8b573fae6_42.context = .yes ∧ e.party check_3ff8b573fae6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff8b573fae6_42.action = .yes ∧ qualification check_3ff8b573fae6_42 e = .yes :=
  review_iff check_3ff8b573fae6_42 e
example : tests check_3ff8b573fae6_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第二十八条（节选）　县级以上人民政府未经法定程序作出的预算调整决定，本级人大常委会或者上级人民政府应当责令其改变或者撤销。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_82d8b8c1f167_28 : Rule :=
  ⟨"县级以上人民政府未经法定程序作出的预算调整决定", "本级人大常委会或者上级人民政府", "", "责令其改变或者撤销", .duty⟩
theorem rule_82d8b8c1f167_28 (e : Evidence) :
    review check_82d8b8c1f167_28 e = outcome check_82d8b8c1f167_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_82d8b8c1f167_28.context = .yes ∧ e.party check_82d8b8c1f167_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82d8b8c1f167_28.action = .yes ∧ qualification check_82d8b8c1f167_28 e = .yes :=
  review_iff check_82d8b8c1f167_28 e
example : tests check_82d8b8c1f167_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第十四条（节选）　食品小作坊、小经营店和小摊点不得从事非法野生动物交易，以及为野生动物交易提供便利。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7331dedaea1a_14 : Rule :=
  ⟨"食品小作坊、小经营店和小摊点", "本分句依上下文确定的适用主体", "", "从事非法野生动物交易，以及为野生动物交易提供便利", .ban⟩
theorem rule_7331dedaea1a_14 (e : Evidence) :
    review check_7331dedaea1a_14 e = outcome check_7331dedaea1a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7331dedaea1a_14.context = .yes ∧ e.party check_7331dedaea1a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7331dedaea1a_14.action = .yes ∧ qualification check_7331dedaea1a_14 e = .yes :=
  review_iff check_7331dedaea1a_14 e
example : tests check_7331dedaea1a_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第六十五条（节选）　黄河流域县级以上人民政府应当服务国家粮食安全战略，推进农业供给侧结构性改革，加快转变农业发展方式，大力发展现代丝路寒旱农业，打造牛羊菜果薯药等优势特色产业；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_480693c61ae8_65 : Rule :=
  ⟨"黄河流域县级以上人民政府", "黄河流域县级以上人民政府", "", "服务国家粮食安全战略，推进农业供给侧结构性改革，加快转变农业发展方式，大力发展现代丝路寒旱农业，打造牛羊菜果薯药等优势特色产业", .duty⟩
theorem rule_480693c61ae8_65 (e : Evidence) :
    review check_480693c61ae8_65 e = outcome check_480693c61ae8_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_480693c61ae8_65.context = .yes ∧ e.party check_480693c61ae8_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_480693c61ae8_65.action = .yes ∧ qualification check_480693c61ae8_65 e = .yes :=
  review_iff check_480693c61ae8_65 e
example : tests check_480693c61ae8_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第九条（节选）　农业、林业、公安机关等部门应当配合开展动物鼠疫监测工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56fc0a052800_9 : Rule :=
  ⟨"农业、林业、公安机关等部门", "农业、林业、公安机关等部门", "", "配合开展动物鼠疫监测工作", .duty⟩
theorem rule_56fc0a052800_9 (e : Evidence) :
    review check_56fc0a052800_9 e = outcome check_56fc0a052800_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_56fc0a052800_9.context = .yes ∧ e.party check_56fc0a052800_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56fc0a052800_9.action = .yes ∧ qualification check_56fc0a052800_9 e = .yes :=
  review_iff check_56fc0a052800_9 e
example : tests check_56fc0a052800_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
