import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四条（节选）　州、县（市）人民政府应当将藏医药事业纳入国民经济和社会发展规划、国土空间规划，统筹藏医药区域发展布局，建立健全藏医药管理体系、服务体系、产业体系和保障体系，推进藏医药与经济社会协调发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_4 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "将藏医药事业纳入国民经济和社会发展规划、国土空间规划，统筹藏医药区域发展布局，建立健全藏医药管理体系、服务体系、产业体系和保障体系，推进藏医药与经济社会协调发展", .duty⟩
theorem rule_1ac4fad5f85f_4 (e : Evidence) :
    review check_1ac4fad5f85f_4 e = outcome check_1ac4fad5f85f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_4.context = .yes ∧ e.party check_1ac4fad5f85f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_4.action = .yes ∧ qualification check_1ac4fad5f85f_4 e = .yes :=
  review_iff check_1ac4fad5f85f_4 e
example : tests check_1ac4fad5f85f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第五条（节选）　州、县（市）人民政府发展和改革、教育、科技、民族宗教、工业商务和信息化、财政、人力资源和社会保障、农业农村、文化和旅游、自然资源、林业和草原、市场监督管理、医疗保障、数据等部门应当按照各自职责，负责藏医药发展有关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_5 : Rule :=
  ⟨"州、县（市）人民政府发展和改革、教育、科技、民族宗教、工业商务和信息化、财政、人力资源和社会保障、农业农村、文化和旅游、自然资源、林业和草原、市场监督管理、医疗保障、数据等部门", "州、县（市）人民政府发展和改革、教育、科技、民族宗教、工业商务和信息化、财政、人力资源和社会保障、农业农村、文化和旅游、自然资源、林业和草原、市场监督管理、医疗保障、数据等部门", "", "按照各自职责，负责藏医药发展有关工作", .duty⟩
theorem rule_1ac4fad5f85f_5 (e : Evidence) :
    review check_1ac4fad5f85f_5 e = outcome check_1ac4fad5f85f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_5.context = .yes ∧ e.party check_1ac4fad5f85f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_5.action = .yes ∧ qualification check_1ac4fad5f85f_5 e = .yes :=
  review_iff check_1ac4fad5f85f_5 e
example : tests check_1ac4fad5f85f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第七条（节选）　州、县（市）人民政府应当加强藏医药服务体系建设，建立健全覆盖州、县（市）、乡镇、村（社区）的藏医医疗服务网络。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_7 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "加强藏医药服务体系建设，建立健全覆盖州、县（市）、乡镇、村（社区）的藏医医疗服务网络", .duty⟩
theorem rule_1ac4fad5f85f_7 (e : Evidence) :
    review check_1ac4fad5f85f_7 e = outcome check_1ac4fad5f85f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_7.context = .yes ∧ e.party check_1ac4fad5f85f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_7.action = .yes ∧ qualification check_1ac4fad5f85f_7 e = .yes :=
  review_iff check_1ac4fad5f85f_7 e
example : tests check_1ac4fad5f85f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第八条（节选）　州、县（市）人民政府举办的综合医院、妇幼保健机构和有条件的专科医院应当设置藏医药科室。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_8 : Rule :=
  ⟨"州、县（市）人民政府举办的综合医院、妇幼保健机构和有条件的专科医院", "本分句依上下文确定的适用主体", "", "设置藏医药科室", .duty⟩
theorem rule_1ac4fad5f85f_8 (e : Evidence) :
    review check_1ac4fad5f85f_8 e = outcome check_1ac4fad5f85f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_8.context = .yes ∧ e.party check_1ac4fad5f85f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_8.action = .yes ∧ qualification check_1ac4fad5f85f_8 e = .yes :=
  review_iff check_1ac4fad5f85f_8 e
example : tests check_1ac4fad5f85f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第九条（节选）　藏医医疗机构应当坚持以藏医药服务为主的办院模式和服务功能，筛选藏医医疗优势病种，加强藏医优势专科建设，推广应用藏医适宜技术，发挥藏医药在保护人民健康中的独特作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_9 : Rule :=
  ⟨"藏医医疗机构", "藏医医疗机构", "", "坚持以藏医药服务为主的办院模式和服务功能，筛选藏医医疗优势病种，加强藏医优势专科建设，推广应用藏医适宜技术，发挥藏医药在保护人民健康中的独特作用", .duty⟩
theorem rule_1ac4fad5f85f_9 (e : Evidence) :
    review check_1ac4fad5f85f_9 e = outcome check_1ac4fad5f85f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_9.context = .yes ∧ e.party check_1ac4fad5f85f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_9.action = .yes ∧ qualification check_1ac4fad5f85f_9 e = .yes :=
  review_iff check_1ac4fad5f85f_9 e
example : tests check_1ac4fad5f85f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十条（节选）　州、县（市）人民政府应当将藏医药服务纳入公共卫生服务体系，将适宜的藏医药服务项目纳入基本公共卫生服务项目，逐步扩大藏医药在基本公共卫生服务中的服务范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_10 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "将藏医药服务纳入公共卫生服务体系，将适宜的藏医药服务项目纳入基本公共卫生服务项目，逐步扩大藏医药在基本公共卫生服务中的服务范围", .duty⟩
theorem rule_1ac4fad5f85f_10 (e : Evidence) :
    review check_1ac4fad5f85f_10 e = outcome check_1ac4fad5f85f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_10.context = .yes ∧ e.party check_1ac4fad5f85f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_10.action = .yes ∧ qualification check_1ac4fad5f85f_10 e = .yes :=
  review_iff check_1ac4fad5f85f_10 e
example : tests check_1ac4fad5f85f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十二条（节选）　从事藏医医疗活动的人员，应当依法取得藏医医师资格，并进行执业注册。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_12 : Rule :=
  ⟨"从事藏医医疗活动的人员，", "本分句依上下文确定的适用主体", "依法", "取得藏医医师资格，并进行执业注册", .duty⟩
theorem rule_1ac4fad5f85f_12 (e : Evidence) :
    review check_1ac4fad5f85f_12 e = outcome check_1ac4fad5f85f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_12.context = .yes ∧ e.party check_1ac4fad5f85f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_12.action = .yes ∧ qualification check_1ac4fad5f85f_12 e = .yes :=
  review_iff check_1ac4fad5f85f_12 e
example : tests check_1ac4fad5f85f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十三条（节选）　县（市）人民政府藏医药主管部门应当按照乡村医生从业管理有关规定，加强乡村藏医准入管理，规范和指导乡村藏医从业人员开展藏医药服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_13 : Rule :=
  ⟨"县（市）人民政府藏医药主管部门", "县（市）人民政府藏医药主管部门", "", "按照乡村医生从业管理有关规定，加强乡村藏医准入管理，规范和指导乡村藏医从业人员开展藏医药服务", .duty⟩
theorem rule_1ac4fad5f85f_13 (e : Evidence) :
    review check_1ac4fad5f85f_13 e = outcome check_1ac4fad5f85f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_13.context = .yes ∧ e.party check_1ac4fad5f85f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_13.action = .yes ∧ qualification check_1ac4fad5f85f_13 e = .yes :=
  review_iff check_1ac4fad5f85f_13 e
example : tests check_1ac4fad5f85f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十五条（节选）　州、县（市）人民政府应当推广藏医西医结合医疗模式，建立藏医西医协同发展机制，支持藏医西医相互学习、相互补充、协调发展，发挥各自优势，促进藏医西医结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_15 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "推广藏医西医结合医疗模式，建立藏医西医协同发展机制，支持藏医西医相互学习、相互补充、协调发展，发挥各自优势，促进藏医西医结合", .duty⟩
theorem rule_1ac4fad5f85f_15 (e : Evidence) :
    review check_1ac4fad5f85f_15 e = outcome check_1ac4fad5f85f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_15.context = .yes ∧ e.party check_1ac4fad5f85f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_15.action = .yes ∧ qualification check_1ac4fad5f85f_15 e = .yes :=
  review_iff check_1ac4fad5f85f_15 e
example : tests check_1ac4fad5f85f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十八条（节选）　州、县（市）人民政府科技、农业农村、藏医药、市场监督管理、林业和草原等部门，应当做好藏药材规范化种植养殖科学引导和技术指导工作，加强藏药材质量控制，健全藏药材第三方质量检测体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_18 : Rule :=
  ⟨"州、县（市）人民政府科技、农业农村、藏医药、市场监督管理、林业和草原等部门，", "本分句依上下文确定的适用主体", "", "做好藏药材规范化种植养殖科学引导和技术指导工作，加强藏药材质量控制，健全藏药材第三方质量检测体系", .duty⟩
theorem rule_1ac4fad5f85f_18 (e : Evidence) :
    review check_1ac4fad5f85f_18 e = outcome check_1ac4fad5f85f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_18.context = .yes ∧ e.party check_1ac4fad5f85f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_18.action = .yes ∧ qualification check_1ac4fad5f85f_18 e = .yes :=
  review_iff check_1ac4fad5f85f_18 e
example : tests check_1ac4fad5f85f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十九条（节选）　从事藏药生产、研究以及藏药材人工培育等工作的机构和单位需要采集重点保护野生植物的，应当按照国家有关规定办理审批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_19 : Rule :=
  ⟨"从事藏药生产、研究以及藏药材人工培育等工作的机构和单位需要采集重点保护野生植物的，", "本分句依上下文确定的适用主体", "", "按照国家有关规定办理审批手续", .duty⟩
theorem rule_1ac4fad5f85f_19 (e : Evidence) :
    review check_1ac4fad5f85f_19 e = outcome check_1ac4fad5f85f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_19.context = .yes ∧ e.party check_1ac4fad5f85f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_19.action = .yes ∧ qualification check_1ac4fad5f85f_19 e = .yes :=
  review_iff check_1ac4fad5f85f_19 e
example : tests check_1ac4fad5f85f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十条（节选）　藏药材的种植养殖、采集、储藏、初加工、包装、仓储、运输和藏药饮片加工炮制等应当符合有关技术规范、标准和管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_20 : Rule :=
  ⟨"藏药材的种植养殖、采集、储藏、初加工、包装、仓储、运输和藏药饮片加工炮制等", "本分句依上下文确定的适用主体", "", "符合有关技术规范、标准和管理规定", .duty⟩
theorem rule_1ac4fad5f85f_20 (e : Evidence) :
    review check_1ac4fad5f85f_20 e = outcome check_1ac4fad5f85f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_20.context = .yes ∧ e.party check_1ac4fad5f85f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_20.action = .yes ∧ qualification check_1ac4fad5f85f_20 e = .yes :=
  review_iff check_1ac4fad5f85f_20 e
example : tests check_1ac4fad5f85f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十三条（节选）　州、县（市）人民政府及其有关部门应当加强藏药材专业市场建设，培育藏药生产企业，完善与发展藏药材现代贸易相关的仓储物流、电子商务等配套建设，健全藏药材生产流通追溯体系，加强藏药材市场监管，保障藏药材质量安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_23 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "州、县（市）人民政府及其有关部门", "", "加强藏药材专业市场建设，培育藏药生产企业，完善与发展藏药材现代贸易相关的仓储物流、电子商务等配套建设，健全藏药材生产流通追溯体系，加强藏药材市场监管，保障藏药材质量安全", .duty⟩
theorem rule_1ac4fad5f85f_23 (e : Evidence) :
    review check_1ac4fad5f85f_23 e = outcome check_1ac4fad5f85f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_23.context = .yes ∧ e.party check_1ac4fad5f85f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_23.action = .yes ∧ qualification check_1ac4fad5f85f_23 e = .yes :=
  review_iff check_1ac4fad5f85f_23 e
example : tests check_1ac4fad5f85f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十四条（节选）　州、县（市）人民政府应当坚持藏药产业持续发展与耕地保护、生态环境保护相协调，组织有关部门编制藏药产业发展规划，出台藏药产业扶持政策，创新藏药产业发展、经营模式、管理体制机制，推进藏医药全产业链发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_24 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "坚持藏药产业持续发展与耕地保护、生态环境保护相协调，组织有关部门编制藏药产业发展规划，出台藏药产业扶持政策，创新藏药产业发展、经营模式、管理体制机制，推进藏医药全产业链发展", .duty⟩
theorem rule_1ac4fad5f85f_24 (e : Evidence) :
    review check_1ac4fad5f85f_24 e = outcome check_1ac4fad5f85f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_24.context = .yes ∧ e.party check_1ac4fad5f85f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_24.action = .yes ∧ qualification check_1ac4fad5f85f_24 e = .yes :=
  review_iff check_1ac4fad5f85f_24 e
example : tests check_1ac4fad5f85f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十五条（节选）　州、县（市）人民政府应当利用本地藏医药资源优势，发展藏医药养生、休闲等特色健康产业，推动藏医药与现代养生保健、养老、体育、文化旅游等产业融合发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_25 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "利用本地藏医药资源优势，发展藏医药养生、休闲等特色健康产业，推动藏医药与现代养生保健、养老、体育、文化旅游等产业融合发展", .duty⟩
theorem rule_1ac4fad5f85f_25 (e : Evidence) :
    review check_1ac4fad5f85f_25 e = outcome check_1ac4fad5f85f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_25.context = .yes ∧ e.party check_1ac4fad5f85f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_25.action = .yes ∧ qualification check_1ac4fad5f85f_25 e = .yes :=
  review_iff check_1ac4fad5f85f_25 e
example : tests check_1ac4fad5f85f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十六条（节选）　州、县（市）人民政府应当建立健全藏医药人才培养、引进和激励机制，支持实施藏医药教育的职业技术学校的发展，建立藏医药优势特色教育培训基地，传承、保护和利用藏医药理论、方药、技艺。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_26 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立健全藏医药人才培养、引进和激励机制，支持实施藏医药教育的职业技术学校的发展，建立藏医药优势特色教育培训基地，传承、保护和利用藏医药理论、方药、技艺", .duty⟩
theorem rule_1ac4fad5f85f_26 (e : Evidence) :
    review check_1ac4fad5f85f_26 e = outcome check_1ac4fad5f85f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_26.context = .yes ∧ e.party check_1ac4fad5f85f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_26.action = .yes ∧ qualification check_1ac4fad5f85f_26 e = .yes :=
  review_iff check_1ac4fad5f85f_26 e
example : tests check_1ac4fad5f85f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十七条（节选）　藏医药教育应当遵循藏医药人才成长规律，注重藏医药经典理论和实践、现代教育方式和传统教育方式相结合，体现藏医药学科特点以及藏医药传统医德医风等，符合藏医药学科发展规律。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_27 : Rule :=
  ⟨"藏医药教育", "本分句依上下文确定的适用主体", "", "遵循藏医药人才成长规律，注重藏医药经典理论和实践、现代教育方式和传统教育方式相结合，体现藏医药学科特点以及藏医药传统医德医风等，符合藏医药学科发展规律", .duty⟩
theorem rule_1ac4fad5f85f_27 (e : Evidence) :
    review check_1ac4fad5f85f_27 e = outcome check_1ac4fad5f85f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_27.context = .yes ∧ e.party check_1ac4fad5f85f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_27.action = .yes ∧ qualification check_1ac4fad5f85f_27 e = .yes :=
  review_iff check_1ac4fad5f85f_27 e
example : tests check_1ac4fad5f85f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第二十九条（节选）　州人民政府及其有关部门应当建立健全名老藏医药专家评选制度，建立名老藏医药专家库和传承工作室、学术流派工作室，发挥名老藏医药专家在学术传承、人才培养中的引领作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_29 : Rule :=
  ⟨"州人民政府及其有关部门", "州人民政府及其有关部门", "", "建立健全名老藏医药专家评选制度，建立名老藏医药专家库和传承工作室、学术流派工作室，发挥名老藏医药专家在学术传承、人才培养中的引领作用", .duty⟩
theorem rule_1ac4fad5f85f_29 (e : Evidence) :
    review check_1ac4fad5f85f_29 e = outcome check_1ac4fad5f85f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_29.context = .yes ∧ e.party check_1ac4fad5f85f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_29.action = .yes ∧ qualification check_1ac4fad5f85f_29 e = .yes :=
  review_iff check_1ac4fad5f85f_29 e
example : tests check_1ac4fad5f85f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十条（节选）　州、县（市）人民政府藏医药主管部门应当组织开展藏医药继续教育专业科目培训，定期对藏医医生、护理人员、乡村藏医从业人员进行培训，提升业务能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_30 : Rule :=
  ⟨"州、县（市）人民政府藏医药主管部门", "州、县（市）人民政府藏医药主管部门", "", "组织开展藏医药继续教育专业科目培训，定期对藏医医生、护理人员、乡村藏医从业人员进行培训，提升业务能力", .duty⟩
theorem rule_1ac4fad5f85f_30 (e : Evidence) :
    review check_1ac4fad5f85f_30 e = outcome check_1ac4fad5f85f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_30.context = .yes ∧ e.party check_1ac4fad5f85f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_30.action = .yes ∧ qualification check_1ac4fad5f85f_30 e = .yes :=
  review_iff check_1ac4fad5f85f_30 e
example : tests check_1ac4fad5f85f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十一条（节选）　州、县（市）人民政府应当将藏医药科学研究和技术开发纳入科技创新发展规划，建立健全藏医药科技创新体系、评价体系、研究模式和运行机制，加大藏医药科学技术投入，加强藏医药科研机构和平台建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_31 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "将藏医药科学研究和技术开发纳入科技创新发展规划，建立健全藏医药科技创新体系、评价体系、研究模式和运行机制，加大藏医药科学技术投入，加强藏医药科研机构和平台建设", .duty⟩
theorem rule_1ac4fad5f85f_31 (e : Evidence) :
    review check_1ac4fad5f85f_31 e = outcome check_1ac4fad5f85f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_31.context = .yes ∧ e.party check_1ac4fad5f85f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_31.action = .yes ∧ qualification check_1ac4fad5f85f_31 e = .yes :=
  review_iff check_1ac4fad5f85f_31 e
example : tests check_1ac4fad5f85f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十三条（节选）　掌握藏医药传统知识的人员可以将其持有的藏医药秘方、验方以及藏医药技术方法、科研成果依法转让或者合作开发。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_33 : Rule :=
  ⟨"掌握藏医药传统知识的人员", "掌握藏医药传统知识的人员", "", "将其持有的藏医药秘方、验方以及藏医药技术方法、科研成果依法转让或者合作开发", .choice⟩
theorem rule_1ac4fad5f85f_33 (e : Evidence) :
    review check_1ac4fad5f85f_33 e = outcome check_1ac4fad5f85f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_33.context = .yes ∧ e.party check_1ac4fad5f85f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_33.action = .yes ∧ qualification check_1ac4fad5f85f_33 e = .yes :=
  review_iff check_1ac4fad5f85f_33 e
example : tests check_1ac4fad5f85f_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十四条（节选）　州、县（市）人民政府应当建立健全藏医药研发科技成果转化机制，安排经费用于藏医药科技成果转化的引导资金、贷款贴息、补助资金以及其他促进藏医药科技成果转化的支出。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_34 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立健全藏医药研发科技成果转化机制，安排经费用于藏医药科技成果转化的引导资金、贷款贴息、补助资金以及其他促进藏医药科技成果转化的支出", .duty⟩
theorem rule_1ac4fad5f85f_34 (e : Evidence) :
    review check_1ac4fad5f85f_34 e = outcome check_1ac4fad5f85f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_34.context = .yes ∧ e.party check_1ac4fad5f85f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_34.action = .yes ∧ qualification check_1ac4fad5f85f_34 e = .yes :=
  review_iff check_1ac4fad5f85f_34 e
example : tests check_1ac4fad5f85f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十五条（节选）　州、县（市）人民政府应当积极推动对促进科学技术进步、取得经济社会生态效益的藏医药技术成果申报科学技术奖项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_35 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "积极推动对促进科学技术进步、取得经济社会生态效益的藏医药技术成果申报科学技术奖项", .duty⟩
theorem rule_1ac4fad5f85f_35 (e : Evidence) :
    review check_1ac4fad5f85f_35 e = outcome check_1ac4fad5f85f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_35.context = .yes ∧ e.party check_1ac4fad5f85f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_35.action = .yes ∧ qualification check_1ac4fad5f85f_35 e = .yes :=
  review_iff check_1ac4fad5f85f_35 e
example : tests check_1ac4fad5f85f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十六条（节选）　对于濒临消失的，应当采取有偿收购、奖励等措施进行抢救和保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_36 : Rule :=
  ⟨"对于濒临消失的，", "本分句依上下文确定的适用主体", "", "采取有偿收购、奖励等措施进行抢救和保护", .duty⟩
theorem rule_1ac4fad5f85f_36 (e : Evidence) :
    review check_1ac4fad5f85f_36 e = outcome check_1ac4fad5f85f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_36.context = .yes ∧ e.party check_1ac4fad5f85f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_36.action = .yes ∧ qualification check_1ac4fad5f85f_36 e = .yes :=
  review_iff check_1ac4fad5f85f_36 e
example : tests check_1ac4fad5f85f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十七条（节选）　州、县（市）人民政府应当建立藏医药非物质文化遗产传承教育实践和研究基地，培养代表性传承人和后继人才，推进名老藏医学术经验、老药工传统技艺活态传承，实现数字化、影像化记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_37 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立藏医药非物质文化遗产传承教育实践和研究基地，培养代表性传承人和后继人才，推进名老藏医学术经验、老药工传统技艺活态传承，实现数字化、影像化记录", .duty⟩
theorem rule_1ac4fad5f85f_37 (e : Evidence) :
    review check_1ac4fad5f85f_37 e = outcome check_1ac4fad5f85f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_37.context = .yes ∧ e.party check_1ac4fad5f85f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_37.action = .yes ∧ qualification check_1ac4fad5f85f_37 e = .yes :=
  review_iff check_1ac4fad5f85f_37 e
example : tests check_1ac4fad5f85f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第三十九条（节选）　州、县（市）人民政府应当挖掘和整理藏医药文化，研究藏医药文化在促进各民族交往交流交融、推进民族团结进步、铸牢中华民族共同体意识的历史溯源和现实意义。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_39 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "挖掘和整理藏医药文化，研究藏医药文化在促进各民族交往交流交融、推进民族团结进步、铸牢中华民族共同体意识的历史溯源和现实意义", .duty⟩
theorem rule_1ac4fad5f85f_39 (e : Evidence) :
    review check_1ac4fad5f85f_39 e = outcome check_1ac4fad5f85f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_39.context = .yes ∧ e.party check_1ac4fad5f85f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_39.action = .yes ∧ qualification check_1ac4fad5f85f_39 e = .yes :=
  review_iff check_1ac4fad5f85f_39 e
example : tests check_1ac4fad5f85f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四十一条（节选）　州、县（市）人民政府应当促进藏医药开放发展，开展国际交流与合作，展示藏医药文化魅力，提升藏医药国际影响力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_41 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "促进藏医药开放发展，开展国际交流与合作，展示藏医药文化魅力，提升藏医药国际影响力", .duty⟩
theorem rule_1ac4fad5f85f_41 (e : Evidence) :
    review check_1ac4fad5f85f_41 e = outcome check_1ac4fad5f85f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_41.context = .yes ∧ e.party check_1ac4fad5f85f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_41.action = .yes ∧ qualification check_1ac4fad5f85f_41 e = .yes :=
  review_iff check_1ac4fad5f85f_41 e
example : tests check_1ac4fad5f85f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四十二条（节选）　州、县（市）人民政府应当研究制定藏医药发展政策举措，建立健全藏医药发展推进机制，协调解决本行政区域内藏医药发展的重大问题，督促检查有关工作的落实情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_42 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "研究制定藏医药发展政策举措，建立健全藏医药发展推进机制，协调解决本行政区域内藏医药发展的重大问题，督促检查有关工作的落实情况", .duty⟩
theorem rule_1ac4fad5f85f_42 (e : Evidence) :
    review check_1ac4fad5f85f_42 e = outcome check_1ac4fad5f85f_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_42.context = .yes ∧ e.party check_1ac4fad5f85f_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_42.action = .yes ∧ qualification check_1ac4fad5f85f_42 e = .yes :=
  review_iff check_1ac4fad5f85f_42 e
example : tests check_1ac4fad5f85f_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四十四条（节选）　藏医医疗机构应当对从业人员进行业务培训和职业道德教育，提高医疗服务意识，规范医疗服务行为，防范医患纠纷发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_44 : Rule :=
  ⟨"藏医医疗机构", "藏医医疗机构", "", "对从业人员进行业务培训和职业道德教育，提高医疗服务意识，规范医疗服务行为，防范医患纠纷发生", .duty⟩
theorem rule_1ac4fad5f85f_44 (e : Evidence) :
    review check_1ac4fad5f85f_44 e = outcome check_1ac4fad5f85f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_44.context = .yes ∧ e.party check_1ac4fad5f85f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_44.action = .yes ∧ qualification check_1ac4fad5f85f_44 e = .yes :=
  review_iff check_1ac4fad5f85f_44 e
example : tests check_1ac4fad5f85f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四十五条（节选）　州、县（市）人民政府应当建立藏医药监督管理信息系统，加强藏医药监督管理机构和队伍建设，完善多部门协同监督管理机制，加大执法力度，依法查处藏医药领域违法违规行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_45 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立藏医药监督管理信息系统，加强藏医药监督管理机构和队伍建设，完善多部门协同监督管理机制，加大执法力度，依法查处藏医药领域违法违规行为", .duty⟩
theorem rule_1ac4fad5f85f_45 (e : Evidence) :
    review check_1ac4fad5f85f_45 e = outcome check_1ac4fad5f85f_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_45.context = .yes ∧ e.party check_1ac4fad5f85f_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_45.action = .yes ∧ qualification check_1ac4fad5f85f_45 e = .yes :=
  review_iff check_1ac4fad5f85f_45 e
example : tests check_1ac4fad5f85f_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第四十六条（节选）　州、县（市）人民政府藏医药、农业农村、林业和草原、市场监督管理等主管部门应当依照各自职责，完善藏药质量监督管理制度，建立覆盖全过程、可追溯的藏药材监督管理体系，保证藏药材质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac4fad5f85f_46 : Rule :=
  ⟨"州、县（市）人民政府藏医药、农业农村、林业和草原、市场监督管理等主管部门", "州、县（市）人民政府藏医药、农业农村、林业和草原、市场监督管理等主管部门", "", "依照各自职责，完善藏药质量监督管理制度，建立覆盖全过程、可追溯的藏药材监督管理体系，保证藏药材质量", .duty⟩
theorem rule_1ac4fad5f85f_46 (e : Evidence) :
    review check_1ac4fad5f85f_46 e = outcome check_1ac4fad5f85f_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_46.context = .yes ∧ e.party check_1ac4fad5f85f_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_46.action = .yes ∧ qualification check_1ac4fad5f85f_46 e = .yes :=
  review_iff check_1ac4fad5f85f_46 e
example : tests check_1ac4fad5f85f_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第四十五条（节选）　旅游经营者应当依法经营、诚实守信、公平竞争，加强对从业人员职业道德、业务素质和国际礼仪与国际习惯等方面的教育培训，提升经营服务质量和水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_767f05af29a5_45 : Rule :=
  ⟨"旅游经营者", "旅游经营者", "依法", "经营、诚实守信、公平竞争，加强对从业人员职业道德、业务素质和国际礼仪与国际习惯等方面的教育培训，提升经营服务质量和水平", .duty⟩
theorem rule_767f05af29a5_45 (e : Evidence) :
    review check_767f05af29a5_45 e = outcome check_767f05af29a5_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_767f05af29a5_45.context = .yes ∧ e.party check_767f05af29a5_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_767f05af29a5_45.action = .yes ∧ qualification check_767f05af29a5_45 e = .yes :=
  review_iff check_767f05af29a5_45 e
example : tests check_767f05af29a5_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十三条（节选）　单位举办焰火晚会或者其他大型烟花燃放活动应当经公安部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_925c3ed63582_33 : Rule :=
  ⟨"单位举办焰火晚会或者其他大型烟花燃放活动", "单位举办焰火晚会或者其他大型烟花燃放活动", "", "经公安部门批准", .duty⟩
theorem rule_925c3ed63582_33 (e : Evidence) :
    review check_925c3ed63582_33 e = outcome check_925c3ed63582_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_33.context = .yes ∧ e.party check_925c3ed63582_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_33.action = .yes ∧ qualification check_925c3ed63582_33 e = .yes :=
  review_iff check_925c3ed63582_33 e
example : tests check_925c3ed63582_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十八条（节选）　城镇管理、公安、农牧等部门应当对城镇内流浪无主的牛、羊、犬只等动物进行收容；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_925c3ed63582_38 : Rule :=
  ⟨"城镇管理、公安、农牧等部门", "城镇管理、公安、农牧等部门", "", "对城镇内流浪无主的牛、羊、犬只等动物进行收容", .duty⟩
theorem rule_925c3ed63582_38 (e : Evidence) :
    review check_925c3ed63582_38 e = outcome check_925c3ed63582_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_38.context = .yes ∧ e.party check_925c3ed63582_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_38.action = .yes ∧ qualification check_925c3ed63582_38 e = .yes :=
  review_iff check_925c3ed63582_38 e
example : tests check_925c3ed63582_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十九条（节选）　公共场所的管理者或者经营者应当明确提示并劝阻携犬进入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_925c3ed63582_39 : Rule :=
  ⟨"公共场所的管理者或者经营者", "公共场所的管理者或者经营者", "", "明确提示并劝阻携犬进入", .duty⟩
theorem rule_925c3ed63582_39 (e : Evidence) :
    review check_925c3ed63582_39 e = outcome check_925c3ed63582_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_39.context = .yes ∧ e.party check_925c3ed63582_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_39.action = .yes ∧ qualification check_925c3ed63582_39 e = .yes :=
  review_iff check_925c3ed63582_39 e
example : tests check_925c3ed63582_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十四条（节选）　临街店面经营者应按照规定的范围和区域经营，不得超出经营场所门窗、外墙等经营区域进行店外经营、作业、堆放货物、张贴宣传广告或者展示商品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_925c3ed63582_44 : Rule :=
  ⟨"临街店面经营者应按照规定的范围和区域经营，", "本分句依上下文确定的适用主体", "", "超出经营场所门窗、外墙等经营区域进行店外经营、作业、堆放货物、张贴宣传广告或者展示商品", .ban⟩
theorem rule_925c3ed63582_44 (e : Evidence) :
    review check_925c3ed63582_44 e = outcome check_925c3ed63582_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_925c3ed63582_44.context = .yes ∧ e.party check_925c3ed63582_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_925c3ed63582_44.action = .yes ∧ qualification check_925c3ed63582_44 e = .yes :=
  review_iff check_925c3ed63582_44 e
example : tests check_925c3ed63582_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十四条（节选）　州、县（市）、乡镇人民政府应当指导农牧业生产经营者减少化肥、农药等农业投入品，推进废弃农用薄膜、农药肥料包装等废弃物的回收利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6fea64d53765_14 : Rule :=
  ⟨"州、县（市）、乡镇人民政府", "州、县（市）、乡镇人民政府", "", "指导农牧业生产经营者减少化肥、农药等农业投入品，推进废弃农用薄膜、农药肥料包装等废弃物的回收利用", .duty⟩
theorem rule_6fea64d53765_14 (e : Evidence) :
    review check_6fea64d53765_14 e = outcome check_6fea64d53765_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_14.context = .yes ∧ e.party check_6fea64d53765_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_14.action = .yes ∧ qualification check_6fea64d53765_14 e = .yes :=
  review_iff check_6fea64d53765_14 e
example : tests check_6fea64d53765_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十一条（节选）　国家机关、学校、医院、养老机构等单位的食堂应当建立健全用餐人数预测、食材采购、加工制作、剩余食品处理以及餐厨垃圾计量管理等相关制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6fea64d53765_21 : Rule :=
  ⟨"国家机关、学校、医院、养老机构等单位的食堂", "本分句依上下文确定的适用主体", "", "建立健全用餐人数预测、食材采购、加工制作、剩余食品处理以及餐厨垃圾计量管理等相关制度", .duty⟩
theorem rule_6fea64d53765_21 (e : Evidence) :
    review check_6fea64d53765_21 e = outcome check_6fea64d53765_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_21.context = .yes ∧ e.party check_6fea64d53765_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_21.action = .yes ∧ qualification check_6fea64d53765_21 e = .yes :=
  review_iff check_6fea64d53765_21 e
example : tests check_6fea64d53765_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三十一条（节选）　危险废物的收集、贮存、转移、利用和处置，应当严格执行国家有关许可、识别标志、管理计划、管理台账、转移联单、应急预案、污染防治等规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6fea64d53765_31 : Rule :=
  ⟨"危险废物的收集、贮存、转移、利用和处置，", "本分句依上下文确定的适用主体", "", "严格执行国家有关许可、识别标志、管理计划、管理台账、转移联单、应急预案、污染防治等规定", .duty⟩
theorem rule_6fea64d53765_31 (e : Evidence) :
    review check_6fea64d53765_31 e = outcome check_6fea64d53765_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_31.context = .yes ∧ e.party check_6fea64d53765_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_31.action = .yes ∧ qualification check_6fea64d53765_31 e = .yes :=
  review_iff check_6fea64d53765_31 e
example : tests check_6fea64d53765_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第五条（节选）　州、县（市）人民政府发展改革、公安、司法行政、财政、生态环境、自然资源、科技、水行政、卫生健康、工业商务和信息化、交通运输、市场监督管理、应急管理等部门，应当按照职责分工，负责野生动物保护相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_5 : Rule :=
  ⟨"州、县（市）人民政府发展改革、公安、司法行政、财政、生态环境、自然资源、科技、水行政、卫生健康、工业商务和信息化、交通运输、市场监督管理、应急管理等部门，", "本分句依上下文确定的适用主体", "", "按照职责分工，负责野生动物保护相关工作", .duty⟩
theorem rule_c31caf11170d_5 (e : Evidence) :
    review check_c31caf11170d_5 e = outcome check_c31caf11170d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_5.context = .yes ∧ e.party check_c31caf11170d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_5.action = .yes ∧ qualification check_c31caf11170d_5 e = .yes :=
  review_iff check_c31caf11170d_5 e
example : tests check_c31caf11170d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第六条（节选）　承担野生动物保护职责的生态管护员应当对野生动物及其栖息地开展日常巡护活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_6 : Rule :=
  ⟨"承担野生动物保护职责的生态管护员", "本分句依上下文确定的适用主体", "", "对野生动物及其栖息地开展日常巡护活动", .duty⟩
theorem rule_c31caf11170d_6 (e : Evidence) :
    review check_c31caf11170d_6 e = outcome check_c31caf11170d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_6.context = .yes ∧ e.party check_c31caf11170d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_6.action = .yes ∧ qualification check_c31caf11170d_6 e = .yes :=
  review_iff check_c31caf11170d_6 e
example : tests check_c31caf11170d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第八条（节选）　州、县（市）人民政府及其野生动物保护主管部门应当使用国家通用语言文字和藏语言文字，宣传普及野生动物保护法律法规和科学知识，将国家重点保护野生动物名录和有重要生态、科学、社会价值的陆生野生动物名录、地方重点保护野生动物名录制作成宣传手册，向社会公众进行宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_8 : Rule :=
  ⟨"州、县（市）人民政府及其野生动物保护主管部门", "州、县（市）人民政府及其野生动物保护主管部门", "", "使用国家通用语言文字和藏语言文字，宣传普及野生动物保护法律法规和科学知识，将国家重点保护野生动物名录和有重要生态、科学、社会价值的陆生野生动物名录、地方重点保护野生动物名录制作成宣传手册，向社会公众进行宣传", .duty⟩
theorem rule_c31caf11170d_8 (e : Evidence) :
    review check_c31caf11170d_8 e = outcome check_c31caf11170d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_8.context = .yes ∧ e.party check_c31caf11170d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_8.action = .yes ∧ qualification check_c31caf11170d_8 e = .yes :=
  review_iff check_c31caf11170d_8 e
example : tests check_c31caf11170d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第九条（节选）　州、县（市）人民政府及其野生动物保护主管部门应当加强野生动物保护队伍建设，组织开展对相关从业人员野生动物保护法律法规和专业知识培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_9 : Rule :=
  ⟨"州、县（市）人民政府及其野生动物保护主管部门", "州、县（市）人民政府及其野生动物保护主管部门", "", "加强野生动物保护队伍建设，组织开展对相关从业人员野生动物保护法律法规和专业知识培训", .duty⟩
theorem rule_c31caf11170d_9 (e : Evidence) :
    review check_c31caf11170d_9 e = outcome check_c31caf11170d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_9.context = .yes ∧ e.party check_c31caf11170d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_9.action = .yes ∧ qualification check_c31caf11170d_9 e = .yes :=
  review_iff check_c31caf11170d_9 e
example : tests check_c31caf11170d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十条（节选）　州、县（市）人民政府野生动物保护主管部门应当对本行政区域野生动物及其栖息地进行调查、监测和评估，建立健全野生动物及其栖息地档案和数据库，根据野生动物的珍稀程度、濒危状况以及生态、科学、社会价值，分级分类绘制重点保护野生动物及其栖息地分布图，推进野生动物及其栖息地保护数字化、信息化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_10 : Rule :=
  ⟨"州、县（市）人民政府野生动物保护主管部门", "州、县（市）人民政府野生动物保护主管部门", "", "对本行政区域野生动物及其栖息地进行调查、监测和评估，建立健全野生动物及其栖息地档案和数据库，根据野生动物的珍稀程度、濒危状况以及生态、科学、社会价值，分级分类绘制重点保护野生动物及其栖息地分布图，推进野生动物及其栖息地保护数字化、信息化", .duty⟩
theorem rule_c31caf11170d_10 (e : Evidence) :
    review check_c31caf11170d_10 e = outcome check_c31caf11170d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_10.context = .yes ∧ e.party check_c31caf11170d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_10.action = .yes ∧ qualification check_c31caf11170d_10 e = .yes :=
  review_iff check_c31caf11170d_10 e
example : tests check_c31caf11170d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十一条（节选）　州、县（市）人民政府应当对本行政区域内纳入国家重点保护野生动物名录和有重要生态、科学、社会价值的陆生野生动物名录、地方重点保护野生动物名录的野生动物，依法实行分类分级保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_11 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "对本行政区域内纳入国家重点保护野生动物名录和有重要生态、科学、社会价值的陆生野生动物名录、地方重点保护野生动物名录的野生动物，依法实行分类分级保护", .duty⟩
theorem rule_c31caf11170d_11 (e : Evidence) :
    review check_c31caf11170d_11 e = outcome check_c31caf11170d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_11.context = .yes ∧ e.party check_c31caf11170d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_11.action = .yes ∧ qualification check_c31caf11170d_11 e = .yes :=
  review_iff check_c31caf11170d_11 e
example : tests check_c31caf11170d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十二条（节选）　机场、铁路、公路、水利水电、风电、光伏发电、草原网围栏等项目的选址选线，应当避让自然保护地以及其他野生动物重要栖息地、迁徙洄游通道；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_12 : Rule :=
  ⟨"机场、铁路、公路、水利水电、风电、光伏发电、草原网围栏等项目的选址选线，", "本分句依上下文确定的适用主体", "", "避让自然保护地以及其他野生动物重要栖息地、迁徙洄游通道", .duty⟩
theorem rule_c31caf11170d_12 (e : Evidence) :
    review check_c31caf11170d_12 e = outcome check_c31caf11170d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_12.context = .yes ∧ e.party check_c31caf11170d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_12.action = .yes ∧ qualification check_c31caf11170d_12 e = .yes :=
  review_iff check_c31caf11170d_12 e
example : tests check_c31caf11170d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十四条（节选）　任何组织和个人发现伤病、饥饿、受困、迷途等需要救护的野生保护动物时，应当及时报告当地野生动物保护主管部门或者野生动物收容救护机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_14 : Rule :=
  ⟨"任何组织和个人发现伤病、饥饿、受困、迷途等需要救护的野生保护动物时，", "本分句依上下文确定的适用主体", "及时", "报告当地野生动物保护主管部门或者野生动物收容救护机构", .duty⟩
theorem rule_c31caf11170d_14 (e : Evidence) :
    review check_c31caf11170d_14 e = outcome check_c31caf11170d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_14.context = .yes ∧ e.party check_c31caf11170d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_14.action = .yes ∧ qualification check_c31caf11170d_14 e = .yes :=
  review_iff check_c31caf11170d_14 e
example : tests check_c31caf11170d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十五条（节选）　在陆生野生动物可能造成危害地区，应当采取发布预警信息、设置警示牌、修建防护设施、发放宣传手册、组织防护技术培训等措施，预防、控制野生动物可能造成的危害，保障人身、财产安全和农牧业生产。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_15 : Rule :=
  ⟨"在陆生野生动物可能造成危害地区，", "本分句依上下文确定的适用主体", "", "采取发布预警信息、设置警示牌、修建防护设施、发放宣传手册、组织防护技术培训等措施，预防、控制野生动物可能造成的危害，保障人身、财产安全和农牧业生产", .duty⟩
theorem rule_c31caf11170d_15 (e : Evidence) :
    review check_c31caf11170d_15 e = outcome check_c31caf11170d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_15.context = .yes ∧ e.party check_c31caf11170d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_15.action = .yes ∧ qualification check_c31caf11170d_15 e = .yes :=
  review_iff check_c31caf11170d_15 e
example : tests check_c31caf11170d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十七条（节选）　州、县（市）行政机关、检察机关、审判机关等，对依法没收的野生动物及其制品，应当交由野生动物保护主管部门或者有关保护区域管理机构按规定处置，或者经州、县（市）人民政府野生动物保护主管部门同意，交由相关科研机构用于科学研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_17 : Rule :=
  ⟨"州、县（市）行政机关、检察机关、审判机关等，对依法没收的野生动物及其制品，", "本分句依上下文确定的适用主体", "", "交由野生动物保护主管部门或者有关保护区域管理机构按规定处置，或者经州、县（市）人民政府野生动物保护主管部门同意，交由相关科研机构用于科学研究", .duty⟩
theorem rule_c31caf11170d_17 (e : Evidence) :
    review check_c31caf11170d_17 e = outcome check_c31caf11170d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_17.context = .yes ∧ e.party check_c31caf11170d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_17.action = .yes ∧ qualification check_c31caf11170d_17 e = .yes :=
  review_iff check_c31caf11170d_17 e
example : tests check_c31caf11170d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第十九条（节选）　对于正在危及或者可能继续危及人身安全的野生动物，有关部门（单位）、个人可以根据现场情况，采取应急控制或者紧急避险措施，并将处置情况及时上报州、县（市）人民政府野生动物主管部门。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_19 : Rule :=
  ⟨"对于正在危及或者可能继续危及人身安全的野生动物", "有关部门（单位）、个人", "", "根据现场情况，采取应急控制或者紧急避险措施，并将处置情况及时上报州、县（市）人民政府野生动物主管部门", .choice⟩
theorem rule_c31caf11170d_19 (e : Evidence) :
    review check_c31caf11170d_19 e = outcome check_c31caf11170d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_19.context = .yes ∧ e.party check_c31caf11170d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_19.action = .yes ∧ qualification check_c31caf11170d_19 e = .yes :=
  review_iff check_c31caf11170d_19 e
example : tests check_c31caf11170d_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第二十一条（节选）　州、县（市）人民政府应当建立由林业和草原、渔业主管部门牵头，各相关部门配合的野生动物联合执法工作协调机制，加强野生动物保护联合执法工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c31caf11170d_21 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立由林业和草原、渔业主管部门牵头，各相关部门配合的野生动物联合执法工作协调机制，加强野生动物保护联合执法工作", .duty⟩
theorem rule_c31caf11170d_21 (e : Evidence) :
    review check_c31caf11170d_21 e = outcome check_c31caf11170d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31caf11170d_21.context = .yes ∧ e.party check_c31caf11170d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31caf11170d_21.action = .yes ∧ qualification check_c31caf11170d_21 e = .yes :=
  review_iff check_c31caf11170d_21 e
example : tests check_c31caf11170d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
