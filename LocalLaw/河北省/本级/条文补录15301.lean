import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十九条（节选）　市、县人民政府应当建立森林草原消防队伍，根据需要配备相应设施和消防人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53829ec33b70_19 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "建立森林草原消防队伍，根据需要配备相应设施和消防人员", .duty⟩
theorem rule_53829ec33b70_19 (e : Evidence) :
    review check_53829ec33b70_19 e = outcome check_53829ec33b70_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_19.context = .yes ∧ e.party check_53829ec33b70_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_19.action = .yes ∧ qualification check_53829ec33b70_19 e = .yes :=
  review_iff check_53829ec33b70_19 e
example : tests check_53829ec33b70_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十五条（节选）　进入塞罕坝机械林场以及周边区域森林草原防火区的各种机动车辆应当按照规定交通线路通行，并按照规定安装防火装置，配备灭火器材，严防漏火、喷火和闸瓦脱落引起火灾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53829ec33b70_35 : Rule :=
  ⟨"进入塞罕坝机械林场以及周边区域森林草原防火区的各种机动车辆", "本分句依上下文确定的适用主体", "", "按照规定交通线路通行，并按照规定安装防火装置，配备灭火器材，严防漏火、喷火和闸瓦脱落引起火灾", .duty⟩
theorem rule_53829ec33b70_35 (e : Evidence) :
    review check_53829ec33b70_35 e = outcome check_53829ec33b70_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_35.context = .yes ∧ e.party check_53829ec33b70_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_35.action = .yes ∧ qualification check_53829ec33b70_35 e = .yes :=
  review_iff check_53829ec33b70_35 e
example : tests check_53829ec33b70_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第四十一条（节选）　全省各级工业和信息化、林业和草原、通信主管部门和电信业务经营者应当健全塞罕坝森林草原应急通信保障体系,支持塞罕坝机械林场建设防火专用通信网络,完善有线与无线相结合、基础电信网络与机动通信系统相配套的应急通信系统,提升移动通信技术,确保森林草原防火通信畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53829ec33b70_41 : Rule :=
  ⟨"全省各级工业和信息化、林业和草原、通信主管部门和电信业务经营者", "全省各级工业和信息化、林业和草原、通信主管部门和电信业务经营者", "", "健全塞罕坝森林草原应急通信保障体系,支持塞罕坝机械林场建设防火专用通信网络,完善有线与无线相结合、基础电信网络与机动通信系统相配套的应急通信系统,提升移动通信技术,确保森林草原防火通信畅通", .duty⟩
theorem rule_53829ec33b70_41 (e : Evidence) :
    review check_53829ec33b70_41 e = outcome check_53829ec33b70_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_41.context = .yes ∧ e.party check_53829ec33b70_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_41.action = .yes ∧ qualification check_53829ec33b70_41 e = .yes :=
  review_iff check_53829ec33b70_41 e
example : tests check_53829ec33b70_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第四十八条（节选）　在塞罕坝机械林场以及周边区域从事旅游服务的单位应当制定本单位森林草原防火安全制度,建立森林草原防火组织,确定本单位森林草原防火责任人和责任区,配备必要的防火设施、器材,经常性地开展安全教育和安全隐患排查,及时消除火灾隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53829ec33b70_48 : Rule :=
  ⟨"在塞罕坝机械林场以及周边区域从事旅游服务的单位", "在塞罕坝机械林场以及周边区域从事旅游服务的单位", "", "制定本单位森林草原防火安全制度,建立森林草原防火组织,确定本单位森林草原防火责任人和责任区,配备必要的防火设施、器材,经常性地开展安全教育和安全隐患排查,及时消除火灾隐患", .duty⟩
theorem rule_53829ec33b70_48 (e : Evidence) :
    review check_53829ec33b70_48 e = outcome check_53829ec33b70_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_48.context = .yes ∧ e.party check_53829ec33b70_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_48.action = .yes ∧ qualification check_53829ec33b70_48 e = .yes :=
  review_iff check_53829ec33b70_48 e
example : tests check_53829ec33b70_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五十三条（节选）　必要时,省人民政府森林草原防灭火指挥机构可以增调应急航空救援飞机等扑火装备以及物资,按照有关规定向省军区、武警河北省总队提出增援需求,支援火灾扑救工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53829ec33b70_53 : Rule :=
  ⟨"必要时,省人民政府森林草原防灭火指挥机构", "必要时,省人民政府森林草原防灭火指挥机构", "", "增调应急航空救援飞机等扑火装备以及物资,按照有关规定向省军区、武警河北省总队提出增援需求,支援火灾扑救工作", .choice⟩
theorem rule_53829ec33b70_53 (e : Evidence) :
    review check_53829ec33b70_53 e = outcome check_53829ec33b70_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_53.context = .yes ∧ e.party check_53829ec33b70_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_53.action = .yes ∧ qualification check_53829ec33b70_53 e = .yes :=
  review_iff check_53829ec33b70_53 e
example : tests check_53829ec33b70_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第三条（节选）　发展中医药事业应当遵循中医药理论和发展规律，坚持继承和创新相结合，保持和发挥中医药特色和优势，发挥中医药在治未病、重大疾病治疗、疾病康复中的重要作用，运用现代科学技术，促进中医药理论和实践的发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4b8ae194634_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药理论和发展规律，坚持继承和创新相结合，保持和发挥中医药特色和优势，发挥中医药在治未病、重大疾病治疗、疾病康复中的重要作用，运用现代科学技术，促进中医药理论和实践的发展", .duty⟩
theorem rule_d4b8ae194634_3 (e : Evidence) :
    review check_d4b8ae194634_3 e = outcome check_d4b8ae194634_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b8ae194634_3.context = .yes ∧ e.party check_d4b8ae194634_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b8ae194634_3.action = .yes ∧ qualification check_d4b8ae194634_3 e = .yes :=
  review_iff check_d4b8ae194634_3 e
example : tests check_d4b8ae194634_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第十一条（节选）　经考试取得医师资格的中医医师按照国家有关规定，经培训和考核合格后，在执业活动中可以采用与其专业相关的西医药技术方法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4b8ae194634_11 : Rule :=
  ⟨"经考试取得医师资格的中医医师按照国家有关规定，经培训和考核合格后，在执业活动中", "本分句依上下文确定的适用主体", "", "采用与其专业相关的西医药技术方法", .choice⟩
theorem rule_d4b8ae194634_11 (e : Evidence) :
    review check_d4b8ae194634_11 e = outcome check_d4b8ae194634_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b8ae194634_11.context = .yes ∧ e.party check_d4b8ae194634_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b8ae194634_11.action = .yes ∧ qualification check_d4b8ae194634_11 e = .yes :=
  review_iff check_d4b8ae194634_11 e
example : tests check_d4b8ae194634_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第二十九条（节选）　县级以上人民政府及其农业农村、科技、商务等部门应当加强农业科技园区和创新平台建设，保障对农业科技基础性、公益性研发的投入，推进生物种业、智慧农业、设施农业、循环农业、节水农业、农机装备、绿色农业投入品、农产品加工、仓储保鲜等领域技术创新，建设现代农业产业技术体系，推动农业农村创新驱动发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d090338a9f8_29 : Rule :=
  ⟨"县级以上人民政府及其农业农村、科技、商务等部门", "县级以上人民政府及其农业农村、科技、商务等部门", "", "加强农业科技园区和创新平台建设，保障对农业科技基础性、公益性研发的投入，推进生物种业、智慧农业、设施农业、循环农业、节水农业、农机装备、绿色农业投入品、农产品加工、仓储保鲜等领域技术创新，建设现代农业产业技术体系，推动农业农村创新驱动发展", .duty⟩
theorem rule_8d090338a9f8_29 (e : Evidence) :
    review check_8d090338a9f8_29 e = outcome check_8d090338a9f8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d090338a9f8_29.context = .yes ∧ e.party check_8d090338a9f8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d090338a9f8_29.action = .yes ∧ qualification check_8d090338a9f8_29 e = .yes :=
  review_iff check_8d090338a9f8_29 e
example : tests check_8d090338a9f8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第二十二条（节选）　审判机关、检察机关应当对食品药品安全民事公益诉讼案件实施惩罚性赔偿，落实食品药品安全监督工作制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d9f8ee866f8_22 : Rule :=
  ⟨"审判机关、检察机关", "审判机关、检察机关", "", "对食品药品安全民事公益诉讼案件实施惩罚性赔偿，落实食品药品安全监督工作制度", .duty⟩
theorem rule_8d9f8ee866f8_22 (e : Evidence) :
    review check_8d9f8ee866f8_22 e = outcome check_8d9f8ee866f8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d9f8ee866f8_22.context = .yes ∧ e.party check_8d9f8ee866f8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d9f8ee866f8_22.action = .yes ∧ qualification check_8d9f8ee866f8_22 e = .yes :=
  review_iff check_8d9f8ee866f8_22 e
example : tests check_8d9f8ee866f8_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第十三条（节选）　行政审批部门、承担行政审批的行业主管部门应当按照行政许可事项实施规范编制行政许可事项办事指南，向社会公开，并进行动态调整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf896130120c_13 : Rule :=
  ⟨"行政审批部门、承担行政审批的行业主管部门", "行政审批部门、承担行政审批的行业主管部门", "", "按照行政许可事项实施规范编制行政许可事项办事指南，向社会公开，并进行动态调整", .duty⟩
theorem rule_cf896130120c_13 (e : Evidence) :
    review check_cf896130120c_13 e = outcome check_cf896130120c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf896130120c_13.context = .yes ∧ e.party check_cf896130120c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf896130120c_13.action = .yes ∧ qualification check_cf896130120c_13 e = .yes :=
  review_iff check_cf896130120c_13 e
example : tests check_cf896130120c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第三十九条（节选）　省人民政府政务服务管理机构、行政审批部门、承担行政审批的行业主管部门应当优化完善预约办理、上门办理、错时延时办理等行政审批服务,为退役军人、老年人、残疾人、孕妇等提供优先办理、帮办代办服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf896130120c_39 : Rule :=
  ⟨"省人民政府政务服务管理机构、行政审批部门、承担行政审批的行业主管部门", "省人民政府政务服务管理机构、行政审批部门、承担行政审批的行业主管部门", "", "优化完善预约办理、上门办理、错时延时办理等行政审批服务,为退役军人、老年人、残疾人、孕妇等提供优先办理、帮办代办服务", .duty⟩
theorem rule_cf896130120c_39 (e : Evidence) :
    review check_cf896130120c_39 e = outcome check_cf896130120c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf896130120c_39.context = .yes ∧ e.party check_cf896130120c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf896130120c_39.action = .yes ∧ qualification check_cf896130120c_39 e = .yes :=
  review_iff check_cf896130120c_39 e
example : tests check_cf896130120c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第四十条（节选）　对关系国计民生的重点项目、重大工程和应对重大自然灾害、公共卫生等突发事件涉及的行政许可事项,省人民政府政务服务管理机构、行政审批部门、承担行政审批的行业主管部门应当开通绿色通道,通过一体化政务服务平台专栏、政务服务大厅专窗快速办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf896130120c_40 : Rule :=
  ⟨"对关系国计民生的重点项目、重大工程和应对重大自然灾害、公共卫生等突发事件涉及的行政许可事项,省人民政府政务服务管理机构、行政审批部门、承担行政审批的行业主管部门", "对关系国计民生的重点项目、重大工程和应对重大自然灾害、公共卫生等突发事件涉及的行政许可事项,省人民政府政务服务管理机构、行政审批部门、承担行政审批的行业主管部门", "", "开通绿色通道,通过一体化政务服务平台专栏、政务服务大厅专窗快速办理", .duty⟩
theorem rule_cf896130120c_40 (e : Evidence) :
    review check_cf896130120c_40 e = outcome check_cf896130120c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf896130120c_40.context = .yes ∧ e.party check_cf896130120c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf896130120c_40.action = .yes ∧ qualification check_cf896130120c_40 e = .yes :=
  review_iff check_cf896130120c_40 e
example : tests check_cf896130120c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第四十二条（节选）　按照方便办事的原则,上级行政审批部门、承担行政审批的行业主管部门可以通过下级行政审批部门、承担行政审批的行业主管部门和乡镇(街道)便民服务中心、村(社区)便民服务站,开展行政许可事项代收帮办、咨询引导等便民服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf896130120c_42 : Rule :=
  ⟨"按照方便办事的原则,上级行政审批部门、承担行政审批的行业主管部门", "按照方便办事的原则,上级行政审批部门、承担行政审批的行业主管部门", "", "通过下级行政审批部门、承担行政审批的行业主管部门和乡镇(街道)便民服务中心、村(社区)便民服务站,开展行政许可事项代收帮办、咨询引导等便民服务", .choice⟩
theorem rule_cf896130120c_42 (e : Evidence) :
    review check_cf896130120c_42 e = outcome check_cf896130120c_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf896130120c_42.context = .yes ∧ e.party check_cf896130120c_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf896130120c_42.action = .yes ∧ qualification check_cf896130120c_42 e = .yes :=
  review_iff check_cf896130120c_42 e
example : tests check_cf896130120c_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第五十七条（节选）　依申请办理的行政确认、行政裁决、行政给付、行政奖励、行政备案以及其他行政权力事项和公共教育、劳动就业、社会保险、医疗卫生、养老服务、社会服务、住房保障、文化体育、残疾人服务等领域依申请办理的公共服务事项的办理,可以参照本条例相关规定执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf896130120c_57 : Rule :=
  ⟨"依申请办理的行政确认、行政裁决、行政给付、行政奖励、行政备案以及其他行政权力事项和公共教育、劳动就业、社会保险、医疗卫生、养老服务、社会服务、住房保障、文化体育、残疾人服务等领域依申请办理的公共服务事项的办理,", "本分句依上下文确定的适用主体", "", "参照本条例相关规定执行", .choice⟩
theorem rule_cf896130120c_57 (e : Evidence) :
    review check_cf896130120c_57 e = outcome check_cf896130120c_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf896130120c_57.context = .yes ∧ e.party check_cf896130120c_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf896130120c_57.action = .yes ∧ qualification check_cf896130120c_57 e = .yes :=
  review_iff check_cf896130120c_57 e
example : tests check_cf896130120c_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第十三条（节选）　在举报人及其家庭成员因举报而人身安全受到威胁时，根据有关单位和举报人的请求，检察机关、公安机关应当采取措施给予保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d731baccf2d4_13 : Rule :=
  ⟨"在举报人及其家庭成员因举报而人身安全受到威胁时，根据有关单位和举报人的请求", "检察机关、公安机关", "", "采取措施给予保护", .duty⟩
theorem rule_d731baccf2d4_13 (e : Evidence) :
    review check_d731baccf2d4_13 e = outcome check_d731baccf2d4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d731baccf2d4_13.context = .yes ∧ e.party check_d731baccf2d4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d731baccf2d4_13.action = .yes ∧ qualification check_d731baccf2d4_13 e = .yes :=
  review_iff check_d731baccf2d4_13 e
example : tests check_d731baccf2d4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十七条（节选）　涉及国家秘密的信息化项目的规划、建设和管理，应当按照有关法律、行政法规关于保密的规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9b994ca9f88_47 : Rule :=
  ⟨"涉及国家秘密的信息化项目的规划、建设和管理，", "本分句依上下文确定的适用主体", "", "按照有关法律、行政法规关于保密的规定执行", .duty⟩
theorem rule_c9b994ca9f88_47 (e : Evidence) :
    review check_c9b994ca9f88_47 e = outcome check_c9b994ca9f88_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9b994ca9f88_47.context = .yes ∧ e.party check_c9b994ca9f88_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9b994ca9f88_47.action = .yes ∧ qualification check_c9b994ca9f88_47 e = .yes :=
  review_iff check_c9b994ca9f88_47 e
example : tests check_c9b994ca9f88_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第三十条（节选）　举办大型全民健身活动，承办者应当依法制定活动安全工作方案，保障活动安全，并按照相关规定到公安部门申请安全许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ddd2fef7141_30 : Rule :=
  ⟨"举办大型全民健身活动，承办者", "本分句依上下文确定的适用主体", "依法", "制定活动安全工作方案，保障活动安全，并按照相关规定到公安部门申请安全许可", .duty⟩
theorem rule_0ddd2fef7141_30 (e : Evidence) :
    review check_0ddd2fef7141_30 e = outcome check_0ddd2fef7141_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ddd2fef7141_30.context = .yes ∧ e.party check_0ddd2fef7141_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ddd2fef7141_30.action = .yes ∧ qualification check_0ddd2fef7141_30 e = .yes :=
  review_iff check_0ddd2fef7141_30 e
example : tests check_0ddd2fef7141_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第八条（节选）　辅警应当在公安机关人民警察的指挥和监督下履行职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4cb86695b0f_8 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "在公安机关人民警察的指挥和监督下履行职责", .duty⟩
theorem rule_b4cb86695b0f_8 (e : Evidence) :
    review check_b4cb86695b0f_8 e = outcome check_b4cb86695b0f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4cb86695b0f_8.context = .yes ∧ e.party check_b4cb86695b0f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4cb86695b0f_8.action = .yes ∧ qualification check_b4cb86695b0f_8 e = .yes :=
  review_iff check_b4cb86695b0f_8 e
example : tests check_b4cb86695b0f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第十二条（节选）　辅警不得单独执法或者以个人名义执法。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4cb86695b0f_12 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "单独执法或者以个人名义执法", .ban⟩
theorem rule_b4cb86695b0f_12 (e : Evidence) :
    review check_b4cb86695b0f_12 e = outcome check_b4cb86695b0f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4cb86695b0f_12.context = .yes ∧ e.party check_b4cb86695b0f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4cb86695b0f_12.action = .yes ∧ qualification check_b4cb86695b0f_12 e = .yes :=
  review_iff check_b4cb86695b0f_12 e
example : tests check_b4cb86695b0f_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第十九条（节选）　辅警招聘应当经过公告、报名、笔试、面试、体能测评、体检、考察、公示等程序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4cb86695b0f_19 : Rule :=
  ⟨"辅警招聘", "本分句依上下文确定的适用主体", "", "经过公告、报名、笔试、面试、体能测评、体检、考察、公示等程序", .duty⟩
theorem rule_b4cb86695b0f_19 (e : Evidence) :
    review check_b4cb86695b0f_19 e = outcome check_b4cb86695b0f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4cb86695b0f_19.context = .yes ∧ e.party check_b4cb86695b0f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4cb86695b0f_19.action = .yes ∧ qualification check_b4cb86695b0f_19 e = .yes :=
  review_iff check_b4cb86695b0f_19 e
example : tests check_b4cb86695b0f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第三十四条（节选）　辅警协助人民警察开展与执法有关辅助性工作时，应当按照国家有关规定进行全过程记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4cb86695b0f_34 : Rule :=
  ⟨"辅警协助人民警察开展与执法有关辅助性工作时，", "本分句依上下文确定的适用主体", "", "按照国家有关规定进行全过程记录", .duty⟩
theorem rule_b4cb86695b0f_34 (e : Evidence) :
    review check_b4cb86695b0f_34 e = outcome check_b4cb86695b0f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4cb86695b0f_34.context = .yes ∧ e.party check_b4cb86695b0f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4cb86695b0f_34.action = .yes ∧ qualification check_b4cb86695b0f_34 e = .yes :=
  review_iff check_b4cb86695b0f_34 e
example : tests check_b4cb86695b0f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第四十一条（节选）　辅警存在故意或者重大过失的，公安机关赔偿损失后，应当向其追偿，并依法予以处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4cb86695b0f_41 : Rule :=
  ⟨"辅警存在故意或者重大过失的，公安机关赔偿损失后，", "本分句依上下文确定的适用主体", "", "向其追偿，并依法予以处理", .duty⟩
theorem rule_b4cb86695b0f_41 (e : Evidence) :
    review check_b4cb86695b0f_41 e = outcome check_b4cb86695b0f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4cb86695b0f_41.context = .yes ∧ e.party check_b4cb86695b0f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4cb86695b0f_41.action = .yes ∧ qualification check_b4cb86695b0f_41 e = .yes :=
  review_iff check_b4cb86695b0f_41 e
example : tests check_b4cb86695b0f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第七条（节选）　农民合作社的成员中，农民至少应当占成员总数的百分之八十。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93c79d4d222c_7 : Rule :=
  ⟨"农民合作社的成员中，农民至少", "本分句依上下文确定的适用主体", "", "占成员总数的百分之八十", .duty⟩
theorem rule_93c79d4d222c_7 (e : Evidence) :
    review check_93c79d4d222c_7 e = outcome check_93c79d4d222c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_93c79d4d222c_7.context = .yes ∧ e.party check_93c79d4d222c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93c79d4d222c_7.action = .yes ∧ qualification check_93c79d4d222c_7 e = .yes :=
  review_iff check_93c79d4d222c_7 e
example : tests check_93c79d4d222c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第三条（节选）　村民委员会、居民委员会应当予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91cccdceef71_3 : Rule :=
  ⟨"村民委员会、居民委员会", "村民委员会、居民委员会", "", "予以协助", .duty⟩
theorem rule_91cccdceef71_3 (e : Evidence) :
    review check_91cccdceef71_3 e = outcome check_91cccdceef71_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cccdceef71_3.context = .yes ∧ e.party check_91cccdceef71_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cccdceef71_3.action = .yes ∧ qualification check_91cccdceef71_3 e = .yes :=
  review_iff check_91cccdceef71_3 e
example : tests check_91cccdceef71_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十八条（节选）　协检人员应当经所在地农业农村主管部门培训考核合格，并取得上岗证件，履行协检工作职责，对协检行为负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91cccdceef71_28 : Rule :=
  ⟨"协检人员", "协检人员", "", "经所在地农业农村主管部门培训考核合格，并取得上岗证件，履行协检工作职责，对协检行为负责", .duty⟩
theorem rule_91cccdceef71_28 (e : Evidence) :
    review check_91cccdceef71_28 e = outcome check_91cccdceef71_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cccdceef71_28.context = .yes ∧ e.party check_91cccdceef71_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cccdceef71_28.action = .yes ∧ qualification check_91cccdceef71_28 e = .yes :=
  review_iff check_91cccdceef71_28 e
example : tests check_91cccdceef71_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第三十三条（节选）　委托无害化处理场所处理的，可以设置集中暂存点。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91cccdceef71_33 : Rule :=
  ⟨"委托无害化处理场所处理的，", "本分句依上下文确定的适用主体", "", "设置集中暂存点", .choice⟩
theorem rule_91cccdceef71_33 (e : Evidence) :
    review check_91cccdceef71_33 e = outcome check_91cccdceef71_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cccdceef71_33.context = .yes ∧ e.party check_91cccdceef71_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cccdceef71_33.action = .yes ∧ qualification check_91cccdceef71_33 e = .yes :=
  review_iff check_91cccdceef71_33 e
example : tests check_91cccdceef71_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第三十九条（节选）　执业兽医从事动物诊疗等经营活动的，应当向所在地县级人民政府农业农村主管部门备案，按照国家有关规定从事动物诊疗等活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91cccdceef71_39 : Rule :=
  ⟨"执业兽医从事动物诊疗等经营活动的，", "本分句依上下文确定的适用主体", "", "向所在地县级人民政府农业农村主管部门备案，按照国家有关规定从事动物诊疗等活动", .duty⟩
theorem rule_91cccdceef71_39 (e : Evidence) :
    review check_91cccdceef71_39 e = outcome check_91cccdceef71_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_91cccdceef71_39.context = .yes ∧ e.party check_91cccdceef71_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91cccdceef71_39.action = .yes ∧ qualification check_91cccdceef71_39 e = .yes :=
  review_iff check_91cccdceef71_39 e
example : tests check_91cccdceef71_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第三条（节选）　医疗纠纷预防和处理应当遵循属地负责、预防为主、公平公正、及时便民、依法处理的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe38963de0b1_3 : Rule :=
  ⟨"医疗纠纷预防和处理", "医疗纠纷预防和处理", "", "遵循属地负责、预防为主、公平公正、及时便民、依法处理的原则", .duty⟩
theorem rule_fe38963de0b1_3 (e : Evidence) :
    review check_fe38963de0b1_3 e = outcome check_fe38963de0b1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe38963de0b1_3.context = .yes ∧ e.party check_fe38963de0b1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe38963de0b1_3.action = .yes ∧ qualification check_fe38963de0b1_3 e = .yes :=
  review_iff check_fe38963de0b1_3 e
example : tests check_fe38963de0b1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第十五条（节选）　采用医疗新技术的，应当开展技术评估和伦理审查，确保安全有效、符合伦理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe38963de0b1_15 : Rule :=
  ⟨"采用医疗新技术的，", "本分句依上下文确定的适用主体", "", "开展技术评估和伦理审查，确保安全有效、符合伦理", .duty⟩
theorem rule_fe38963de0b1_15 (e : Evidence) :
    review check_fe38963de0b1_15 e = outcome check_fe38963de0b1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe38963de0b1_15.context = .yes ∧ e.party check_fe38963de0b1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe38963de0b1_15.action = .yes ∧ qualification check_fe38963de0b1_15 e = .yes :=
  review_iff check_fe38963de0b1_15 e
example : tests check_fe38963de0b1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第十七条（节选）　复制病历资料时，应当有患者或者其近亲属在场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe38963de0b1_17 : Rule :=
  ⟨"复制病历资料时，", "本分句依上下文确定的适用主体", "", "有患者或者其近亲属在场", .duty⟩
theorem rule_fe38963de0b1_17 (e : Evidence) :
    review check_fe38963de0b1_17 e = outcome check_fe38963de0b1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe38963de0b1_17.context = .yes ∧ e.party check_fe38963de0b1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe38963de0b1_17.action = .yes ∧ qualification check_fe38963de0b1_17 e = .yes :=
  review_iff check_fe38963de0b1_17 e
example : tests check_fe38963de0b1_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第二十六条（节选）　患者死亡，医患双方对死因有异议的，应当在患者死亡四十八小时内进行尸检；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe38963de0b1_26 : Rule :=
  ⟨"患者死亡，医患双方对死因有异议的，", "本分句依上下文确定的适用主体", "", "在患者死亡四十八小时内进行尸检", .duty⟩
theorem rule_fe38963de0b1_26 (e : Evidence) :
    review check_fe38963de0b1_26 e = outcome check_fe38963de0b1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe38963de0b1_26.context = .yes ∧ e.party check_fe38963de0b1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe38963de0b1_26.action = .yes ∧ qualification check_fe38963de0b1_26 e = .yes :=
  review_iff check_fe38963de0b1_26 e
example : tests check_fe38963de0b1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第三十八条（节选）　专家库应当包含医学、法学、法医学等领域的专家。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe38963de0b1_38 : Rule :=
  ⟨"专家库", "本分句依上下文确定的适用主体", "", "包含医学、法学、法医学等领域的专家", .duty⟩
theorem rule_fe38963de0b1_38 (e : Evidence) :
    review check_fe38963de0b1_38 e = outcome check_fe38963de0b1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe38963de0b1_38.context = .yes ∧ e.party check_fe38963de0b1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe38963de0b1_38.action = .yes ∧ qualification check_fe38963de0b1_38 e = .yes :=
  review_iff check_fe38963de0b1_38 e
example : tests check_fe38963de0b1_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第二十七条（节选）　当事人是无民事行为能力人、限制民事行为能力人，或者因受到强制、威吓等原因无法申请人身安全保护令的，其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构可以代为申请。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5afa12e380ba_27 : Rule :=
  ⟨"当事人是无民事行为能力人、限制民事行为能力人，或者因受到强制、威吓等原因无法申请人身安全保护令的", "其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构", "", "代为申请", .choice⟩
theorem rule_5afa12e380ba_27 (e : Evidence) :
    review check_5afa12e380ba_27 e = outcome check_5afa12e380ba_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5afa12e380ba_27.context = .yes ∧ e.party check_5afa12e380ba_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5afa12e380ba_27.action = .yes ∧ qualification check_5afa12e380ba_27 e = .yes :=
  review_iff check_5afa12e380ba_27 e
example : tests check_5afa12e380ba_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第十一条（节选）　省哲学社会科学工作主管部门、社科联以及哲学社会科学机构应当围绕哲学社会科学领域重大学术理论、经济社会发展重大问题，设立研究课题并予以资助，鼓励和支持开展跨部门跨区域跨学科合作研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6ceb3512dff_11 : Rule :=
  ⟨"省哲学社会科学工作主管部门、社科联以及哲学社会科学机构", "省哲学社会科学工作主管部门、社科联以及哲学社会科学机构", "", "围绕哲学社会科学领域重大学术理论、经济社会发展重大问题，设立研究课题并予以资助，鼓励和支持开展跨部门跨区域跨学科合作研究", .duty⟩
theorem rule_c6ceb3512dff_11 (e : Evidence) :
    review check_c6ceb3512dff_11 e = outcome check_c6ceb3512dff_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6ceb3512dff_11.context = .yes ∧ e.party check_c6ceb3512dff_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6ceb3512dff_11.action = .yes ∧ qualification check_c6ceb3512dff_11 e = .yes :=
  review_iff check_c6ceb3512dff_11 e
example : tests check_c6ceb3512dff_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和个人，应当采取措施，防止或者减少固体废物对环境的污染，对所造成的环境污染依法承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9283ed4b6456_5 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位和个人，", "本分句依上下文确定的适用主体", "", "采取措施，防止或者减少固体废物对环境的污染，对所造成的环境污染依法承担责任", .duty⟩
theorem rule_9283ed4b6456_5 (e : Evidence) :
    review check_9283ed4b6456_5 e = outcome check_9283ed4b6456_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_5.context = .yes ∧ e.party check_9283ed4b6456_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_5.action = .yes ∧ qualification check_9283ed4b6456_5 e = .yes :=
  review_iff check_9283ed4b6456_5 e
example : tests check_9283ed4b6456_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第四十七条（节选）　省人民政府应当组织发展改革、生态环境等有关部门编制危险废物集中处置设施、场所的建设规划，科学评估危险废物处置需求，合理布局危险废物集中处置设施、场所，确保本行政区域的危险废物得到妥善处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9283ed4b6456_47 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "组织发展改革、生态环境等有关部门编制危险废物集中处置设施、场所的建设规划，科学评估危险废物处置需求，合理布局危险废物集中处置设施、场所，确保本行政区域的危险废物得到妥善处置", .duty⟩
theorem rule_9283ed4b6456_47 (e : Evidence) :
    review check_9283ed4b6456_47 e = outcome check_9283ed4b6456_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_47.context = .yes ∧ e.party check_9283ed4b6456_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_47.action = .yes ∧ qualification check_9283ed4b6456_47 e = .yes :=
  review_iff check_9283ed4b6456_47 e
example : tests check_9283ed4b6456_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十条（节选）　产生危险废物的单位，应当按照国家有关规定和环境保护标准要求贮存、利用、处置危险废物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9283ed4b6456_50 : Rule :=
  ⟨"产生危险废物的单位，", "本分句依上下文确定的适用主体", "", "按照国家有关规定和环境保护标准要求贮存、利用、处置危险废物", .duty⟩
theorem rule_9283ed4b6456_50 (e : Evidence) :
    review check_9283ed4b6456_50 e = outcome check_9283ed4b6456_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_50.context = .yes ∧ e.party check_9283ed4b6456_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_50.action = .yes ∧ qualification check_9283ed4b6456_50 e = .yes :=
  review_iff check_9283ed4b6456_50 e
example : tests check_9283ed4b6456_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十四条（节选）　产生、收集、贮存、运输、利用、处置危险废物的单位，应当依法制定意外事故的防范措施和应急预案，并向所在地生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9283ed4b6456_54 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置危险废物的单位，", "本分句依上下文确定的适用主体", "依法", "制定意外事故的防范措施和应急预案，并向所在地生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门备案", .duty⟩
theorem rule_9283ed4b6456_54 (e : Evidence) :
    review check_9283ed4b6456_54 e = outcome check_9283ed4b6456_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_54.context = .yes ∧ e.party check_9283ed4b6456_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_54.action = .yes ∧ qualification check_9283ed4b6456_54 e = .yes :=
  review_iff check_9283ed4b6456_54 e
example : tests check_9283ed4b6456_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十六条（节选）　医疗卫生机构应当依法分类收集本单位产生的医疗废物，按照类别分置于防渗漏、防锐器穿透的专用包装物或者密闭的容器内，按照就近集中处置的原则交由医疗废物集中处置单位处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9283ed4b6456_56 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "依法", "分类收集本单位产生的医疗废物，按照类别分置于防渗漏、防锐器穿透的专用包装物或者密闭的容器内，按照就近集中处置的原则交由医疗废物集中处置单位处置", .duty⟩
theorem rule_9283ed4b6456_56 (e : Evidence) :
    review check_9283ed4b6456_56 e = outcome check_9283ed4b6456_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_56.context = .yes ∧ e.party check_9283ed4b6456_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_56.action = .yes ∧ qualification check_9283ed4b6456_56 e = .yes :=
  review_iff check_9283ed4b6456_56 e
example : tests check_9283ed4b6456_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十八条（节选）　县级以上人民政府及其有关部门在编制国土空间规划和相关专项规划时，应当统筹生活垃圾、建筑垃圾、危险废物等固体废物转运、集中处置等设施建设需求，保障转运、集中处置等设施用地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9283ed4b6456_58 : Rule :=
  ⟨"县级以上人民政府及其有关部门在编制国土空间规划和相关专项规划时，", "本分句依上下文确定的适用主体", "", "统筹生活垃圾、建筑垃圾、危险废物等固体废物转运、集中处置等设施建设需求，保障转运、集中处置等设施用地", .duty⟩
theorem rule_9283ed4b6456_58 (e : Evidence) :
    review check_9283ed4b6456_58 e = outcome check_9283ed4b6456_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_58.context = .yes ∧ e.party check_9283ed4b6456_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_58.action = .yes ∧ qualification check_9283ed4b6456_58 e = .yes :=
  review_iff check_9283ed4b6456_58 e
example : tests check_9283ed4b6456_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十九条（节选）　使用资金应当加强绩效管理和审计监督，确保资金使用效益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9283ed4b6456_59 : Rule :=
  ⟨"使用资金", "使用资金", "", "加强绩效管理和审计监督，确保资金使用效益", .duty⟩
theorem rule_9283ed4b6456_59 (e : Evidence) :
    review check_9283ed4b6456_59 e = outcome check_9283ed4b6456_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_59.context = .yes ∧ e.party check_9283ed4b6456_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_59.action = .yes ∧ qualification check_9283ed4b6456_59 e = .yes :=
  review_iff check_9283ed4b6456_59 e
example : tests check_9283ed4b6456_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第三条（节选）　土地管理应当严格执行十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持科学规划、严格管理，节约集约用地，严格控制建设用地总量，实行土地用途管制和国有土地有偿使用制度，维护土地所有权人和使用权人的合法权益；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee9f3207d4c1_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "严格执行十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持科学规划、严格管理，节约集约用地，严格控制建设用地总量，实行土地用途管制和国有土地有偿使用制度，维护土地所有权人和使用权人的合法权益", .duty⟩
theorem rule_ee9f3207d4c1_3 (e : Evidence) :
    review check_ee9f3207d4c1_3 e = outcome check_ee9f3207d4c1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee9f3207d4c1_3.context = .yes ∧ e.party check_ee9f3207d4c1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee9f3207d4c1_3.action = .yes ∧ qualification check_ee9f3207d4c1_3 e = .yes :=
  review_iff check_ee9f3207d4c1_3 e
example : tests check_ee9f3207d4c1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第十八条（节选）　设区的市、县（市）人民政府应当统筹落实年度补充耕地任务，确保因建设占用的耕地得到数量和质量相当的补充。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee9f3207d4c1_18 : Rule :=
  ⟨"设区的市、县（市）人民政府", "设区的市、县（市）人民政府", "", "统筹落实年度补充耕地任务，确保因建设占用的耕地得到数量和质量相当的补充", .duty⟩
theorem rule_ee9f3207d4c1_18 (e : Evidence) :
    review check_ee9f3207d4c1_18 e = outcome check_ee9f3207d4c1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee9f3207d4c1_18.context = .yes ∧ e.party check_ee9f3207d4c1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee9f3207d4c1_18.action = .yes ∧ qualification check_ee9f3207d4c1_18 e = .yes :=
  review_iff check_ee9f3207d4c1_18 e
example : tests check_ee9f3207d4c1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第二十条（节选）　永久基本农田划定后，任何单位或者个人不得擅自占用或者改变其用途。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee9f3207d4c1_20 : Rule :=
  ⟨"永久基本农田划定后", "任何单位或者个人", "擅自", "占用或者改变其用途", .ban⟩
theorem rule_ee9f3207d4c1_20 (e : Evidence) :
    review check_ee9f3207d4c1_20 e = outcome check_ee9f3207d4c1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee9f3207d4c1_20.context = .yes ∧ e.party check_ee9f3207d4c1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee9f3207d4c1_20.action = .yes ∧ qualification check_ee9f3207d4c1_20 e = .yes :=
  review_iff check_ee9f3207d4c1_20 e
example : tests check_ee9f3207d4c1_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第二十八条（节选）　从事畜禽规模化养殖的单位和个人，应当按照国家有关规定收集、贮存、利用或者处置养殖过程中产生的畜禽粪便、污水、沼渣、沼液。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81c1a6dd6b79_28 : Rule :=
  ⟨"从事畜禽规模化养殖的单位和个人，", "本分句依上下文确定的适用主体", "", "按照国家有关规定收集、贮存、利用或者处置养殖过程中产生的畜禽粪便、污水、沼渣、沼液", .duty⟩
theorem rule_81c1a6dd6b79_28 (e : Evidence) :
    review check_81c1a6dd6b79_28 e = outcome check_81c1a6dd6b79_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1a6dd6b79_28.context = .yes ∧ e.party check_81c1a6dd6b79_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1a6dd6b79_28.action = .yes ∧ qualification check_81c1a6dd6b79_28 e = .yes :=
  review_iff check_81c1a6dd6b79_28 e
example : tests check_81c1a6dd6b79_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当指导农业生产经营者合理施用农药、化肥等农业投入品，科学处置农用薄膜、农药和化肥包装物等农业生产废弃物；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_128de23a49b2_30 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "指导农业生产经营者合理施用农药、化肥等农业投入品，科学处置农用薄膜、农药和化肥包装物等农业生产废弃物", .duty⟩
theorem rule_128de23a49b2_30 (e : Evidence) :
    review check_128de23a49b2_30 e = outcome check_128de23a49b2_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_128de23a49b2_30.context = .yes ∧ e.party check_128de23a49b2_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_128de23a49b2_30.action = .yes ∧ qualification check_128de23a49b2_30 e = .yes :=
  review_iff check_128de23a49b2_30 e
example : tests check_128de23a49b2_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第三十条（节选）　铁路建设单位、勘察单位、施工单位和工程监理单位以及地方铁路运输企业应当建立健全劳动安全教育培训制度，加强对从业人员的安全生产教育培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f664a7cd69b_30 : Rule :=
  ⟨"铁路建设单位、勘察单位、施工单位和工程监理单位以及地方铁路运输企业", "铁路建设单位、勘察单位、施工单位和工程监理单位以及地方铁路运输企业", "", "建立健全劳动安全教育培训制度，加强对从业人员的安全生产教育培训", .duty⟩
theorem rule_7f664a7cd69b_30 (e : Evidence) :
    review check_7f664a7cd69b_30 e = outcome check_7f664a7cd69b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f664a7cd69b_30.context = .yes ∧ e.party check_7f664a7cd69b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f664a7cd69b_30.action = .yes ∧ qualification check_7f664a7cd69b_30 e = .yes :=
  review_iff check_7f664a7cd69b_30 e
example : tests check_7f664a7cd69b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第四十六条（节选）　探矿权人被吊销勘查许可证的，自勘查许可证被吊销之日起六个月内，不得再申请探矿权。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edd9a7f1d50c_46 : Rule :=
  ⟨"探矿权人被吊销勘查许可证的，自勘查许可证被吊销之日起六个月内，", "本分句依上下文确定的适用主体", "", "再申请探矿权", .ban⟩
theorem rule_edd9a7f1d50c_46 (e : Evidence) :
    review check_edd9a7f1d50c_46 e = outcome check_edd9a7f1d50c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_edd9a7f1d50c_46.context = .yes ∧ e.party check_edd9a7f1d50c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edd9a7f1d50c_46.action = .yes ∧ qualification check_edd9a7f1d50c_46 e = .yes :=
  review_iff check_edd9a7f1d50c_46 e
example : tests check_edd9a7f1d50c_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十七条（节选）　规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护以及防灾减灾等内容，应当作为城市总体规划、镇总体规划的强制性内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0713ee63705a_17 : Rule :=
  ⟨"规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护以及防灾减灾等内容，", "本分句依上下文确定的适用主体", "", "作为城市总体规划、镇总体规划的强制性内容", .duty⟩
theorem rule_0713ee63705a_17 (e : Evidence) :
    review check_0713ee63705a_17 e = outcome check_0713ee63705a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0713ee63705a_17.context = .yes ∧ e.party check_0713ee63705a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0713ee63705a_17.action = .yes ∧ qualification check_0713ee63705a_17 e = .yes :=
  review_iff check_0713ee63705a_17 e
example : tests check_0713ee63705a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第二十一条（节选）　城市地下管线工程施工，建设单位应当按规定向有关部门办理工程质量安全监督和施工许可手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18369956bb4f_21 : Rule :=
  ⟨"城市地下管线工程施工", "建设单位", "", "按规定向有关部门办理工程质量安全监督和施工许可手续", .duty⟩
theorem rule_18369956bb4f_21 (e : Evidence) :
    review check_18369956bb4f_21 e = outcome check_18369956bb4f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_18369956bb4f_21.context = .yes ∧ e.party check_18369956bb4f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18369956bb4f_21.action = .yes ∧ qualification check_18369956bb4f_21 e = .yes :=
  review_iff check_18369956bb4f_21 e
example : tests check_18369956bb4f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十八条（节选）　公安机关在办理治安、交通事故等案件中，对符合和解、调解条件的，可以协调当事人和解、调解；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8c1c5396bf2_18 : Rule :=
  ⟨"公安机关在办理治安、交通事故等案件中，对符合和解、调解条件的，", "本分句依上下文确定的适用主体", "", "协调当事人和解、调解", .choice⟩
theorem rule_e8c1c5396bf2_18 (e : Evidence) :
    review check_e8c1c5396bf2_18 e = outcome check_e8c1c5396bf2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8c1c5396bf2_18.context = .yes ∧ e.party check_e8c1c5396bf2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8c1c5396bf2_18.action = .yes ∧ qualification check_e8c1c5396bf2_18 e = .yes :=
  review_iff check_e8c1c5396bf2_18 e
example : tests check_e8c1c5396bf2_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十二条（节选）　当事人之间的婚姻家庭、财产权益、邻里关系等民商事纠纷，可以向人民调解委员会等调解组织申请调解；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8c1c5396bf2_32 : Rule :=
  ⟨"当事人之间的婚姻家庭、财产权益、邻里关系等民商事纠纷，", "本分句依上下文确定的适用主体", "", "向人民调解委员会等调解组织申请调解", .choice⟩
theorem rule_e8c1c5396bf2_32 (e : Evidence) :
    review check_e8c1c5396bf2_32 e = outcome check_e8c1c5396bf2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8c1c5396bf2_32.context = .yes ∧ e.party check_e8c1c5396bf2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8c1c5396bf2_32.action = .yes ∧ qualification check_e8c1c5396bf2_32 e = .yes :=
  review_iff check_e8c1c5396bf2_32 e
example : tests check_e8c1c5396bf2_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第二十三条（节选）　煤炭使用单位应当采用先进洁净煤技术，提高煤炭利用效率，降低大气污染物排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72943cdb3206_23 : Rule :=
  ⟨"煤炭使用单位", "煤炭使用单位", "", "采用先进洁净煤技术，提高煤炭利用效率，降低大气污染物排放", .duty⟩
theorem rule_72943cdb3206_23 (e : Evidence) :
    review check_72943cdb3206_23 e = outcome check_72943cdb3206_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_72943cdb3206_23.context = .yes ∧ e.party check_72943cdb3206_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72943cdb3206_23.action = .yes ∧ qualification check_72943cdb3206_23 e = .yes :=
  review_iff check_72943cdb3206_23 e
example : tests check_72943cdb3206_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第二十四条（节选）　公安机关对人身、财产安全需要保护的见义勇为行为人及其亲属，应当依法采取保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98777e5c8912_24 : Rule :=
  ⟨"公安机关对人身、财产安全需要保护的见义勇为行为人及其亲属，", "本分句依上下文确定的适用主体", "依法", "采取保护措施", .duty⟩
theorem rule_98777e5c8912_24 (e : Evidence) :
    review check_98777e5c8912_24 e = outcome check_98777e5c8912_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_98777e5c8912_24.context = .yes ∧ e.party check_98777e5c8912_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98777e5c8912_24.action = .yes ∧ qualification check_98777e5c8912_24 e = .yes :=
  review_iff check_98777e5c8912_24 e
example : tests check_98777e5c8912_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第二十七条（节选）　特殊教育学校应当具备适应残疾少年儿童学习、康复、生活特点的场所和设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e731cc5329d4_27 : Rule :=
  ⟨"特殊教育学校", "特殊教育学校", "", "具备适应残疾少年儿童学习、康复、生活特点的场所和设施", .duty⟩
theorem rule_e731cc5329d4_27 (e : Evidence) :
    review check_e731cc5329d4_27 e = outcome check_e731cc5329d4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e731cc5329d4_27.context = .yes ∧ e.party check_e731cc5329d4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e731cc5329d4_27.action = .yes ∧ qualification check_e731cc5329d4_27 e = .yes :=
  review_iff check_e731cc5329d4_27 e
example : tests check_e731cc5329d4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十三条（节选）　发生学校安全事故后，学生、学生家长或者监护人及其他有关人员应当配合学校和有关部门依法进行调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e731cc5329d4_63 : Rule :=
  ⟨"发生学校安全事故后", "学生、学生家长或者监护人及其他有关人员", "", "配合学校和有关部门依法进行调查处理", .duty⟩
theorem rule_e731cc5329d4_63 (e : Evidence) :
    review check_e731cc5329d4_63 e = outcome check_e731cc5329d4_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_e731cc5329d4_63.context = .yes ∧ e.party check_e731cc5329d4_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e731cc5329d4_63.action = .yes ∧ qualification check_e731cc5329d4_63 e = .yes :=
  review_iff check_e731cc5329d4_63 e
example : tests check_e731cc5329d4_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第十三条（节选）　生产经营单位应当具备法律、法规和国家标准、行业标准规定的安全生产条件；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16c5d607e5bb_13 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "具备法律、法规和国家标准、行业标准规定的安全生产条件", .duty⟩
theorem rule_16c5d607e5bb_13 (e : Evidence) :
    review check_16c5d607e5bb_13 e = outcome check_16c5d607e5bb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_13.context = .yes ∧ e.party check_16c5d607e5bb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_13.action = .yes ∧ qualification check_16c5d607e5bb_13 e = .yes :=
  review_iff check_16c5d607e5bb_13 e
example : tests check_16c5d607e5bb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第二十五条（节选）　培训考核结果应当由生产经营单位负责考核的人员和从业人员本人签名。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16c5d607e5bb_25 : Rule :=
  ⟨"培训考核结果", "培训考核结果", "", "由生产经营单位负责考核的人员和从业人员本人签名", .duty⟩
theorem rule_16c5d607e5bb_25 (e : Evidence) :
    review check_16c5d607e5bb_25 e = outcome check_16c5d607e5bb_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_25.context = .yes ∧ e.party check_16c5d607e5bb_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_25.action = .yes ∧ qualification check_16c5d607e5bb_25 e = .yes :=
  review_iff check_16c5d607e5bb_25 e
example : tests check_16c5d607e5bb_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第三十一条（节选）　任何单位和个人不得为未取得安全生产许可证或者其他安全生产行政许可而非法从事该项生产经营活动的生产经营单位提供原辅材料、生产经营场所、运输、保管、仓储等条件。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16c5d607e5bb_31 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "为未取得安全生产许可证或者其他安全生产行政许可而非法从事该项生产经营活动的生产经营单位提供原辅材料、生产经营场所、运输、保管、仓储等条件", .ban⟩
theorem rule_16c5d607e5bb_31 (e : Evidence) :
    review check_16c5d607e5bb_31 e = outcome check_16c5d607e5bb_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_31.context = .yes ∧ e.party check_16c5d607e5bb_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_31.action = .yes ∧ qualification check_16c5d607e5bb_31 e = .yes :=
  review_iff check_16c5d607e5bb_31 e
example : tests check_16c5d607e5bb_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第三十五条（节选）　从业人员在一百人以上的矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，以及从业人员在三百人以上的其他生产经营单位，应当设置安全总监。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16c5d607e5bb_35 : Rule :=
  ⟨"从业人员在一百人以上的矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，以及从业人员在三百人以上的其他生产经营单位，", "本分句依上下文确定的适用主体", "", "设置安全总监", .duty⟩
theorem rule_16c5d607e5bb_35 (e : Evidence) :
    review check_16c5d607e5bb_35 e = outcome check_16c5d607e5bb_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_35.context = .yes ∧ e.party check_16c5d607e5bb_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_35.action = .yes ∧ qualification check_16c5d607e5bb_35 e = .yes :=
  review_iff check_16c5d607e5bb_35 e
example : tests check_16c5d607e5bb_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第三十九条（节选）　保险机构开展事故预防服务时，投保的生产经营单位应当主动配合，并依据保险机构提出的意见，积极规范整改，提升安全生产保障能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16c5d607e5bb_39 : Rule :=
  ⟨"保险机构开展事故预防服务时", "投保的生产经营单位", "", "主动配合，并依据保险机构提出的意见，积极规范整改，提升安全生产保障能力", .duty⟩
theorem rule_16c5d607e5bb_39 (e : Evidence) :
    review check_16c5d607e5bb_39 e = outcome check_16c5d607e5bb_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_39.context = .yes ∧ e.party check_16c5d607e5bb_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_39.action = .yes ∧ qualification check_16c5d607e5bb_39 e = .yes :=
  review_iff check_16c5d607e5bb_39 e
example : tests check_16c5d607e5bb_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第四十八条（节选）　学校、幼儿园、科研院所、医疗机构、养老机构不得出租房屋、场地用于危险物品的生产、经营、储存、装卸活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16c5d607e5bb_48 : Rule :=
  ⟨"学校、幼儿园、科研院所、医疗机构、养老机构", "学校、幼儿园、科研院所、医疗机构、养老机构", "", "出租房屋、场地用于危险物品的生产、经营、储存、装卸活动", .ban⟩
theorem rule_16c5d607e5bb_48 (e : Evidence) :
    review check_16c5d607e5bb_48 e = outcome check_16c5d607e5bb_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_48.context = .yes ∧ e.party check_16c5d607e5bb_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_48.action = .yes ∧ qualification check_16c5d607e5bb_48 e = .yes :=
  review_iff check_16c5d607e5bb_48 e
example : tests check_16c5d607e5bb_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第六十九条（节选）　负有安全生产监督管理职责的部门依法对存在重大事故隐患的生产经营单位作出停产停业、停止施工、停止使用相关设施或者设备的决定，生产经营单位应当依法执行，及时消除事故隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16c5d607e5bb_69 : Rule :=
  ⟨"负有安全生产监督管理职责的部门依法对存在重大事故隐患的生产经营单位作出停产停业、停止施工、停止使用相关设施或者设备的决定", "生产经营单位", "依法", "执行，及时消除事故隐患", .duty⟩
theorem rule_16c5d607e5bb_69 (e : Evidence) :
    review check_16c5d607e5bb_69 e = outcome check_16c5d607e5bb_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_69.context = .yes ∧ e.party check_16c5d607e5bb_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_69.action = .yes ∧ qualification check_16c5d607e5bb_69 e = .yes :=
  review_iff check_16c5d607e5bb_69 e
example : tests check_16c5d607e5bb_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规和规章，践行社会主义核心价值观，弘扬中华文化，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_111af4b3a8ea_5 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所和信教公民", "宗教团体、宗教院校、宗教活动场所和信教公民", "", "遵守宪法、法律、法规和规章，践行社会主义核心价值观，弘扬中华文化，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_111af4b3a8ea_5 (e : Evidence) :
    review check_111af4b3a8ea_5 e = outcome check_111af4b3a8ea_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_111af4b3a8ea_5.context = .yes ∧ e.party check_111af4b3a8ea_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_111af4b3a8ea_5.action = .yes ∧ qualification check_111af4b3a8ea_5 e = .yes :=
  review_iff check_111af4b3a8ea_5 e
example : tests check_111af4b3a8ea_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第五条（节选）　多民族居住地区，居民委员会中应当有人数较少的民族的成员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2f8cfbacd3c_5 : Rule :=
  ⟨"多民族居住地区，居民委员会中", "本分句依上下文确定的适用主体", "", "有人数较少的民族的成员", .duty⟩
theorem rule_a2f8cfbacd3c_5 (e : Evidence) :
    review check_a2f8cfbacd3c_5 e = outcome check_a2f8cfbacd3c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2f8cfbacd3c_5.context = .yes ∧ e.party check_a2f8cfbacd3c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2f8cfbacd3c_5.action = .yes ∧ qualification check_a2f8cfbacd3c_5 e = .yes :=
  review_iff check_a2f8cfbacd3c_5 e
example : tests check_a2f8cfbacd3c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第十六条（节选）　工会应当帮助、指导职工与用人单位签订劳动合同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3679e52960b_16 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "帮助、指导职工与用人单位签订劳动合同", .duty⟩
theorem rule_a3679e52960b_16 (e : Evidence) :
    review check_a3679e52960b_16 e = outcome check_a3679e52960b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3679e52960b_16.context = .yes ∧ e.party check_a3679e52960b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3679e52960b_16.action = .yes ∧ qualification check_a3679e52960b_16 e = .yes :=
  review_iff check_a3679e52960b_16 e
example : tests check_a3679e52960b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第十九条（节选）　公安机关、人民检察院、人民法院办理未成年人犯罪的案件，应当根据需要建立专门的预审组、起诉组、少年法庭，并依法采取适合未成年人身心特点的方式、方法进行讯问、起诉和审理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49adac10ca29_19 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人犯罪的案件，", "本分句依上下文确定的适用主体", "", "根据需要建立专门的预审组、起诉组、少年法庭，并依法采取适合未成年人身心特点的方式、方法进行讯问、起诉和审理", .duty⟩
theorem rule_49adac10ca29_19 (e : Evidence) :
    review check_49adac10ca29_19 e = outcome check_49adac10ca29_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_49adac10ca29_19.context = .yes ∧ e.party check_49adac10ca29_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49adac10ca29_19.action = .yes ∧ qualification check_49adac10ca29_19 e = .yes :=
  review_iff check_49adac10ca29_19 e
example : tests check_49adac10ca29_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第十八条（节选）　医学院校和其他有关院校应当有计划地开设康复课程、设置康复专业，培养各类康复专业人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfdf99c13294_18 : Rule :=
  ⟨"医学院校和其他有关院校", "本分句依上下文确定的适用主体", "", "有计划地开设康复课程、设置康复专业，培养各类康复专业人才", .duty⟩
theorem rule_cfdf99c13294_18 (e : Evidence) :
    review check_cfdf99c13294_18 e = outcome check_cfdf99c13294_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdf99c13294_18.context = .yes ∧ e.party check_cfdf99c13294_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdf99c13294_18.action = .yes ∧ qualification check_cfdf99c13294_18 e = .yes :=
  review_iff check_cfdf99c13294_18 e
example : tests check_cfdf99c13294_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第十条（节选）　县级以上人民政府应当依照国务院气象主管机构规定的气象探测环境保护范围的划定标准，划定气象探测环境的具体保护范围，并纳入当地城市规划或者城镇规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39d6bb55eb58_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "依照国务院气象主管机构规定的气象探测环境保护范围的划定标准，划定气象探测环境的具体保护范围，并纳入当地城市规划或者城镇规划", .duty⟩
theorem rule_39d6bb55eb58_10 (e : Evidence) :
    review check_39d6bb55eb58_10 e = outcome check_39d6bb55eb58_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_39d6bb55eb58_10.context = .yes ∧ e.party check_39d6bb55eb58_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39d6bb55eb58_10.action = .yes ∧ qualification check_39d6bb55eb58_10 e = .yes :=
  review_iff check_39d6bb55eb58_10 e
example : tests check_39d6bb55eb58_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第十六条（节选）　安装的雷电灾害防护装置必须符合国务院气象主管机构规定的使用要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39d6bb55eb58_16 : Rule :=
  ⟨"安装的雷电灾害防护装置", "本分句依上下文确定的适用主体", "", "符合国务院气象主管机构规定的使用要求", .duty⟩
theorem rule_39d6bb55eb58_16 (e : Evidence) :
    review check_39d6bb55eb58_16 e = outcome check_39d6bb55eb58_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_39d6bb55eb58_16.context = .yes ∧ e.party check_39d6bb55eb58_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39d6bb55eb58_16.action = .yes ∧ qualification check_39d6bb55eb58_16 e = .yes :=
  review_iff check_39d6bb55eb58_16 e
example : tests check_39d6bb55eb58_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第三十条（节选）　县级以上人民政府应当根据国家和本省有关规定，组织有关部门划定本行政区域内水工程的管理范围和保护范围，并设立标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68cbbe0d7045_30 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据国家和本省有关规定，组织有关部门划定本行政区域内水工程的管理范围和保护范围，并设立标志", .duty⟩
theorem rule_68cbbe0d7045_30 (e : Evidence) :
    review check_68cbbe0d7045_30 e = outcome check_68cbbe0d7045_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_68cbbe0d7045_30.context = .yes ∧ e.party check_68cbbe0d7045_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68cbbe0d7045_30.action = .yes ∧ qualification check_68cbbe0d7045_30 e = .yes :=
  review_iff check_68cbbe0d7045_30 e
example : tests check_68cbbe0d7045_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第十七条（节选）　县级以上红十字会应当参与、推动无偿献血宣传动员、组织招募和表彰奖励等工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a338067dce67_17 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "参与、推动无偿献血宣传动员、组织招募和表彰奖励等工作", .duty⟩
theorem rule_a338067dce67_17 (e : Evidence) :
    review check_a338067dce67_17 e = outcome check_a338067dce67_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a338067dce67_17.context = .yes ∧ e.party check_a338067dce67_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a338067dce67_17.action = .yes ∧ qualification check_a338067dce67_17 e = .yes :=
  review_iff check_a338067dce67_17 e
example : tests check_a338067dce67_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十一条（节选）　公安机关交通管理部门遇有大型群众性活动、大范围施工等情况，需要采取限制交通的措施或者作出与公众的道路交通活动直接有关的决定，应当提前向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50416c5d08e1_21 : Rule :=
  ⟨"公安机关交通管理部门遇有大型群众性活动、大范围施工等情况，需要采取限制交通的措施或者作出与公众的道路交通活动直接有关的决定，", "本分句依上下文确定的适用主体", "", "提前向社会公告", .duty⟩
theorem rule_50416c5d08e1_21 (e : Evidence) :
    review check_50416c5d08e1_21 e = outcome check_50416c5d08e1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_21.context = .yes ∧ e.party check_50416c5d08e1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_21.action = .yes ∧ qualification check_50416c5d08e1_21 e = .yes :=
  review_iff check_50416c5d08e1_21 e
example : tests check_50416c5d08e1_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十二条（节选）　在限制通行的区域或者路段确需通行的机动车，应当随车携带公安机关交通管理部门核发的通行证件，并按规定的时间、区域、路线通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50416c5d08e1_22 : Rule :=
  ⟨"在限制通行的区域或者路段确需通行的机动车，", "本分句依上下文确定的适用主体", "", "随车携带公安机关交通管理部门核发的通行证件，并按规定的时间、区域、路线通行", .duty⟩
theorem rule_50416c5d08e1_22 (e : Evidence) :
    review check_50416c5d08e1_22 e = outcome check_50416c5d08e1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_22.context = .yes ∧ e.party check_50416c5d08e1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_22.action = .yes ∧ qualification check_50416c5d08e1_22 e = .yes :=
  review_iff check_50416c5d08e1_22 e
example : tests check_50416c5d08e1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第四十七条（节选）　交通复杂的中小学校门前的道路上，在上下学时段，应当有警察或者交通协管员维护交通秩序，保障中小学生的交通安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50416c5d08e1_47 : Rule :=
  ⟨"交通复杂的中小学校门前的道路上，在上下学时段，", "本分句依上下文确定的适用主体", "", "有警察或者交通协管员维护交通秩序，保障中小学生的交通安全", .duty⟩
theorem rule_50416c5d08e1_47 (e : Evidence) :
    review check_50416c5d08e1_47 e = outcome check_50416c5d08e1_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_47.context = .yes ∧ e.party check_50416c5d08e1_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_47.action = .yes ∧ qualification check_50416c5d08e1_47 e = .yes :=
  review_iff check_50416c5d08e1_47 e
example : tests check_50416c5d08e1_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第六十六条（节选）　公安机关交通管理部门及其交通警察应当加强对道路交通安全协管员的教育培训和指导工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50416c5d08e1_66 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "", "加强对道路交通安全协管员的教育培训和指导工作", .duty⟩
theorem rule_50416c5d08e1_66 (e : Evidence) :
    review check_50416c5d08e1_66 e = outcome check_50416c5d08e1_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_66.context = .yes ∧ e.party check_50416c5d08e1_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_66.action = .yes ∧ qualification check_50416c5d08e1_66 e = .yes :=
  review_iff check_50416c5d08e1_66 e
example : tests check_50416c5d08e1_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第二十条（节选）　封山育林区内，依法取得林地使用权的使用权人，在不改变林地用途和主导经营目标的前提下，可以在封育的基础上，适度进行林下资源开发，发展林下种植业、禽类养殖业和旅游业。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9a14071480b_20 : Rule :=
  ⟨"封山育林区内，依法取得林地使用权的使用权人，在不改变林地用途和主导经营目标的前提下，", "本分句依上下文确定的适用主体", "", "在封育的基础上，适度进行林下资源开发，发展林下种植业、禽类养殖业和旅游业", .choice⟩
theorem rule_d9a14071480b_20 (e : Evidence) :
    review check_d9a14071480b_20 e = outcome check_d9a14071480b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9a14071480b_20.context = .yes ∧ e.party check_d9a14071480b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9a14071480b_20.action = .yes ∧ qualification check_d9a14071480b_20 e = .yes :=
  review_iff check_d9a14071480b_20 e
example : tests check_d9a14071480b_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第二十一条（节选）　工会向用人单位发出《工会劳动法律监督意见书》后，用人单位未在规定时限内作出书面答复、答复不适当、不真实或者无正当理由不改正的，县级以上地方总工会接受同级工会劳动法律监督委员会或者基层工会提请，可以向同级人民政府人力资源和社会保障部门、安全生产主管部门以及其他有关部门提出《工会劳动法律监督建议书》，并移交相关材料。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d720dfe8d41_21 : Rule :=
  ⟨"工会向用人单位发出《工会劳动法律监督意见书》后，用人单位未在规定时限内作出书面答复、答复不适当、不真实或者无正当理由不改正的，县级以上地方总工会接受同级工会劳动法律监督委员会或者基层工会提请，", "本分句依上下文确定的适用主体", "", "向同级人民政府人力资源和社会保障部门、安全生产主管部门以及其他有关部门提出《工会劳动法律监督建议书》，并移交相关材料", .choice⟩
theorem rule_2d720dfe8d41_21 (e : Evidence) :
    review check_2d720dfe8d41_21 e = outcome check_2d720dfe8d41_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d720dfe8d41_21.context = .yes ∧ e.party check_2d720dfe8d41_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d720dfe8d41_21.action = .yes ∧ qualification check_2d720dfe8d41_21 e = .yes :=
  review_iff check_2d720dfe8d41_21 e
example : tests check_2d720dfe8d41_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第二十三条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当维护意识形态安全，加强意识形态阵地建设和管理，践行社会主义核心价值观，发展社会主义先进文化，弘扬革命文化，传承中华优秀传统文化，防范和抵制不良文化的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64f30e7d3c81_23 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位以及其他组织", "国家机关、人民团体、企业事业单位以及其他组织", "", "维护意识形态安全，加强意识形态阵地建设和管理，践行社会主义核心价值观，发展社会主义先进文化，弘扬革命文化，传承中华优秀传统文化，防范和抵制不良文化的影响", .duty⟩
theorem rule_64f30e7d3c81_23 (e : Evidence) :
    review check_64f30e7d3c81_23 e = outcome check_64f30e7d3c81_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_64f30e7d3c81_23.context = .yes ∧ e.party check_64f30e7d3c81_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64f30e7d3c81_23.action = .yes ∧ qualification check_64f30e7d3c81_23 e = .yes :=
  review_iff check_64f30e7d3c81_23 e
example : tests check_64f30e7d3c81_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第二十七条（节选）　生产、经营、运输、储存、使用危险物品或者处置废弃危险物品的相关单位应当严格执行安全管理制度，并配合相关部门的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64f30e7d3c81_27 : Rule :=
  ⟨"生产、经营、运输、储存、使用危险物品或者处置废弃危险物品的相关单位", "生产、经营、运输、储存、使用危险物品或者处置废弃危险物品的相关单位", "", "严格执行安全管理制度，并配合相关部门的监督检查", .duty⟩
theorem rule_64f30e7d3c81_27 (e : Evidence) :
    review check_64f30e7d3c81_27 e = outcome check_64f30e7d3c81_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_64f30e7d3c81_27.context = .yes ∧ e.party check_64f30e7d3c81_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64f30e7d3c81_27.action = .yes ∧ qualification check_64f30e7d3c81_27 e = .yes :=
  review_iff check_64f30e7d3c81_27 e
example : tests check_64f30e7d3c81_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第三十三条（节选）　考核不得收费。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_71241f330ea1_33 : Rule :=
  ⟨"考核", "考核", "", "收费", .ban⟩
theorem rule_71241f330ea1_33 (e : Evidence) :
    review check_71241f330ea1_33 e = outcome check_71241f330ea1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_71241f330ea1_33.context = .yes ∧ e.party check_71241f330ea1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71241f330ea1_33.action = .yes ∧ qualification check_71241f330ea1_33 e = .yes :=
  review_iff check_71241f330ea1_33 e
example : tests check_71241f330ea1_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四条（节选）　依法服兵役是每一个公民的光荣义务，公民应当自觉按照法律法规规定接受征集。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6db9c955604_4 : Rule :=
  ⟨"依法服兵役是每一个公民的光荣义务", "公民", "", "自觉按照法律法规规定接受征集", .duty⟩
theorem rule_e6db9c955604_4 (e : Evidence) :
    review check_e6db9c955604_4 e = outcome check_e6db9c955604_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_4.context = .yes ∧ e.party check_e6db9c955604_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_4.action = .yes ∧ qualification check_e6db9c955604_4 e = .yes :=
  review_iff check_e6db9c955604_4 e
example : tests check_e6db9c955604_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第八条（节选）　村民委员会、居民委员会应当予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6db9c955604_8 : Rule :=
  ⟨"村民委员会、居民委员会", "村民委员会、居民委员会", "", "予以协助", .duty⟩
theorem rule_e6db9c955604_8 (e : Evidence) :
    review check_e6db9c955604_8 e = outcome check_e6db9c955604_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_8.context = .yes ∧ e.party check_e6db9c955604_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_8.action = .yes ∧ qualification check_e6db9c955604_8 e = .yes :=
  review_iff check_e6db9c955604_8 e
example : tests check_e6db9c955604_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第十一条（节选）　征兵宣传应当坚持弘扬主旋律，强化正面引导，增强公民依法履行兵役义务的责任感、使命感，营造浓厚社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6db9c955604_11 : Rule :=
  ⟨"征兵宣传", "本分句依上下文确定的适用主体", "", "坚持弘扬主旋律，强化正面引导，增强公民依法履行兵役义务的责任感、使命感，营造浓厚社会氛围", .duty⟩
theorem rule_e6db9c955604_11 (e : Evidence) :
    review check_e6db9c955604_11 e = outcome check_e6db9c955604_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_11.context = .yes ∧ e.party check_e6db9c955604_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_11.action = .yes ∧ qualification check_e6db9c955604_11 e = .yes :=
  review_iff check_e6db9c955604_11 e
example : tests check_e6db9c955604_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第十七条（节选）　县级人民政府公安、卫生健康、人力资源社会保障、教育等部门应当为兵役机关组织初次兵役登记、查验兵役登记情况、核验兵役登记信息，协助提供适龄男性公民名单以及公民思想政治、健康状况、文化程度等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6db9c955604_17 : Rule :=
  ⟨"县级人民政府公安、卫生健康、人力资源社会保障、教育等部门", "县级人民政府公安、卫生健康、人力资源社会保障、教育等部门", "", "为兵役机关组织初次兵役登记、查验兵役登记情况、核验兵役登记信息，协助提供适龄男性公民名单以及公民思想政治、健康状况、文化程度等信息", .duty⟩
theorem rule_e6db9c955604_17 (e : Evidence) :
    review check_e6db9c955604_17 e = outcome check_e6db9c955604_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_17.context = .yes ∧ e.party check_e6db9c955604_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_17.action = .yes ∧ qualification check_e6db9c955604_17 e = .yes :=
  review_iff check_e6db9c955604_17 e
example : tests check_e6db9c955604_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二十五条（节选）　预定征集的应征公民所在的机关、团体、企业事业组织应当督促其按时应征，并提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6db9c955604_25 : Rule :=
  ⟨"预定征集的应征公民所在的机关、团体、企业事业组织", "预定征集的应征公民所在的机关、团体、企业事业组织", "", "督促其按时应征，并提供便利", .duty⟩
theorem rule_e6db9c955604_25 (e : Evidence) :
    review check_e6db9c955604_25 e = outcome check_e6db9c955604_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_25.context = .yes ∧ e.party check_e6db9c955604_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_25.action = .yes ∧ qualification check_e6db9c955604_25 e = .yes :=
  review_iff check_e6db9c955604_25 e
example : tests check_e6db9c955604_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二十七条（节选）　体格检查前，县级以上人民政府征兵办公室应当组织现场核对体格检查对象的相关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6db9c955604_27 : Rule :=
  ⟨"体格检查前，县级以上人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "组织现场核对体格检查对象的相关信息", .duty⟩
theorem rule_e6db9c955604_27 (e : Evidence) :
    review check_e6db9c955604_27 e = outcome check_e6db9c955604_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_27.context = .yes ∧ e.party check_e6db9c955604_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_27.action = .yes ∧ qualification check_e6db9c955604_27 e = .yes :=
  review_iff check_e6db9c955604_27 e
example : tests check_e6db9c955604_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三十八条（节选）　律师对在执业活动中知悉的委托人和其他人不愿泄露的有关情况和信息，应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc4e25ffa328_38 : Rule :=
  ⟨"律师对在执业活动中知悉的委托人和其他人不愿泄露的有关情况和信息，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_bc4e25ffa328_38 (e : Evidence) :
    review check_bc4e25ffa328_38 e = outcome check_bc4e25ffa328_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc4e25ffa328_38.context = .yes ∧ e.party check_bc4e25ffa328_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc4e25ffa328_38.action = .yes ∧ qualification check_bc4e25ffa328_38 e = .yes :=
  review_iff check_bc4e25ffa328_38 e
example : tests check_bc4e25ffa328_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第十条（节选）　京津冀社会保障卡持卡人可以按照规定，凭社会保障卡在三地办理就业创业、劳动关系、人才人事等人力资源业务，养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e02e09e1c7c2_10 : Rule :=
  ⟨"京津冀社会保障卡持卡人", "本分句依上下文确定的适用主体", "", "按照规定，凭社会保障卡在三地办理就业创业、劳动关系、人才人事等人力资源业务，养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务", .choice⟩
theorem rule_e02e09e1c7c2_10 (e : Evidence) :
    review check_e02e09e1c7c2_10 e = outcome check_e02e09e1c7c2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e02e09e1c7c2_10.context = .yes ∧ e.party check_e02e09e1c7c2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e02e09e1c7c2_10.action = .yes ∧ qualification check_e02e09e1c7c2_10 e = .yes :=
  review_iff check_e02e09e1c7c2_10 e
example : tests check_e02e09e1c7c2_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门、各类园区应当支持企业、高等院校、科研院所及其他单位创建数字经济领域科技企业孵化器、大学科技园和众创空间等线上线下创新创业平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c95cf21135_36 : Rule :=
  ⟨"县级以上人民政府及其有关部门、各类园区", "本分句依上下文确定的适用主体", "", "支持企业、高等院校、科研院所及其他单位创建数字经济领域科技企业孵化器、大学科技园和众创空间等线上线下创新创业平台", .duty⟩
theorem rule_85c95cf21135_36 (e : Evidence) :
    review check_85c95cf21135_36 e = outcome check_85c95cf21135_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c95cf21135_36.context = .yes ∧ e.party check_85c95cf21135_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c95cf21135_36.action = .yes ∧ qualification check_85c95cf21135_36 e = .yes :=
  review_iff check_85c95cf21135_36 e
example : tests check_85c95cf21135_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第三十二条（节选）　各级人民政府及有关部门、医疗机构、金融机构、公用企业等，应当根据服务范围和规模，合理布局服务网点，规范设置服务窗口，完善办事流程，简化办事程序，推广网上预约、网上办理等信息化、大数据技术应用，提供便捷高效服务，及时有序为服务对象办理相关业务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_011995cd4a72_32 : Rule :=
  ⟨"各级人民政府及有关部门、医疗机构、金融机构、公用企业等，", "本分句依上下文确定的适用主体", "", "根据服务范围和规模，合理布局服务网点，规范设置服务窗口，完善办事流程，简化办事程序，推广网上预约、网上办理等信息化、大数据技术应用，提供便捷高效服务，及时有序为服务对象办理相关业务", .duty⟩
theorem rule_011995cd4a72_32 (e : Evidence) :
    review check_011995cd4a72_32 e = outcome check_011995cd4a72_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_011995cd4a72_32.context = .yes ∧ e.party check_011995cd4a72_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_011995cd4a72_32.action = .yes ∧ qualification check_011995cd4a72_32 e = .yes :=
  review_iff check_011995cd4a72_32 e
example : tests check_011995cd4a72_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第四十条（节选）　利用生物质资源生产的燃气和热力，符合燃气管网、热力管网的入网技术标准的，经营燃气管网、热力管网的企业应当接收其入网。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5f07b27a876_40 : Rule :=
  ⟨"利用生物质资源生产的燃气和热力，符合燃气管网、热力管网的入网技术标准的", "经营燃气管网、热力管网的企业", "", "接收其入网", .duty⟩
theorem rule_d5f07b27a876_40 (e : Evidence) :
    review check_d5f07b27a876_40 e = outcome check_d5f07b27a876_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5f07b27a876_40.context = .yes ∧ e.party check_d5f07b27a876_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5f07b27a876_40.action = .yes ∧ qualification check_d5f07b27a876_40 e = .yes :=
  review_iff check_d5f07b27a876_40 e
example : tests check_d5f07b27a876_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第四条（节选）　新闻工作应当贯彻以经济建设为中心、坚持四项基本原则、坚持改革开放的基本路线；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a75f6250797_4 : Rule :=
  ⟨"新闻工作", "新闻工作", "", "贯彻以经济建设为中心、坚持四项基本原则、坚持改革开放的基本路线", .duty⟩
theorem rule_8a75f6250797_4 (e : Evidence) :
    review check_8a75f6250797_4 e = outcome check_8a75f6250797_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a75f6250797_4.context = .yes ∧ e.party check_8a75f6250797_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a75f6250797_4.action = .yes ∧ qualification check_8a75f6250797_4 e = .yes :=
  review_iff check_8a75f6250797_4 e
example : tests check_8a75f6250797_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第四十一条（节选）　旅游经营者经营客运索道、大型游乐项目，以及潜水、漂流、蹦极、攀岩、探险、水上娱乐等涉及人身安全的高风险旅游项目，应当符合有关规定和安全标准，并对可能存在的风险明确告示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2d6edecef1c_41 : Rule :=
  ⟨"旅游经营者经营客运索道、大型游乐项目，以及潜水、漂流、蹦极、攀岩、探险、水上娱乐等涉及人身安全的高风险旅游项目，", "本分句依上下文确定的适用主体", "", "符合有关规定和安全标准，并对可能存在的风险明确告示", .duty⟩
theorem rule_a2d6edecef1c_41 (e : Evidence) :
    review check_a2d6edecef1c_41 e = outcome check_a2d6edecef1c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2d6edecef1c_41.context = .yes ∧ e.party check_a2d6edecef1c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2d6edecef1c_41.action = .yes ∧ qualification check_a2d6edecef1c_41 e = .yes :=
  review_iff check_a2d6edecef1c_41 e
example : tests check_a2d6edecef1c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第二十七条（节选）　排放检验机构及其工作人员不得以任何方式直接或者间接从事机动车排放污染治理维修业务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a72f1bb9e6b2_27 : Rule :=
  ⟨"排放检验机构及其工作人员", "排放检验机构及其工作人员", "", "以任何方式直接或者间接从事机动车排放污染治理维修业务", .ban⟩
theorem rule_a72f1bb9e6b2_27 (e : Evidence) :
    review check_a72f1bb9e6b2_27 e = outcome check_a72f1bb9e6b2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a72f1bb9e6b2_27.context = .yes ∧ e.party check_a72f1bb9e6b2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a72f1bb9e6b2_27.action = .yes ∧ qualification check_a72f1bb9e6b2_27 e = .yes :=
  review_iff check_a72f1bb9e6b2_27 e
example : tests check_a72f1bb9e6b2_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三十条（节选）　村集体经济组织或者村民委员会的财会人员，应当忠于职守，坚持原则，依法办理会计事务，抵制侵犯集体和农民合法权益的行为，拒绝办理违反财经制度的收支，向上级主管部门反映违反财经制度的问题；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59bcded3f42a_30 : Rule :=
  ⟨"村集体经济组织或者村民委员会的财会人员，", "本分句依上下文确定的适用主体", "", "忠于职守，坚持原则，依法办理会计事务，抵制侵犯集体和农民合法权益的行为，拒绝办理违反财经制度的收支，向上级主管部门反映违反财经制度的问题", .duty⟩
theorem rule_59bcded3f42a_30 (e : Evidence) :
    review check_59bcded3f42a_30 e = outcome check_59bcded3f42a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_59bcded3f42a_30.context = .yes ∧ e.party check_59bcded3f42a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59bcded3f42a_30.action = .yes ∧ qualification check_59bcded3f42a_30 e = .yes :=
  review_iff check_59bcded3f42a_30 e
example : tests check_59bcded3f42a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第十九条（节选）　高危孕产妇应当到有监护条件的医院住院分娩。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78aeaaba71f9_19 : Rule :=
  ⟨"高危孕产妇", "本分句依上下文确定的适用主体", "", "到有监护条件的医院住院分娩", .duty⟩
theorem rule_78aeaaba71f9_19 (e : Evidence) :
    review check_78aeaaba71f9_19 e = outcome check_78aeaaba71f9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_78aeaaba71f9_19.context = .yes ∧ e.party check_78aeaaba71f9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78aeaaba71f9_19.action = .yes ∧ qualification check_78aeaaba71f9_19 e = .yes :=
  review_iff check_78aeaaba71f9_19 e
example : tests check_78aeaaba71f9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第二十三条（节选）　县级人民政府住房城乡建设主管部门及其他有关部门在监督检查或者根据报告、投诉、举报，经现场核查发现存在违法变动建筑主体或者承重结构行为的，应当责令装修人、施工人员立即停止施工，限期采取措施消除安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a922e41480ae_23 : Rule :=
  ⟨"县级人民政府住房城乡建设主管部门及其他有关部门在监督检查或者根据报告、投诉、举报，经现场核查发现存在违法变动建筑主体或者承重结构行为的，", "本分句依上下文确定的适用主体", "", "责令装修人、施工人员立即停止施工，限期采取措施消除安全隐患", .duty⟩
theorem rule_a922e41480ae_23 (e : Evidence) :
    review check_a922e41480ae_23 e = outcome check_a922e41480ae_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a922e41480ae_23.context = .yes ∧ e.party check_a922e41480ae_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a922e41480ae_23.action = .yes ∧ qualification check_a922e41480ae_23 e = .yes :=
  review_iff check_a922e41480ae_23 e
example : tests check_a922e41480ae_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第三十二条（节选）　建筑装饰装修活动造成他人财产损失或者人身伤害的，装修人、施工单位或者施工人员应当依法承担民事责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a922e41480ae_32 : Rule :=
  ⟨"建筑装饰装修活动造成他人财产损失或者人身伤害的", "装修人、施工单位或者施工人员", "依法", "承担民事责任", .duty⟩
theorem rule_a922e41480ae_32 (e : Evidence) :
    review check_a922e41480ae_32 e = outcome check_a922e41480ae_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a922e41480ae_32.context = .yes ∧ e.party check_a922e41480ae_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a922e41480ae_32.action = .yes ∧ qualification check_a922e41480ae_32 e = .yes :=
  review_iff check_a922e41480ae_32 e
example : tests check_a922e41480ae_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第十九条（节选）　县级以上气象主管机构及其所属的气象台站应当在防汛关键期、重大灾害性天气过程、重要活动期间等时段，加密气象探测和预报预警频次，适时开展应急移动探测，及时向防汛指挥机构和有关部门提供天气实况信息，为组织防汛避险人员转移和其他防灾减灾救灾等提供决策依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e597296f2b7a_19 : Rule :=
  ⟨"县级以上气象主管机构及其所属的气象台站", "本分句依上下文确定的适用主体", "", "在防汛关键期、重大灾害性天气过程、重要活动期间等时段，加密气象探测和预报预警频次，适时开展应急移动探测，及时向防汛指挥机构和有关部门提供天气实况信息，为组织防汛避险人员转移和其他防灾减灾救灾等提供决策依据", .duty⟩
theorem rule_e597296f2b7a_19 (e : Evidence) :
    review check_e597296f2b7a_19 e = outcome check_e597296f2b7a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e597296f2b7a_19.context = .yes ∧ e.party check_e597296f2b7a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e597296f2b7a_19.action = .yes ∧ qualification check_e597296f2b7a_19 e = .yes :=
  review_iff check_e597296f2b7a_19 e
example : tests check_e597296f2b7a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
