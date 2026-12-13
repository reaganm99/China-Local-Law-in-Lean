import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第五条（节选）　开发区应当为企业和个人创造良好的投资、研究、开发、经营环境和创业就业条件，依法保护其合法权益。
同一义务下的连续要求记录
-/
def check_71aceb39468a_5 : Rule :=
  ⟨"开发区", ["为企业和个人创造良好的投资、研究、开发、经营环境和创业就业条件", "依法保护其合法权益"]⟩
theorem rule_71aceb39468a_5 (e : Evidence) :
    complete check_71aceb39468a_5 e = true ↔ e.sameCase = true ∧ e.context check_71aceb39468a_5.subject = .yes ∧
      (∃ a ∈ check_71aceb39468a_5.actions, documented check_71aceb39468a_5 e a = true) ∧
      ∀ a ∈ check_71aceb39468a_5.actions, e.applicable a = .no ∨ documented check_71aceb39468a_5 e a = true :=
  complete_iff check_71aceb39468a_5 e
set_option maxRecDepth 4096 in
example : tests check_71aceb39468a_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十七条（节选）　开发区管委会应当发挥园区的优势和作用，根据园区建设需求，促进产业融合、区域融合，推进地下综合管廊建设，优先推广装配式建筑建设，支持建设数字化智能园区。
同一义务下的连续要求记录
-/
def check_71aceb39468a_17 : Rule :=
  ⟨"开发区管委会", ["发挥园区的优势和作用", "根据园区建设需求", "促进产业融合、区域融合", "推进地下综合管廊建设", "优先推广装配式建筑建设", "支持建设数字化智能园区"]⟩
theorem rule_71aceb39468a_17 (e : Evidence) :
    complete check_71aceb39468a_17 e = true ↔ e.sameCase = true ∧ e.context check_71aceb39468a_17.subject = .yes ∧
      (∃ a ∈ check_71aceb39468a_17.actions, documented check_71aceb39468a_17 e a = true) ∧
      ∀ a ∈ check_71aceb39468a_17.actions, e.applicable a = .no ∨ documented check_71aceb39468a_17 e a = true :=
  complete_iff check_71aceb39468a_17 e
set_option maxRecDepth 4096 in
example : tests check_71aceb39468a_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十三条（节选）　开发区产业发展应当坚持创新引领、二三产联动、开放合作、绿色发展的原则，重点发展现代服务业和先进制造业。
同一义务下的连续要求记录
-/
def check_71aceb39468a_23 : Rule :=
  ⟨"开发区产业发展", ["坚持创新引领、二三产联动、开放合作、绿色发展的原则", "重点发展现代服务业和先进制造业"]⟩
theorem rule_71aceb39468a_23 (e : Evidence) :
    complete check_71aceb39468a_23 e = true ↔ e.sameCase = true ∧ e.context check_71aceb39468a_23.subject = .yes ∧
      (∃ a ∈ check_71aceb39468a_23.actions, documented check_71aceb39468a_23 e a = true) ∧
      ∀ a ∈ check_71aceb39468a_23.actions, e.applicable a = .no ∨ documented check_71aceb39468a_23 e a = true :=
  complete_iff check_71aceb39468a_23 e
set_option maxRecDepth 4096 in
example : tests check_71aceb39468a_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十三条（节选）　开发区应当鼓励和引导外资、社会资本参与开发区公共产品和公共服务项目的投资、运营管理，提高公共产品和公共服务供给能力。
同一义务下的连续要求记录
-/
def check_71aceb39468a_33 : Rule :=
  ⟨"开发区", ["鼓励和引导外资、社会资本参与开发区公共产品和公共服务项目的投资、运营管理", "提高公共产品和公共服务供给能力"]⟩
theorem rule_71aceb39468a_33 (e : Evidence) :
    complete check_71aceb39468a_33 e = true ↔ e.sameCase = true ∧ e.context check_71aceb39468a_33.subject = .yes ∧
      (∃ a ∈ check_71aceb39468a_33.actions, documented check_71aceb39468a_33 e a = true) ∧
      ∀ a ∈ check_71aceb39468a_33.actions, e.applicable a = .no ∨ documented check_71aceb39468a_33 e a = true :=
  complete_iff check_71aceb39468a_33 e
set_option maxRecDepth 4096 in
example : tests check_71aceb39468a_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第八条（节选）　广播、电视、报纸、网络等媒体应当开展专利知识和专利法律、法规宣传，增强全社会的专利意识。
同一义务下的连续要求记录
-/
def check_eed0a35e25bf_8 : Rule :=
  ⟨"广播、电视、报纸、网络等媒体", ["开展专利知识和专利法律、法规宣传", "增强全社会的专利意识"]⟩
theorem rule_eed0a35e25bf_8 (e : Evidence) :
    complete check_eed0a35e25bf_8 e = true ↔ e.sameCase = true ∧ e.context check_eed0a35e25bf_8.subject = .yes ∧
      (∃ a ∈ check_eed0a35e25bf_8.actions, documented check_eed0a35e25bf_8 e a = true) ∧
      ∀ a ∈ check_eed0a35e25bf_8.actions, e.applicable a = .no ∨ documented check_eed0a35e25bf_8 e a = true :=
  complete_iff check_eed0a35e25bf_8 e
set_option maxRecDepth 4096 in
example : tests check_eed0a35e25bf_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十六条（节选）　乡、民族乡、镇人民代表大会会议通过的决议、决定应当报上一级人民代表大会常务委员会备案，并加强监督检查和跟踪问效，保障决议、决定的有效实施。
同一义务下的连续要求记录
-/
def check_6407868738d0_26 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会会议通过的决议、决定", ["报上一级人民代表大会常务委员会备案", "并加强监督检查和跟踪问效", "保障决议、决定的有效实施"]⟩
theorem rule_6407868738d0_26 (e : Evidence) :
    complete check_6407868738d0_26 e = true ↔ e.sameCase = true ∧ e.context check_6407868738d0_26.subject = .yes ∧
      (∃ a ∈ check_6407868738d0_26.actions, documented check_6407868738d0_26 e a = true) ∧
      ∀ a ∈ check_6407868738d0_26.actions, e.applicable a = .no ∨ documented check_6407868738d0_26 e a = true :=
  complete_iff check_6407868738d0_26 e
set_option maxRecDepth 4096 in
example : tests check_6407868738d0_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十六条（节选）　县级以上市场监督管理部门对用户、消费者就产品质量的投诉应当及时作出处理，并通知生产者、销售者执行。
同一义务下的连续要求记录
-/
def check_8cdc854803cc_26 : Rule :=
  ⟨"县级以上市场监督管理部门对用户、消费者就产品质量的投诉", ["及时作出处理", "并通知生产者、销售者执行"]⟩
theorem rule_8cdc854803cc_26 (e : Evidence) :
    complete check_8cdc854803cc_26 e = true ↔ e.sameCase = true ∧ e.context check_8cdc854803cc_26.subject = .yes ∧
      (∃ a ∈ check_8cdc854803cc_26.actions, documented check_8cdc854803cc_26 e a = true) ∧
      ∀ a ∈ check_8cdc854803cc_26.actions, e.applicable a = .no ∨ documented check_8cdc854803cc_26 e a = true :=
  complete_iff check_8cdc854803cc_26 e
set_option maxRecDepth 4096 in
example : tests check_8cdc854803cc_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第五条（节选）　代表应当围绕党中央决策部署，围绕完整准确全面贯彻新时代党的治疆方略，围绕自治区党委工作安排，围绕关系自治区改革发展稳定和人民群众切身利益、社会普遍关注的重大问题，对自治区人民代表大会及其常务委员会、人民政府及其组成部门、监察委员会、高级人民法院、人民检察院和其他有关机关、组织的工作提出建议。
同一义务下的连续要求记录
-/
def check_2f7eb99c2b52_5 : Rule :=
  ⟨"代表", ["围绕党中央决策部署", "围绕完整准确全面贯彻新时代党的治疆方略", "围绕自治区党委工作安排", "围绕关系自治区改革发展稳定和人民群众切身利益、社会普遍关注的重大问题", "对自治区人民代表大会及其常务委员会、人民政府及其组成部门、监察委员会、高级人民法院、人民检察院和其他有关机关、组织的工作提出建议"]⟩
theorem rule_2f7eb99c2b52_5 (e : Evidence) :
    complete check_2f7eb99c2b52_5 e = true ↔ e.sameCase = true ∧ e.context check_2f7eb99c2b52_5.subject = .yes ∧
      (∃ a ∈ check_2f7eb99c2b52_5.actions, documented check_2f7eb99c2b52_5 e a = true) ∧
      ∀ a ∈ check_2f7eb99c2b52_5.actions, e.applicable a = .no ∨ documented check_2f7eb99c2b52_5 e a = true :=
  complete_iff check_2f7eb99c2b52_5 e
set_option maxRecDepth 4096 in
example : tests check_2f7eb99c2b52_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第九条（节选）　常委会组成人员应当遵守常委会议事规则和其他有关规定，严守会议纪律。
同一义务下的连续要求记录
-/
def check_d9ce1acfd9b9_9 : Rule :=
  ⟨"常委会组成人员", ["遵守常委会议事规则和其他有关规定", "严守会议纪律"]⟩
theorem rule_d9ce1acfd9b9_9 (e : Evidence) :
    complete check_d9ce1acfd9b9_9 e = true ↔ e.sameCase = true ∧ e.context check_d9ce1acfd9b9_9.subject = .yes ∧
      (∃ a ∈ check_d9ce1acfd9b9_9.actions, documented check_d9ce1acfd9b9_9 e a = true) ∧
      ∀ a ∈ check_d9ce1acfd9b9_9.actions, e.applicable a = .no ∨ documented check_d9ce1acfd9b9_9 e a = true :=
  complete_iff check_d9ce1acfd9b9_9 e
set_option maxRecDepth 4096 in
example : tests check_d9ce1acfd9b9_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十一条（节选）　常委会组成人员应当根据常委会工作安排，按照分工参加常委会组织的执法检查、视察、调查等工作，积极撰写各类报告，为常委会依法决策提供依据。
同一义务下的连续要求记录
-/
def check_d9ce1acfd9b9_11 : Rule :=
  ⟨"常委会组成人员", ["根据常委会工作安排", "按照分工参加常委会组织的执法检查、视察、调查等工作", "积极撰写各类报告", "为常委会依法决策提供依据"]⟩
theorem rule_d9ce1acfd9b9_11 (e : Evidence) :
    complete check_d9ce1acfd9b9_11 e = true ↔ e.sameCase = true ∧ e.context check_d9ce1acfd9b9_11.subject = .yes ∧
      (∃ a ∈ check_d9ce1acfd9b9_11.actions, documented check_d9ce1acfd9b9_11 e a = true) ∧
      ∀ a ∈ check_d9ce1acfd9b9_11.actions, e.applicable a = .no ∨ documented check_d9ce1acfd9b9_11 e a = true :=
  complete_iff check_d9ce1acfd9b9_11 e
set_option maxRecDepth 4096 in
example : tests check_d9ce1acfd9b9_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第八条（节选）　常务委员会组成人员应当勤勉尽责，认真审议各项议案和报告，严格遵守会议纪律。
同一义务下的连续要求记录
-/
def check_f9fdba8a2601_8 : Rule :=
  ⟨"常务委员会组成人员", ["勤勉尽责", "认真审议各项议案和报告", "严格遵守会议纪律"]⟩
theorem rule_f9fdba8a2601_8 (e : Evidence) :
    complete check_f9fdba8a2601_8 e = true ↔ e.sameCase = true ∧ e.context check_f9fdba8a2601_8.subject = .yes ∧
      (∃ a ∈ check_f9fdba8a2601_8.actions, documented check_f9fdba8a2601_8 e a = true) ∧
      ∀ a ∈ check_f9fdba8a2601_8.actions, e.applicable a = .no ∨ documented check_f9fdba8a2601_8 e a = true :=
  complete_iff check_f9fdba8a2601_8 e
set_option maxRecDepth 4096 in
example : tests check_f9fdba8a2601_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第十九条（节选）　招商引资成果应当依法在政府网站公开，接受社会监督。
同一义务下的连续要求记录
-/
def check_a23cba3fdac8_19 : Rule :=
  ⟨"招商引资成果", ["依法在政府网站公开", "接受社会监督"]⟩
theorem rule_a23cba3fdac8_19 (e : Evidence) :
    complete check_a23cba3fdac8_19 e = true ↔ e.sameCase = true ∧ e.context check_a23cba3fdac8_19.subject = .yes ∧
      (∃ a ∈ check_a23cba3fdac8_19.actions, documented check_a23cba3fdac8_19 e a = true) ∧
      ∀ a ∈ check_a23cba3fdac8_19.actions, e.applicable a = .no ∨ documented check_a23cba3fdac8_19 e a = true :=
  complete_iff check_a23cba3fdac8_19 e
set_option maxRecDepth 4096 in
example : tests check_a23cba3fdac8_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十八条（节选）　自治区人民政府商务、发展改革、交通运输等部门及海关应当依法精简进出口环节审批事项，规范口岸收费，优化通关流程，提高通关效率。
同一义务下的连续要求记录
-/
def check_a23cba3fdac8_48 : Rule :=
  ⟨"自治区人民政府商务、发展改革、交通运输等部门及海关", ["依法精简进出口环节审批事项", "规范口岸收费", "优化通关流程", "提高通关效率"]⟩
theorem rule_a23cba3fdac8_48 (e : Evidence) :
    complete check_a23cba3fdac8_48 e = true ↔ e.sameCase = true ∧ e.context check_a23cba3fdac8_48.subject = .yes ∧
      (∃ a ∈ check_a23cba3fdac8_48.actions, documented check_a23cba3fdac8_48 e a = true) ∧
      ∀ a ∈ check_a23cba3fdac8_48.actions, e.applicable a = .no ∨ documented check_a23cba3fdac8_48 e a = true :=
  complete_iff check_a23cba3fdac8_48 e
set_option maxRecDepth 4096 in
example : tests check_a23cba3fdac8_48 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四条（节选）　行政机关办理政务服务事项应当遵循依法诚信、公开公正、廉洁规范、便民高效的原则，充分利用数字化、信息化、智能化手段，优化办理流程、简化办理环节、减少申请材料、缩短办理时限、降低办事成本，为群众和企业提供便利化的政务服务。
同一义务下的连续要求记录
-/
def check_cd4ddf46377b_4 : Rule :=
  ⟨"行政机关办理政务服务事项", ["遵循依法诚信、公开公正、廉洁规范、便民高效的原则", "充分利用数字化、信息化、智能化手段", "优化办理流程、简化办理环节、减少申请材料、缩短办理时限、降低办事成本", "为群众和企业提供便利化的政务服务"]⟩
theorem rule_cd4ddf46377b_4 (e : Evidence) :
    complete check_cd4ddf46377b_4 e = true ↔ e.sameCase = true ∧ e.context check_cd4ddf46377b_4.subject = .yes ∧
      (∃ a ∈ check_cd4ddf46377b_4.actions, documented check_cd4ddf46377b_4 e a = true) ∧
      ∀ a ∈ check_cd4ddf46377b_4.actions, e.applicable a = .no ∨ documented check_cd4ddf46377b_4 e a = true :=
  complete_iff check_cd4ddf46377b_4 e
set_option maxRecDepth 4096 in
example : tests check_cd4ddf46377b_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第十三条（节选）　政务服务事项清单和办事指南应当通过各级人民政府门户网站、政务服务大厅、一体化在线政务服务平台（以下简称一体化平台）、移动终端、自助终端等途径对外公开，并支持应用程序、二维码等方式浏览查询，实行同源管理、同源发布。
同一义务下的连续要求记录
-/
def check_cd4ddf46377b_13 : Rule :=
  ⟨"政务服务事项清单和办事指南", ["通过各级人民政府门户网站、政务服务大厅、一体化在线政务服务平台（以下简称一体化平台）、移动终端、自助终端等途径对外公开", "并支持应用程序、二维码等方式浏览查询", "实行同源管理、同源发布"]⟩
theorem rule_cd4ddf46377b_13 (e : Evidence) :
    complete check_cd4ddf46377b_13 e = true ↔ e.sameCase = true ∧ e.context check_cd4ddf46377b_13.subject = .yes ∧
      (∃ a ∈ check_cd4ddf46377b_13.actions, documented check_cd4ddf46377b_13 e a = true) ∧
      ∀ a ∈ check_cd4ddf46377b_13.actions, e.applicable a = .no ∨ documented check_cd4ddf46377b_13 e a = true :=
  complete_iff check_cd4ddf46377b_13 e
set_option maxRecDepth 4096 in
example : tests check_cd4ddf46377b_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十八条（节选）　自治区人民政府应当加强自治区一体化平台建设，完善在线服务功能，推动政务信息系统整合，促进政务服务跨地区、跨部门、跨层级数据共享和业务协同。
同一义务下的连续要求记录
-/
def check_cd4ddf46377b_28 : Rule :=
  ⟨"自治区人民政府", ["加强自治区一体化平台建设", "完善在线服务功能", "推动政务信息系统整合", "促进政务服务跨地区、跨部门、跨层级数据共享和业务协同"]⟩
theorem rule_cd4ddf46377b_28 (e : Evidence) :
    complete check_cd4ddf46377b_28 e = true ↔ e.sameCase = true ∧ e.context check_cd4ddf46377b_28.subject = .yes ∧
      (∃ a ∈ check_cd4ddf46377b_28.actions, documented check_cd4ddf46377b_28 e a = true) ∧
      ∀ a ∈ check_cd4ddf46377b_28.actions, e.applicable a = .no ∨ documented check_cd4ddf46377b_28 e a = true :=
  complete_iff check_cd4ddf46377b_28 e
set_option maxRecDepth 4096 in
example : tests check_cd4ddf46377b_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十一条（节选）　自治区人民政府应当加强自治区12345平台建设，实现语音转接、系统互换、数据共享等功能。
同一义务下的连续要求记录
-/
def check_cd4ddf46377b_41 : Rule :=
  ⟨"自治区人民政府", ["加强自治区12345平台建设", "实现语音转接、系统互换、数据共享等功能"]⟩
theorem rule_cd4ddf46377b_41 (e : Evidence) :
    complete check_cd4ddf46377b_41 e = true ↔ e.sameCase = true ∧ e.context check_cd4ddf46377b_41.subject = .yes ∧
      (∃ a ∈ check_cd4ddf46377b_41.actions, documented check_cd4ddf46377b_41 e a = true) ∧
      ∀ a ∈ check_cd4ddf46377b_41.actions, e.applicable a = .no ∨ documented check_cd4ddf46377b_41 e a = true :=
  complete_iff check_cd4ddf46377b_41 e
set_option maxRecDepth 4096 in
example : tests check_cd4ddf46377b_41 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十六条（节选）　自治区人民政府信息化主管部门应当会同有关部门，制定信息资源开发标准体系和目录。
同一义务下的连续要求记录
-/
def check_1ac8ba9c4060_26 : Rule :=
  ⟨"自治区人民政府信息化主管部门", ["会同有关部门", "制定信息资源开发标准体系和目录"]⟩
theorem rule_1ac8ba9c4060_26 (e : Evidence) :
    complete check_1ac8ba9c4060_26 e = true ↔ e.sameCase = true ∧ e.context check_1ac8ba9c4060_26.subject = .yes ∧
      (∃ a ∈ check_1ac8ba9c4060_26.actions, documented check_1ac8ba9c4060_26 e a = true) ∧
      ∀ a ∈ check_1ac8ba9c4060_26.actions, e.applicable a = .no ∨ documented check_1ac8ba9c4060_26 e a = true :=
  complete_iff check_1ac8ba9c4060_26 e
set_option maxRecDepth 4096 in
example : tests check_1ac8ba9c4060_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十九条（节选）　县级以上人民政府应当制定有关政策，引导和支持信息产业发展。
同一义务下的连续要求记录
-/
def check_1ac8ba9c4060_29 : Rule :=
  ⟨"县级以上人民政府", ["制定有关政策", "引导和支持信息产业发展"]⟩
theorem rule_1ac8ba9c4060_29 (e : Evidence) :
    complete check_1ac8ba9c4060_29 e = true ↔ e.sameCase = true ∧ e.context check_1ac8ba9c4060_29.subject = .yes ∧
      (∃ a ∈ check_1ac8ba9c4060_29.actions, documented check_1ac8ba9c4060_29 e a = true) ∧
      ∀ a ∈ check_1ac8ba9c4060_29.actions, e.applicable a = .no ∨ documented check_1ac8ba9c4060_29 e a = true :=
  complete_iff check_1ac8ba9c4060_29 e
set_option maxRecDepth 4096 in
example : tests check_1ac8ba9c4060_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十六条（节选）　信息网络和信息系统的建设、运营、使用单位应当根据国家有关规定，确定本单位信息网络和信息系统的安全保护等级，并根据确定的安全保护等级进行建设和管理。
同一义务下的连续要求记录
-/
def check_1ac8ba9c4060_36 : Rule :=
  ⟨"信息网络和信息系统的建设、运营、使用单位", ["根据国家有关规定", "确定本单位信息网络和信息系统的安全保护等级", "并根据确定的安全保护等级进行建设和管理"]⟩
theorem rule_1ac8ba9c4060_36 (e : Evidence) :
    complete check_1ac8ba9c4060_36 e = true ↔ e.sameCase = true ∧ e.context check_1ac8ba9c4060_36.subject = .yes ∧
      (∃ a ∈ check_1ac8ba9c4060_36.actions, documented check_1ac8ba9c4060_36 e a = true) ∧
      ∀ a ∈ check_1ac8ba9c4060_36.actions, e.applicable a = .no ∨ documented check_1ac8ba9c4060_36 e a = true :=
  complete_iff check_1ac8ba9c4060_36 e
set_option maxRecDepth 4096 in
example : tests check_1ac8ba9c4060_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十八条（节选）　政府设立的公共图书馆应当广泛、系统收集地方文献信息和本地少数民族语言文字文献信息，保护传承地方历史文化和民族文化。
同一义务下的连续要求记录
-/
def check_31c23086a215_18 : Rule :=
  ⟨"政府设立的公共图书馆", ["广泛、系统收集地方文献信息和本地少数民族语言文字文献信息", "保护传承地方历史文化和民族文化"]⟩
theorem rule_31c23086a215_18 (e : Evidence) :
    complete check_31c23086a215_18 e = true ↔ e.sameCase = true ∧ e.context check_31c23086a215_18.subject = .yes ∧
      (∃ a ∈ check_31c23086a215_18.actions, documented check_31c23086a215_18 e a = true) ∧
      ∀ a ∈ check_31c23086a215_18.actions, e.applicable a = .no ∨ documented check_31c23086a215_18 e a = true :=
  complete_iff check_31c23086a215_18 e
set_option maxRecDepth 4096 in
example : tests check_31c23086a215_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十五条（节选）　公共图书馆应当设置少年儿童服务区域，配备符合其需要的文献信息资源、设施设备，开展相应的阅读指导和社会教育活动。
同一义务下的连续要求记录
-/
def check_31c23086a215_25 : Rule :=
  ⟨"公共图书馆", ["设置少年儿童服务区域", "配备符合其需要的文献信息资源、设施设备", "开展相应的阅读指导和社会教育活动"]⟩
theorem rule_31c23086a215_25 (e : Evidence) :
    complete check_31c23086a215_25 e = true ↔ e.sameCase = true ∧ e.context check_31c23086a215_25.subject = .yes ∧
      (∃ a ∈ check_31c23086a215_25.actions, documented check_31c23086a215_25 e a = true) ∧
      ∀ a ∈ check_31c23086a215_25.actions, e.applicable a = .no ∨ documented check_31c23086a215_25 e a = true :=
  complete_iff check_31c23086a215_25 e
set_option maxRecDepth 4096 in
example : tests check_31c23086a215_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十七条（节选）　公共图书馆应当组织开展习近平新时代中国特色社会主义思想、铸牢中华民族共同体意识、社会主义核心价值观、中华优秀传统文化、理想信念、法治观念、科学技术、人文修养、公共安全等为主题的全民阅读活动，提升各族群众的文化素养。
同一义务下的连续要求记录
-/
def check_31c23086a215_27 : Rule :=
  ⟨"公共图书馆", ["组织开展习近平新时代中国特色社会主义思想、铸牢中华民族共同体意识、社会主义核心价值观、中华优秀传统文化、理想信念、法治观念、科学技术、人文修养、公共安全等为主题的全民阅读活动", "提升各族群众的文化素养"]⟩
theorem rule_31c23086a215_27 (e : Evidence) :
    complete check_31c23086a215_27 e = true ↔ e.sameCase = true ∧ e.context check_31c23086a215_27.subject = .yes ∧
      (∃ a ∈ check_31c23086a215_27.actions, documented check_31c23086a215_27 e a = true) ∧
      ∀ a ∈ check_31c23086a215_27.actions, e.applicable a = .no ∨ documented check_31c23086a215_27 e a = true :=
  complete_iff check_31c23086a215_27 e
set_option maxRecDepth 4096 in
example : tests check_31c23086a215_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十条（节选）　农村公路养护应当遵循以县为主、分级负责、群众参与、保障畅通的原则，推进农村公路养护市场化、专业化。
同一义务下的连续要求记录
-/
def check_2cee74f49287_20 : Rule :=
  ⟨"农村公路养护", ["遵循以县为主、分级负责、群众参与、保障畅通的原则", "推进农村公路养护市场化、专业化"]⟩
theorem rule_2cee74f49287_20 (e : Evidence) :
    complete check_2cee74f49287_20 e = true ↔ e.sameCase = true ∧ e.context check_2cee74f49287_20.subject = .yes ∧
      (∃ a ∈ check_2cee74f49287_20.actions, documented check_2cee74f49287_20 e a = true) ∧
      ∀ a ∈ check_2cee74f49287_20.actions, e.applicable a = .no ∨ documented check_2cee74f49287_20 e a = true :=
  complete_iff check_2cee74f49287_20 e
set_option maxRecDepth 4096 in
example : tests check_2cee74f49287_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十条（节选）　县级以上人民政府应当制定有关扶持政策，通过鼓励社会资本参与、购买服务以及建立运营补助机制等方式，完善农村公路运输服务网络，促进农村客运发展，保障农村客运持续运营，为居民出行提供便利服务。
同一义务下的连续要求记录
-/
def check_2cee74f49287_40 : Rule :=
  ⟨"县级以上人民政府", ["制定有关扶持政策", "通过鼓励社会资本参与、购买服务以及建立运营补助机制等方式", "完善农村公路运输服务网络", "促进农村客运发展", "保障农村客运持续运营", "为居民出行提供便利服务"]⟩
theorem rule_2cee74f49287_40 (e : Evidence) :
    complete check_2cee74f49287_40 e = true ↔ e.sameCase = true ∧ e.context check_2cee74f49287_40.subject = .yes ∧
      (∃ a ∈ check_2cee74f49287_40.actions, documented check_2cee74f49287_40 e a = true) ∧
      ∀ a ∈ check_2cee74f49287_40.actions, e.applicable a = .no ∨ documented check_2cee74f49287_40 e a = true :=
  complete_iff check_2cee74f49287_40 e
set_option maxRecDepth 4096 in
example : tests check_2cee74f49287_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第三条（节选）　农田水利工作应当坚持中国共产党的领导，遵循政府主导、部门协作、社会参与、科学规划、因地制宜、节水高效、建管并重的原则。
同一义务下的连续要求记录
-/
def check_9c89897a85b7_3 : Rule :=
  ⟨"农田水利工作", ["坚持中国共产党的领导", "遵循政府主导、部门协作、社会参与、科学规划、因地制宜、节水高效、建管并重的原则"]⟩
theorem rule_9c89897a85b7_3 (e : Evidence) :
    complete check_9c89897a85b7_3 e = true ↔ e.sameCase = true ∧ e.context check_9c89897a85b7_3.subject = .yes ∧
      (∃ a ∈ check_9c89897a85b7_3.actions, documented check_9c89897a85b7_3 e a = true) ∧
      ∀ a ∈ check_9c89897a85b7_3.actions, e.applicable a = .no ∨ documented check_9c89897a85b7_3 e a = true :=
  complete_iff check_9c89897a85b7_3 e
set_option maxRecDepth 4096 in
example : tests check_9c89897a85b7_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十条（节选）　农田水利工程建设应当符合农田水利规划，履行相关审批程序，执行工程建设管理有关规定。
同一义务下的连续要求记录
-/
def check_9c89897a85b7_10 : Rule :=
  ⟨"农田水利工程建设", ["符合农田水利规划", "履行相关审批程序", "执行工程建设管理有关规定"]⟩
theorem rule_9c89897a85b7_10 (e : Evidence) :
    complete check_9c89897a85b7_10 e = true ↔ e.sameCase = true ∧ e.context check_9c89897a85b7_10.subject = .yes ∧
      (∃ a ∈ check_9c89897a85b7_10.actions, documented check_9c89897a85b7_10 e a = true) ∧
      ∀ a ∈ check_9c89897a85b7_10.actions, e.applicable a = .no ∨ documented check_9c89897a85b7_10 e a = true :=
  complete_iff check_9c89897a85b7_10 e
set_option maxRecDepth 4096 in
example : tests check_9c89897a85b7_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十六条（节选）　农田水利工程运行维护主体应当建立健全运行维护制度，按照有关规定进行调度，加强对农田水利工程的日常巡查、维修和养护，保障农田水利工程正常运行。
同一义务下的连续要求记录
-/
def check_9c89897a85b7_16 : Rule :=
  ⟨"农田水利工程运行维护主体", ["建立健全运行维护制度", "按照有关规定进行调度", "加强对农田水利工程的日常巡查、维修和养护", "保障农田水利工程正常运行"]⟩
theorem rule_9c89897a85b7_16 (e : Evidence) :
    complete check_9c89897a85b7_16 e = true ↔ e.sameCase = true ∧ e.context check_9c89897a85b7_16.subject = .yes ∧
      (∃ a ∈ check_9c89897a85b7_16.actions, documented check_9c89897a85b7_16 e a = true) ∧
      ∀ a ∈ check_9c89897a85b7_16.actions, e.applicable a = .no ∨ documented check_9c89897a85b7_16 e a = true :=
  complete_iff check_9c89897a85b7_16 e
set_option maxRecDepth 4096 in
example : tests check_9c89897a85b7_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四条（节选）　去极端化应当坚持党的宗教工作基本方针，坚持宗教中国化、法治化方向，积极引导宗教与社会主义社会相适应。
同一义务下的连续要求记录
-/
def check_5d58f533b518_4 : Rule :=
  ⟨"去极端化", ["坚持党的宗教工作基本方针", "坚持宗教中国化、法治化方向", "积极引导宗教与社会主义社会相适应"]⟩
theorem rule_5d58f533b518_4 (e : Evidence) :
    complete check_5d58f533b518_4 e = true ↔ e.sameCase = true ∧ e.context check_5d58f533b518_4.subject = .yes ∧
      (∃ a ∈ check_5d58f533b518_4.actions, documented check_5d58f533b518_4 e a = true) ∧
      ∀ a ∈ check_5d58f533b518_4.actions, e.applicable a = .no ∨ documented check_5d58f533b518_4 e a = true :=
  complete_iff check_5d58f533b518_4 e
set_option maxRecDepth 4096 in
example : tests check_5d58f533b518_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十五条（节选）　去极端化应当加强流动人口服务管理，发挥社区、行业部门以及各类企业作用，做好流动人口去极端化工作。
同一义务下的连续要求记录
-/
def check_5d58f533b518_15 : Rule :=
  ⟨"去极端化", ["加强流动人口服务管理", "发挥社区、行业部门以及各类企业作用", "做好流动人口去极端化工作"]⟩
theorem rule_5d58f533b518_15 (e : Evidence) :
    complete check_5d58f533b518_15 e = true ↔ e.sameCase = true ∧ e.context check_5d58f533b518_15.subject = .yes ∧
      (∃ a ∈ check_5d58f533b518_15.actions, documented check_5d58f533b518_15 e a = true) ∧
      ∀ a ∈ check_5d58f533b518_15.actions, e.applicable a = .no ∨ documented check_5d58f533b518_15 e a = true :=
  complete_iff check_5d58f533b518_15 e
set_option maxRecDepth 4096 in
example : tests check_5d58f533b518_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十条（节选）　学校应当对师生员工加强民族宗教政策教育，增强反分裂、反渗透意识。
同一义务下的连续要求记录
-/
def check_5d58f533b518_40 : Rule :=
  ⟨"学校", ["对师生员工加强民族宗教政策教育", "增强反分裂、反渗透意识"]⟩
theorem rule_5d58f533b518_40 (e : Evidence) :
    complete check_5d58f533b518_40 e = true ↔ e.sameCase = true ∧ e.context check_5d58f533b518_40.subject = .yes ∧
      (∃ a ∈ check_5d58f533b518_40.actions, documented check_5d58f533b518_40 e a = true) ∧
      ∀ a ∈ check_5d58f533b518_40.actions, e.applicable a = .no ∨ documented check_5d58f533b518_40 e a = true :=
  complete_iff check_5d58f533b518_40 e
set_option maxRecDepth 4096 in
example : tests check_5d58f533b518_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十条（节选）　口岸所在地的州、市（地）人民政府（行政公署）应当加强口岸查验基础设施、货物查验监管场地等建设，提升通关保障能力。
同一义务下的连续要求记录
-/
def check_a60e4d438bfa_10 : Rule :=
  ⟨"口岸所在地的州、市（地）人民政府（行政公署）", ["加强口岸查验基础设施、货物查验监管场地等建设", "提升通关保障能力"]⟩
theorem rule_a60e4d438bfa_10 (e : Evidence) :
    complete check_a60e4d438bfa_10 e = true ↔ e.sameCase = true ∧ e.context check_a60e4d438bfa_10.subject = .yes ∧
      (∃ a ∈ check_a60e4d438bfa_10.actions, documented check_a60e4d438bfa_10 e a = true) ∧
      ∀ a ∈ check_a60e4d438bfa_10.actions, e.applicable a = .no ∨ documented check_a60e4d438bfa_10 e a = true :=
  complete_iff check_a60e4d438bfa_10 e
set_option maxRecDepth 4096 in
example : tests check_a60e4d438bfa_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十三条（节选）　自治区、州、市（地）人民政府（行政公署）应当加强对内对外交流合作，健全与其他省（区、市）口岸跨区域合作机制，落实与毗邻国家相关机构的口岸会谈机制，协调推进与共建“一带一路”国家开展海关监管、认证认可、标准计量等方面的合作。
同一义务下的连续要求记录
-/
def check_a60e4d438bfa_23 : Rule :=
  ⟨"自治区、州、市（地）人民政府（行政公署）", ["加强对内对外交流合作", "健全与其他省（区、市）口岸跨区域合作机制", "落实与毗邻国家相关机构的口岸会谈机制", "协调推进与共建“一带一路”国家开展海关监管、认证认可、标准计量等方面的合作"]⟩
theorem rule_a60e4d438bfa_23 (e : Evidence) :
    complete check_a60e4d438bfa_23 e = true ↔ e.sameCase = true ∧ e.context check_a60e4d438bfa_23.subject = .yes ∧
      (∃ a ∈ check_a60e4d438bfa_23.actions, documented check_a60e4d438bfa_23 e a = true) ∧
      ∀ a ∈ check_a60e4d438bfa_23.actions, e.applicable a = .no ∨ documented check_a60e4d438bfa_23 e a = true :=
  complete_iff check_a60e4d438bfa_23 e
set_option maxRecDepth 4096 in
example : tests check_a60e4d438bfa_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十八条（节选）　口岸所在地的州、市（地）、县（市、区）人民政府（行政公署）应当营造市场化、法治化、国际化营商环境，完善公共服务体系，建立统一、高效、便利的政务服务平台，优化政务服务事项办理流程，为经营主体提供优质便捷服务。
同一义务下的连续要求记录
-/
def check_a60e4d438bfa_28 : Rule :=
  ⟨"口岸所在地的州、市（地）、县（市、区）人民政府（行政公署）", ["营造市场化、法治化、国际化营商环境", "完善公共服务体系", "建立统一、高效、便利的政务服务平台", "优化政务服务事项办理流程", "为经营主体提供优质便捷服务"]⟩
theorem rule_a60e4d438bfa_28 (e : Evidence) :
    complete check_a60e4d438bfa_28 e = true ↔ e.sameCase = true ∧ e.context check_a60e4d438bfa_28.subject = .yes ∧
      (∃ a ∈ check_a60e4d438bfa_28.actions, documented check_a60e4d438bfa_28 e a = true) ∧
      ∀ a ∈ check_a60e4d438bfa_28.actions, e.applicable a = .no ∨ documented check_a60e4d438bfa_28 e a = true :=
  complete_iff check_a60e4d438bfa_28 e
set_option maxRecDepth 4096 in
example : tests check_a60e4d438bfa_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十五条（节选）　司法鉴定人应当按照核定的业务范围，在一个司法鉴定机构中执业。
同一义务下的连续要求记录
-/
def check_4a59f2d6ac94_15 : Rule :=
  ⟨"司法鉴定人", ["按照核定的业务范围", "在一个司法鉴定机构中执业"]⟩
theorem rule_4a59f2d6ac94_15 (e : Evidence) :
    complete check_4a59f2d6ac94_15 e = true ↔ e.sameCase = true ∧ e.context check_4a59f2d6ac94_15.subject = .yes ∧
      (∃ a ∈ check_4a59f2d6ac94_15.actions, documented check_4a59f2d6ac94_15 e a = true) ∧
      ∀ a ∈ check_4a59f2d6ac94_15.actions, e.applicable a = .no ∨ documented check_4a59f2d6ac94_15 e a = true :=
  complete_iff check_4a59f2d6ac94_15 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四条（节选）　开展备案审查工作应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠的原则。
同一义务下的连续要求记录
-/
def check_b10fe4d451d5_4 : Rule :=
  ⟨"开展备案审查工作", ["坚持以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "坚持有件必备、有备必审、有错必纠的原则"]⟩
theorem rule_b10fe4d451d5_4 (e : Evidence) :
    complete check_b10fe4d451d5_4 e = true ↔ e.sameCase = true ∧ e.context check_b10fe4d451d5_4.subject = .yes ∧
      (∃ a ∈ check_b10fe4d451d5_4.actions, documented check_b10fe4d451d5_4 e a = true) ∧
      ∀ a ∈ check_b10fe4d451d5_4.actions, e.applicable a = .no ∨ documented check_b10fe4d451d5_4 e a = true :=
  complete_iff check_b10fe4d451d5_4 e
set_option maxRecDepth 4096 in
example : tests check_b10fe4d451d5_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第十九条（节选）　市场开办者应当与入场经营者签订使用场所、设施的协议，明确场地的面积、租赁期限、租金、违约责任、纠纷解决方式以及双方其他权利义务。
同一义务下的连续要求记录
-/
def check_d1a373923578_19 : Rule :=
  ⟨"市场开办者", ["与入场经营者签订使用场所、设施的协议", "明确场地的面积、租赁期限、租金、违约责任、纠纷解决方式以及双方其他权利义务"]⟩
theorem rule_d1a373923578_19 (e : Evidence) :
    complete check_d1a373923578_19 e = true ↔ e.sameCase = true ∧ e.context check_d1a373923578_19.subject = .yes ∧
      (∃ a ∈ check_d1a373923578_19.actions, documented check_d1a373923578_19 e a = true) ∧
      ∀ a ∈ check_d1a373923578_19.actions, e.applicable a = .no ∨ documented check_d1a373923578_19 e a = true :=
  complete_iff check_d1a373923578_19 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第三条（节选）　喀什古城保护应当遵循科学规划、保护为主、合理利用、规范管理的原则，保持历史风貌和文化延续性，建设宜居、宜业、宜游的喀什古城。
同一义务下的连续要求记录
-/
def check_57cd084872b5_3 : Rule :=
  ⟨"喀什古城保护", ["遵循科学规划、保护为主、合理利用、规范管理的原则", "保持历史风貌和文化延续性", "建设宜居、宜业、宜游的喀什古城"]⟩
theorem rule_57cd084872b5_3 (e : Evidence) :
    complete check_57cd084872b5_3 e = true ↔ e.sameCase = true ∧ e.context check_57cd084872b5_3.subject = .yes ∧
      (∃ a ∈ check_57cd084872b5_3.actions, documented check_57cd084872b5_3 e a = true) ∧
      ∀ a ∈ check_57cd084872b5_3.actions, e.applicable a = .no ∨ documented check_57cd084872b5_3 e a = true :=
  complete_iff check_57cd084872b5_3 e
set_option maxRecDepth 4096 in
example : tests check_57cd084872b5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第四条（节选）　地下水资源保护和管理应当坚持以水定城、以水定地、以水定人、以水定产，遵循统筹规划、节水优先、高效利用、系统治理的原则。
同一义务下的连续要求记录
-/
def check_3eeed51b503f_4 : Rule :=
  ⟨"地下水资源保护和管理", ["坚持以水定城、以水定地、以水定人、以水定产", "遵循统筹规划、节水优先、高效利用、系统治理的原则"]⟩
theorem rule_3eeed51b503f_4 (e : Evidence) :
    complete check_3eeed51b503f_4 e = true ↔ e.sameCase = true ∧ e.context check_3eeed51b503f_4.subject = .yes ∧
      (∃ a ∈ check_3eeed51b503f_4.actions, documented check_3eeed51b503f_4 e a = true) ∧
      ∀ a ∈ check_3eeed51b503f_4.actions, e.applicable a = .no ∨ documented check_3eeed51b503f_4 e a = true :=
  complete_iff check_3eeed51b503f_4 e
set_option maxRecDepth 4096 in
example : tests check_3eeed51b503f_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第十六条（节选）　非常规水源的利用应当纳入水资源统一配置，实行地表水、地下水、非常规水源的统一调度。
同一义务下的连续要求记录
-/
def check_3eeed51b503f_16 : Rule :=
  ⟨"非常规水源的利用", ["纳入水资源统一配置", "实行地表水、地下水、非常规水源的统一调度"]⟩
theorem rule_3eeed51b503f_16 (e : Evidence) :
    complete check_3eeed51b503f_16 e = true ↔ e.sameCase = true ∧ e.context check_3eeed51b503f_16.subject = .yes ∧
      (∃ a ∈ check_3eeed51b503f_16.actions, documented check_3eeed51b503f_16 e a = true) ∧
      ∀ a ∈ check_3eeed51b503f_16.actions, e.applicable a = .no ∨ documented check_3eeed51b503f_16 e a = true :=
  complete_iff check_3eeed51b503f_16 e
set_option maxRecDepth 4096 in
example : tests check_3eeed51b503f_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三条（节选）　城镇供热工作应当坚持中国共产党的领导，围绕铸牢中华民族共同体意识、推进中华民族共同体建设，坚持民生优先，遵循统一规划、兵地融合、保障安全、优化服务、集约高效和绿色低碳的原则。
同一义务下的连续要求记录
-/
def check_ce80f8961a30_3 : Rule :=
  ⟨"城镇供热工作", ["坚持中国共产党的领导", "围绕铸牢中华民族共同体意识、推进中华民族共同体建设", "坚持民生优先", "遵循统一规划、兵地融合、保障安全、优化服务、集约高效和绿色低碳的原则"]⟩
theorem rule_ce80f8961a30_3 (e : Evidence) :
    complete check_ce80f8961a30_3 e = true ↔ e.sameCase = true ∧ e.context check_ce80f8961a30_3.subject = .yes ∧
      (∃ a ∈ check_ce80f8961a30_3.actions, documented check_ce80f8961a30_3 e a = true) ∧
      ∀ a ∈ check_ce80f8961a30_3.actions, e.applicable a = .no ∨ documented check_ce80f8961a30_3 e a = true :=
  complete_iff check_ce80f8961a30_3 e
set_option maxRecDepth 4096 in
example : tests check_ce80f8961a30_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第六条（节选）　再生资源、物业服务、环境卫生、生态环境、住宿、餐饮、电子商务、快递、旅游、家政服务等行业协会商会应当制定行业自律规范，开展本行业生活垃圾分类培训、指导和评价工作，督促、指导会员单位开展城镇生活垃圾源头减量和分类投放等工作。
同一义务下的连续要求记录
-/
def check_75d4392dc205_6 : Rule :=
  ⟨"再生资源、物业服务、环境卫生、生态环境、住宿、餐饮、电子商务、快递、旅游、家政服务等行业协会商会", ["制定行业自律规范", "开展本行业生活垃圾分类培训、指导和评价工作", "督促、指导会员单位开展城镇生活垃圾源头减量和分类投放等工作"]⟩
theorem rule_75d4392dc205_6 (e : Evidence) :
    complete check_75d4392dc205_6 e = true ↔ e.sameCase = true ∧ e.context check_75d4392dc205_6.subject = .yes ∧
      (∃ a ∈ check_75d4392dc205_6.actions, documented check_75d4392dc205_6 e a = true) ∧
      ∀ a ∈ check_75d4392dc205_6.actions, e.applicable a = .no ∨ documented check_75d4392dc205_6 e a = true :=
  complete_iff check_75d4392dc205_6 e
set_option maxRecDepth 4096 in
example : tests check_75d4392dc205_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第八条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放的义务，承担生活垃圾产生者责任。
同一义务下的连续要求记录
-/
def check_75d4392dc205_8 : Rule :=
  ⟨"产生生活垃圾的单位、家庭和个人", ["依法履行生活垃圾源头减量和分类投放的义务", "承担生活垃圾产生者责任"]⟩
theorem rule_75d4392dc205_8 (e : Evidence) :
    complete check_75d4392dc205_8 e = true ↔ e.sameCase = true ∧ e.context check_75d4392dc205_8.subject = .yes ∧
      (∃ a ∈ check_75d4392dc205_8.actions, documented check_75d4392dc205_8 e a = true) ∧
      ∀ a ∈ check_75d4392dc205_8.actions, e.applicable a = .no ∨ documented check_75d4392dc205_8 e a = true :=
  complete_iff check_75d4392dc205_8 e
set_option maxRecDepth 4096 in
example : tests check_75d4392dc205_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第九条（节选）　县级以上人民政府应当制定城镇生活垃圾处理收费规定，推动建立非居民厨余垃圾定额管理和超定额垃圾处理费累进加价机制，合理确定定额和分档加价幅度，发挥价格机制激励和约束作用，促进垃圾源头减量。
同一义务下的连续要求记录
-/
def check_75d4392dc205_9 : Rule :=
  ⟨"县级以上人民政府", ["制定城镇生活垃圾处理收费规定", "推动建立非居民厨余垃圾定额管理和超定额垃圾处理费累进加价机制", "合理确定定额和分档加价幅度", "发挥价格机制激励和约束作用", "促进垃圾源头减量"]⟩
theorem rule_75d4392dc205_9 (e : Evidence) :
    complete check_75d4392dc205_9 e = true ↔ e.sameCase = true ∧ e.context check_75d4392dc205_9.subject = .yes ∧
      (∃ a ∈ check_75d4392dc205_9.actions, documented check_75d4392dc205_9 e a = true) ∧
      ∀ a ∈ check_75d4392dc205_9.actions, e.applicable a = .no ∨ documented check_75d4392dc205_9 e a = true :=
  complete_iff check_75d4392dc205_9 e
set_option maxRecDepth 4096 in
example : tests check_75d4392dc205_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十四条（节选）　生活垃圾治理相关专项规划应当明确生活垃圾收集、转运、处理设施以及再生资源回收网点等的布局、规模和标准，并依法公布。
同一义务下的连续要求记录
-/
def check_75d4392dc205_14 : Rule :=
  ⟨"生活垃圾治理相关专项规划", ["明确生活垃圾收集、转运、处理设施以及再生资源回收网点等的布局、规模和标准", "并依法公布"]⟩
theorem rule_75d4392dc205_14 (e : Evidence) :
    complete check_75d4392dc205_14 e = true ↔ e.sameCase = true ∧ e.context check_75d4392dc205_14.subject = .yes ∧
      (∃ a ∈ check_75d4392dc205_14.actions, documented check_75d4392dc205_14 e a = true) ∧
      ∀ a ∈ check_75d4392dc205_14.actions, e.applicable a = .no ∨ documented check_75d4392dc205_14 e a = true :=
  complete_iff check_75d4392dc205_14 e
set_option maxRecDepth 4096 in
example : tests check_75d4392dc205_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第七条（节选）　流域内经济发展应当根据水资源的承载能力，按照以供定需的原则，进行经济结构调整。
同一义务下的连续要求记录
-/
def check_8786994bacf9_7 : Rule :=
  ⟨"流域内经济发展", ["根据水资源的承载能力", "按照以供定需的原则", "进行经济结构调整"]⟩
theorem rule_8786994bacf9_7 (e : Evidence) :
    complete check_8786994bacf9_7 e = true ↔ e.sameCase = true ∧ e.context check_8786994bacf9_7.subject = .yes ∧
      (∃ a ∈ check_8786994bacf9_7.actions, documented check_8786994bacf9_7 e a = true) ∧
      ∀ a ∈ check_8786994bacf9_7.actions, e.applicable a = .no ∨ documented check_8786994bacf9_7 e a = true :=
  complete_iff check_8786994bacf9_7 e
set_option maxRecDepth 4096 in
example : tests check_8786994bacf9_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三条（节选）　大气污染防治应当坚持新发展理念，以改善大气环境质量为目标，坚持全民参与、源头治理、规划先行、标本兼治、协同控制、损害担责的原则。
同一义务下的连续要求记录
-/
def check_651d17aa03ad_3 : Rule :=
  ⟨"大气污染防治", ["坚持新发展理念", "以改善大气环境质量为目标", "坚持全民参与、源头治理、规划先行、标本兼治、协同控制、损害担责的原则"]⟩
theorem rule_651d17aa03ad_3 (e : Evidence) :
    complete check_651d17aa03ad_3 e = true ↔ e.sameCase = true ∧ e.context check_651d17aa03ad_3.subject = .yes ∧
      (∃ a ∈ check_651d17aa03ad_3.actions, documented check_651d17aa03ad_3 e a = true) ∧
      ∀ a ∈ check_651d17aa03ad_3.actions, e.applicable a = .no ∨ documented check_651d17aa03ad_3 e a = true :=
  complete_iff check_651d17aa03ad_3 e
set_option maxRecDepth 4096 in
example : tests check_651d17aa03ad_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五条（节选）　自治区人民政府应当根据国家有关规定和目标责任书对大气污染防治工作进行考核，将大气环境改善目标和大气污染防治重点工作完成情况纳入州、市（地）人民政府（行政公署）和自治区有关部门及其主要负责人绩效考核内容。
同一义务下的连续要求记录
-/
def check_651d17aa03ad_5 : Rule :=
  ⟨"自治区人民政府", ["根据国家有关规定和目标责任书对大气污染防治工作进行考核", "将大气环境改善目标和大气污染防治重点工作完成情况纳入州、市（地）人民政府（行政公署）和自治区有关部门及其主要负责人绩效考核内容"]⟩
theorem rule_651d17aa03ad_5 (e : Evidence) :
    complete check_651d17aa03ad_5 e = true ↔ e.sameCase = true ∧ e.context check_651d17aa03ad_5.subject = .yes ∧
      (∃ a ∈ check_651d17aa03ad_5.actions, documented check_651d17aa03ad_5 e a = true) ∧
      ∀ a ∈ check_651d17aa03ad_5.actions, e.applicable a = .no ∨ documented check_651d17aa03ad_5 e a = true :=
  complete_iff check_651d17aa03ad_5 e
set_option maxRecDepth 4096 in
example : tests check_651d17aa03ad_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十九条（节选）　高层住宅建筑的物业服务人应当按照有关规定对其服务区域的服务对象进行安全宣传，开展疏散演练。
同一义务下的连续要求记录
-/
def check_f852ae56985f_29 : Rule :=
  ⟨"高层住宅建筑的物业服务人", ["按照有关规定对其服务区域的服务对象进行安全宣传", "开展疏散演练"]⟩
theorem rule_f852ae56985f_29 (e : Evidence) :
    complete check_f852ae56985f_29 e = true ↔ e.sameCase = true ∧ e.context check_f852ae56985f_29.subject = .yes ∧
      (∃ a ∈ check_f852ae56985f_29.actions, documented check_f852ae56985f_29 e a = true) ∧
      ∀ a ∈ check_f852ae56985f_29.actions, e.applicable a = .no ∨ documented check_f852ae56985f_29 e a = true :=
  complete_iff check_f852ae56985f_29 e
set_option maxRecDepth 4096 in
example : tests check_f852ae56985f_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第八条（节选）　自治区人民政府宗教事务部门应当组织推进自治区宗教工作信息化建设，提升宗教事务管理信息化水平。
同一义务下的连续要求记录
-/
def check_bffa01816302_8 : Rule :=
  ⟨"自治区人民政府宗教事务部门", ["组织推进自治区宗教工作信息化建设", "提升宗教事务管理信息化水平"]⟩
theorem rule_bffa01816302_8 (e : Evidence) :
    complete check_bffa01816302_8 e = true ↔ e.sameCase = true ∧ e.context check_bffa01816302_8.subject = .yes ∧
      (∃ a ∈ check_bffa01816302_8.actions, documented check_bffa01816302_8 e a = true) ∧
      ∀ a ∈ check_bffa01816302_8.actions, e.applicable a = .no ∨ documented check_bffa01816302_8 e a = true :=
  complete_iff check_bffa01816302_8 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十四条（节选）　宗教院校应当走中国特色院校办学道路，依法办学，推进教育教学改革，提高办学质量。
同一义务下的连续要求记录
-/
def check_bffa01816302_14 : Rule :=
  ⟨"宗教院校", ["走中国特色院校办学道路", "依法办学", "推进教育教学改革", "提高办学质量"]⟩
theorem rule_bffa01816302_14 (e : Evidence) :
    complete check_bffa01816302_14 e = true ↔ e.sameCase = true ∧ e.context check_bffa01816302_14.subject = .yes ∧
      (∃ a ∈ check_bffa01816302_14.actions, documented check_bffa01816302_14 e a = true) ∧
      ∀ a ∈ check_bffa01816302_14.actions, e.applicable a = .no ∨ documented check_bffa01816302_14 e a = true :=
  complete_iff check_bffa01816302_14 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十六条（节选）　宗教院校应当接受自治区和所在地州、市（地）人民政府（行政公署）有关部门的指导、监督、检查，建立健全管理制度和运行机制，维护正常教学秩序。
同一义务下的连续要求记录
-/
def check_bffa01816302_16 : Rule :=
  ⟨"宗教院校", ["接受自治区和所在地州、市（地）人民政府（行政公署）有关部门的指导、监督、检查", "建立健全管理制度和运行机制", "维护正常教学秩序"]⟩
theorem rule_bffa01816302_16 (e : Evidence) :
    complete check_bffa01816302_16 e = true ↔ e.sameCase = true ∧ e.context check_bffa01816302_16.subject = .yes ∧
      (∃ a ∈ check_bffa01816302_16.actions, documented check_bffa01816302_16 e a = true) ∧
      ∀ a ∈ check_bffa01816302_16.actions, e.applicable a = .no ∨ documented check_bffa01816302_16 e a = true :=
  complete_iff check_bffa01816302_16 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第九条（节选）　自治区科学技术主管部门应当建立健全科技报告制度，推进科技成果的完整保存、持续积累、开放共享和转化应用。
同一义务下的连续要求记录
-/
def check_949a73e321a1_9 : Rule :=
  ⟨"自治区科学技术主管部门", ["建立健全科技报告制度", "推进科技成果的完整保存、持续积累、开放共享和转化应用"]⟩
theorem rule_949a73e321a1_9 (e : Evidence) :
    complete check_949a73e321a1_9 e = true ↔ e.sameCase = true ∧ e.context check_949a73e321a1_9.subject = .yes ∧
      (∃ a ∈ check_949a73e321a1_9.actions, documented check_949a73e321a1_9 e a = true) ∧
      ∀ a ∈ check_949a73e321a1_9.actions, e.applicable a = .no ∨ documented check_949a73e321a1_9 e a = true :=
  complete_iff check_949a73e321a1_9 e
set_option maxRecDepth 4096 in
example : tests check_949a73e321a1_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十九条（节选）　自治区应当建立和完善兵地科技成果转化协同创新机制，加强兵地科技成果转化的衔接与协调，完善科技成果权利归属、价值评估、考核激励等措施，推动兵地科技成果、人才、信息等要素互联互通，促进兵地领域科技成果相互转化。
同一义务下的连续要求记录
-/
def check_949a73e321a1_19 : Rule :=
  ⟨"自治区", ["建立和完善兵地科技成果转化协同创新机制", "加强兵地科技成果转化的衔接与协调", "完善科技成果权利归属、价值评估、考核激励等措施", "推动兵地科技成果、人才、信息等要素互联互通", "促进兵地领域科技成果相互转化"]⟩
theorem rule_949a73e321a1_19 (e : Evidence) :
    complete check_949a73e321a1_19 e = true ↔ e.sameCase = true ∧ e.context check_949a73e321a1_19.subject = .yes ∧
      (∃ a ∈ check_949a73e321a1_19.actions, documented check_949a73e321a1_19 e a = true) ∧
      ∀ a ∈ check_949a73e321a1_19.actions, e.applicable a = .no ∨ documented check_949a73e321a1_19 e a = true :=
  complete_iff check_949a73e321a1_19 e
set_option maxRecDepth 4096 in
example : tests check_949a73e321a1_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十条（节选）　政府设立的研究开发机构、高等院校应当建立符合本单位特点的科技成果转化管理制度，明确科技成果的登记、转化实施程序、收益分配、组织保障、异议处理等内容。
同一义务下的连续要求记录
-/
def check_949a73e321a1_30 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校", ["建立符合本单位特点的科技成果转化管理制度", "明确科技成果的登记、转化实施程序、收益分配、组织保障、异议处理等内容"]⟩
theorem rule_949a73e321a1_30 (e : Evidence) :
    complete check_949a73e321a1_30 e = true ↔ e.sameCase = true ∧ e.context check_949a73e321a1_30.subject = .yes ∧
      (∃ a ∈ check_949a73e321a1_30.actions, documented check_949a73e321a1_30 e a = true) ∧
      ∀ a ∈ check_949a73e321a1_30.actions, e.applicable a = .no ∨ documented check_949a73e321a1_30 e a = true :=
  complete_iff check_949a73e321a1_30 e
set_option maxRecDepth 4096 in
example : tests check_949a73e321a1_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十九条（节选）　决算草案应当按照人民代表大会批准的预算所列科目编制，按照预算数、调整预算数以及决算数分别列出，对重要变化作出说明。
同一义务下的连续要求记录
-/
def check_6b08f83b555a_19 : Rule :=
  ⟨"决算草案", ["按照人民代表大会批准的预算所列科目编制", "按照预算数、调整预算数以及决算数分别列出", "对重要变化作出说明"]⟩
theorem rule_6b08f83b555a_19 (e : Evidence) :
    complete check_6b08f83b555a_19 e = true ↔ e.sameCase = true ∧ e.context check_6b08f83b555a_19.subject = .yes ∧
      (∃ a ∈ check_6b08f83b555a_19.actions, documented check_6b08f83b555a_19 e a = true) ∧
      ∀ a ∈ check_6b08f83b555a_19.actions, e.applicable a = .no ∨ documented check_6b08f83b555a_19 e a = true :=
  complete_iff check_6b08f83b555a_19 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五十二条（节选）　专题询问应当坚持问题导向，增强针对性、实效性，积极回应社会关切。
同一义务下的连续要求记录
-/
def check_6b08f83b555a_52 : Rule :=
  ⟨"专题询问", ["坚持问题导向", "增强针对性、实效性", "积极回应社会关切"]⟩
theorem rule_6b08f83b555a_52 (e : Evidence) :
    complete check_6b08f83b555a_52 e = true ↔ e.sameCase = true ∧ e.context check_6b08f83b555a_52.subject = .yes ∧
      (∃ a ∈ check_6b08f83b555a_52.actions, documented check_6b08f83b555a_52 e a = true) ∧
      ∀ a ∈ check_6b08f83b555a_52.actions, e.applicable a = .no ∨ documented check_6b08f83b555a_52 e a = true :=
  complete_iff check_6b08f83b555a_52 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_52 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十七条（节选）　建设征用、占用国有林地、草地收取的补偿费应当用于林地、草地建设，并妥善安置被征用、占用林地、草地使用者的生产和生活。
同一义务下的连续要求记录
-/
def check_07312b78c923_37 : Rule :=
  ⟨"建设征用、占用国有林地、草地收取的补偿费", ["用于林地、草地建设", "并妥善安置被征用、占用林地、草地使用者的生产和生活"]⟩
theorem rule_07312b78c923_37 (e : Evidence) :
    complete check_07312b78c923_37 e = true ↔ e.sameCase = true ∧ e.context check_07312b78c923_37.subject = .yes ∧
      (∃ a ∈ check_07312b78c923_37.actions, documented check_07312b78c923_37 e a = true) ∧
      ∀ a ∈ check_07312b78c923_37.actions, e.applicable a = .no ∨ documented check_07312b78c923_37 e a = true :=
  complete_iff check_07312b78c923_37 e
set_option maxRecDepth 4096 in
example : tests check_07312b78c923_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第九条（节选）　自治区城镇体系规划应当明确自治区城乡统筹发展的总体要求、城镇空间布局、规模控制标准和强制性内容，提出区域重大基础设施、公共服务设施布局要求、资源和生态环境保护的区域规划要求以及对下一层级城乡规划编制的要求。
同一义务下的连续要求记录
-/
def check_751548831eca_9 : Rule :=
  ⟨"自治区城镇体系规划", ["明确自治区城乡统筹发展的总体要求、城镇空间布局、规模控制标准和强制性内容", "提出区域重大基础设施、公共服务设施布局要求、资源和生态环境保护的区域规划要求以及对下一层级城乡规划编制的要求"]⟩
theorem rule_751548831eca_9 (e : Evidence) :
    complete check_751548831eca_9 e = true ↔ e.sameCase = true ∧ e.context check_751548831eca_9.subject = .yes ∧
      (∃ a ∈ check_751548831eca_9.actions, documented check_751548831eca_9 e a = true) ∧
      ∀ a ∈ check_751548831eca_9.actions, e.applicable a = .no ∨ documented check_751548831eca_9 e a = true :=
  complete_iff check_751548831eca_9 e
set_option maxRecDepth 4096 in
example : tests check_751548831eca_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十六条（节选）　自治区人民政府应当完善失业保险制度，合理安排失业保险基金的用途，发挥失业保险基金保障基本生活、预防失业和促进就业的作用。
同一义务下的连续要求记录
-/
def check_b55d1ba6d076_16 : Rule :=
  ⟨"自治区人民政府", ["完善失业保险制度", "合理安排失业保险基金的用途", "发挥失业保险基金保障基本生活、预防失业和促进就业的作用"]⟩
theorem rule_b55d1ba6d076_16 (e : Evidence) :
    complete check_b55d1ba6d076_16 e = true ↔ e.sameCase = true ∧ e.context check_b55d1ba6d076_16.subject = .yes ∧
      (∃ a ∈ check_b55d1ba6d076_16.actions, documented check_b55d1ba6d076_16 e a = true) ∧
      ∀ a ∈ check_b55d1ba6d076_16.actions, e.applicable a = .no ∨ documented check_b55d1ba6d076_16 e a = true :=
  complete_iff check_b55d1ba6d076_16 e
set_option maxRecDepth 4096 in
example : tests check_b55d1ba6d076_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十条（节选）　公共就业服务机构对申请就业援助的就业困难人员应当及时认定和登记，提供技能培训、岗位信息等就业援助服务。
同一义务下的连续要求记录
-/
def check_b55d1ba6d076_50 : Rule :=
  ⟨"公共就业服务机构对申请就业援助的就业困难人员", ["及时认定和登记", "提供技能培训、岗位信息等就业援助服务"]⟩
theorem rule_b55d1ba6d076_50 (e : Evidence) :
    complete check_b55d1ba6d076_50 e = true ↔ e.sameCase = true ∧ e.context check_b55d1ba6d076_50.subject = .yes ∧
      (∃ a ∈ check_b55d1ba6d076_50.actions, documented check_b55d1ba6d076_50 e a = true) ∧
      ∀ a ∈ check_b55d1ba6d076_50.actions, e.applicable a = .no ∨ documented check_b55d1ba6d076_50 e a = true :=
  complete_iff check_b55d1ba6d076_50 e
set_option maxRecDepth 4096 in
example : tests check_b55d1ba6d076_50 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三条（节选）　档案工作应当坚持和加强中国共产党的领导，健全党领导档案工作的体制机制，发挥档案存史资政育人作用。
同一义务下的连续要求记录
-/
def check_0a95932082e7_3 : Rule :=
  ⟨"档案工作", ["坚持和加强中国共产党的领导", "健全党领导档案工作的体制机制", "发挥档案存史资政育人作用"]⟩
theorem rule_0a95932082e7_3 (e : Evidence) :
    complete check_0a95932082e7_3 e = true ↔ e.sameCase = true ∧ e.context check_0a95932082e7_3.subject = .yes ∧
      (∃ a ∈ check_0a95932082e7_3.actions, documented check_0a95932082e7_3 e a = true) ∧
      ∀ a ∈ check_0a95932082e7_3.actions, e.applicable a = .no ∨ documented check_0a95932082e7_3 e a = true :=
  complete_iff check_0a95932082e7_3 e
set_option maxRecDepth 4096 in
example : tests check_0a95932082e7_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第八条（节选）　自治区应当健全和完善兵地档案合作联系工作机制，加强档案治理、资源、利用、安全等方面的协同配合，推动兵地档案事业融合发展，促进档案资源共建共享。
同一义务下的连续要求记录
-/
def check_0a95932082e7_8 : Rule :=
  ⟨"自治区", ["健全和完善兵地档案合作联系工作机制", "加强档案治理、资源、利用、安全等方面的协同配合", "推动兵地档案事业融合发展", "促进档案资源共建共享"]⟩
theorem rule_0a95932082e7_8 (e : Evidence) :
    complete check_0a95932082e7_8 e = true ↔ e.sameCase = true ∧ e.context check_0a95932082e7_8.subject = .yes ∧
      (∃ a ∈ check_0a95932082e7_8.actions, documented check_0a95932082e7_8 e a = true) ∧
      ∀ a ∈ check_0a95932082e7_8.actions, e.applicable a = .no ∨ documented check_0a95932082e7_8 e a = true :=
  complete_iff check_0a95932082e7_8 e
set_option maxRecDepth 4096 in
example : tests check_0a95932082e7_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十条（节选）　档案馆应当积极推进数字档案馆建设，为不同网络环境中的档案数字资源的收集、管理、长期安全保存和有效利用提供保障。
同一义务下的连续要求记录
-/
def check_0a95932082e7_30 : Rule :=
  ⟨"档案馆", ["积极推进数字档案馆建设", "为不同网络环境中的档案数字资源的收集、管理、长期安全保存和有效利用提供保障"]⟩
theorem rule_0a95932082e7_30 (e : Evidence) :
    complete check_0a95932082e7_30 e = true ↔ e.sameCase = true ∧ e.context check_0a95932082e7_30.subject = .yes ∧
      (∃ a ∈ check_0a95932082e7_30.actions, documented check_0a95932082e7_30 e a = true) ∧
      ∀ a ∈ check_0a95932082e7_30.actions, e.applicable a = .no ∨ documented check_0a95932082e7_30 e a = true :=
  complete_iff check_0a95932082e7_30 e
set_option maxRecDepth 4096 in
example : tests check_0a95932082e7_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第八条（节选）　自治区人民政府水行政主管部门应当每五年对全区水土流失的分布、类型、面积、危害、变化趋势以及防治等情况进行调查，并向社会公告调查结果。
同一义务下的连续要求记录
-/
def check_8e3612cdba1d_8 : Rule :=
  ⟨"自治区人民政府水行政主管部门", ["每五年对全区水土流失的分布、类型、面积、危害、变化趋势以及防治等情况进行调查", "并向社会公告调查结果"]⟩
theorem rule_8e3612cdba1d_8 (e : Evidence) :
    complete check_8e3612cdba1d_8 e = true ↔ e.sameCase = true ∧ e.context check_8e3612cdba1d_8.subject = .yes ∧
      (∃ a ∈ check_8e3612cdba1d_8.actions, documented check_8e3612cdba1d_8 e a = true) ∧
      ∀ a ∈ check_8e3612cdba1d_8.actions, e.applicable a = .no ∨ documented check_8e3612cdba1d_8 e a = true :=
  complete_iff check_8e3612cdba1d_8 e
set_option maxRecDepth 4096 in
example : tests check_8e3612cdba1d_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十八条（节选）　从事测绘活动的单位应当依法取得测绘资质，并在相应资质等级许可的范围内从事测绘活动。
同一义务下的连续要求记录
-/
def check_4b95d4548d2d_18 : Rule :=
  ⟨"从事测绘活动的单位", ["依法取得测绘资质", "并在相应资质等级许可的范围内从事测绘活动"]⟩
theorem rule_4b95d4548d2d_18 (e : Evidence) :
    complete check_4b95d4548d2d_18 e = true ↔ e.sameCase = true ∧ e.context check_4b95d4548d2d_18.subject = .yes ∧
      (∃ a ∈ check_4b95d4548d2d_18.actions, documented check_4b95d4548d2d_18 e a = true) ∧
      ∀ a ∈ check_4b95d4548d2d_18.actions, e.applicable a = .no ∨ documented check_4b95d4548d2d_18 e a = true :=
  complete_iff check_4b95d4548d2d_18 e
set_option maxRecDepth 4096 in
example : tests check_4b95d4548d2d_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十五条（节选）　自治区人民政府自然资源主管部门应当编制全区测绘成果目录，并向社会公布。
同一义务下的连续要求记录
-/
def check_4b95d4548d2d_25 : Rule :=
  ⟨"自治区人民政府自然资源主管部门", ["编制全区测绘成果目录", "并向社会公布"]⟩
theorem rule_4b95d4548d2d_25 (e : Evidence) :
    complete check_4b95d4548d2d_25 e = true ↔ e.sameCase = true ∧ e.context check_4b95d4548d2d_25.subject = .yes ∧
      (∃ a ∈ check_4b95d4548d2d_25.actions, documented check_4b95d4548d2d_25 e a = true) ∧
      ∀ a ∈ check_4b95d4548d2d_25.actions, e.applicable a = .no ∨ documented check_4b95d4548d2d_25 e a = true :=
  complete_iff check_4b95d4548d2d_25 e
set_option maxRecDepth 4096 in
example : tests check_4b95d4548d2d_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第四条（节选）　自治区人民政府应当加强对煤炭资源开发工作的领导，对边远缺煤地区的煤炭资源开发给予扶持。
同一义务下的连续要求记录
-/
def check_c204dc3959b8_4 : Rule :=
  ⟨"自治区人民政府", ["加强对煤炭资源开发工作的领导", "对边远缺煤地区的煤炭资源开发给予扶持"]⟩
theorem rule_c204dc3959b8_4 (e : Evidence) :
    complete check_c204dc3959b8_4 e = true ↔ e.sameCase = true ∧ e.context check_c204dc3959b8_4.subject = .yes ∧
      (∃ a ∈ check_c204dc3959b8_4.actions, documented check_c204dc3959b8_4 e a = true) ∧
      ∀ a ∈ check_c204dc3959b8_4.actions, e.applicable a = .no ∨ documented check_c204dc3959b8_4 e a = true :=
  complete_iff check_c204dc3959b8_4 e
set_option maxRecDepth 4096 in
example : tests check_c204dc3959b8_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十一条（节选）　县级以上人民政府管理机关事务工作的机构应当制定公共机构能源消耗定额标准，对公共机构实行能源消耗定额管理制度。
同一义务下的连续要求记录
-/
def check_9c5d8ecfc70d_31 : Rule :=
  ⟨"县级以上人民政府管理机关事务工作的机构", ["制定公共机构能源消耗定额标准", "对公共机构实行能源消耗定额管理制度"]⟩
theorem rule_9c5d8ecfc70d_31 (e : Evidence) :
    complete check_9c5d8ecfc70d_31 e = true ↔ e.sameCase = true ∧ e.context check_9c5d8ecfc70d_31.subject = .yes ∧
      (∃ a ∈ check_9c5d8ecfc70d_31.actions, documented check_9c5d8ecfc70d_31 e a = true) ∧
      ∀ a ∈ check_9c5d8ecfc70d_31.actions, e.applicable a = .no ∨ documented check_9c5d8ecfc70d_31 e a = true :=
  complete_iff check_9c5d8ecfc70d_31 e
set_option maxRecDepth 4096 in
example : tests check_9c5d8ecfc70d_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十九条（节选）　机动车安全带应当按照国家标准配备，并保持齐备有效。
同一义务下的连续要求记录
-/
def check_bed1f4886268_29 : Rule :=
  ⟨"机动车安全带", ["按照国家标准配备", "并保持齐备有效"]⟩
theorem rule_bed1f4886268_29 (e : Evidence) :
    complete check_bed1f4886268_29 e = true ↔ e.sameCase = true ∧ e.context check_bed1f4886268_29.subject = .yes ∧
      (∃ a ∈ check_bed1f4886268_29.actions, documented check_bed1f4886268_29 e a = true) ∧
      ∀ a ∈ check_bed1f4886268_29.actions, e.applicable a = .no ∨ documented check_bed1f4886268_29 e a = true :=
  complete_iff check_bed1f4886268_29 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十五条（节选）　工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会以及居民委员会、村民委员会等应当发挥各自优势，积极开展家庭教育工作，为家庭教育提供社会支持。
同一义务下的连续要求记录
-/
def check_fc88c3d63b66_15 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会以及居民委员会、村民委员会等", ["发挥各自优势", "积极开展家庭教育工作", "为家庭教育提供社会支持"]⟩
theorem rule_fc88c3d63b66_15 (e : Evidence) :
    complete check_fc88c3d63b66_15 e = true ↔ e.sameCase = true ∧ e.context check_fc88c3d63b66_15.subject = .yes ∧
      (∃ a ∈ check_fc88c3d63b66_15.actions, documented check_fc88c3d63b66_15 e a = true) ∧
      ∀ a ∈ check_fc88c3d63b66_15.actions, e.applicable a = .no ∨ documented check_fc88c3d63b66_15 e a = true :=
  complete_iff check_fc88c3d63b66_15 e
set_option maxRecDepth 4096 in
example : tests check_fc88c3d63b66_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十七条（节选）　从事建筑工程承包活动的单位应当持有依法取得的资质证书，并在其资质等级许可的业务范围内承揽建筑工程。
同一义务下的连续要求记录
-/
def check_3ed6fe051900_17 : Rule :=
  ⟨"从事建筑工程承包活动的单位", ["持有依法取得的资质证书", "并在其资质等级许可的业务范围内承揽建筑工程"]⟩
theorem rule_3ed6fe051900_17 (e : Evidence) :
    complete check_3ed6fe051900_17 e = true ↔ e.sameCase = true ∧ e.context check_3ed6fe051900_17.subject = .yes ∧
      (∃ a ∈ check_3ed6fe051900_17.actions, documented check_3ed6fe051900_17 e a = true) ∧
      ∀ a ∈ check_3ed6fe051900_17.actions, e.applicable a = .no ∨ documented check_3ed6fe051900_17 e a = true :=
  complete_iff check_3ed6fe051900_17 e
set_option maxRecDepth 4096 in
example : tests check_3ed6fe051900_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三条（节选）　数据工作应当坚持中国共产党的领导，坚持统筹规划、创新引领、兵地融合、促进发展、共享共用、保障安全的原则。
同一义务下的连续要求记录
-/
def check_2f1dadf24251_3 : Rule :=
  ⟨"数据工作", ["坚持中国共产党的领导", "坚持统筹规划、创新引领、兵地融合、促进发展、共享共用、保障安全的原则"]⟩
theorem rule_2f1dadf24251_3 (e : Evidence) :
    complete check_2f1dadf24251_3 e = true ↔ e.sameCase = true ∧ e.context check_2f1dadf24251_3.subject = .yes ∧
      (∃ a ∈ check_2f1dadf24251_3.actions, documented check_2f1dadf24251_3 e a = true) ∧
      ∀ a ∈ check_2f1dadf24251_3.actions, e.applicable a = .no ∨ documented check_2f1dadf24251_3 e a = true :=
  complete_iff check_2f1dadf24251_3 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第七条（节选）　自治区人民政府标准化主管部门应当会同数据主管部门加强数据标准体系建设和管理，制定完善并推广数据收集、共享、开放、应用等标准规范。
同一义务下的连续要求记录
-/
def check_2f1dadf24251_7 : Rule :=
  ⟨"自治区人民政府标准化主管部门", ["会同数据主管部门加强数据标准体系建设和管理", "制定完善并推广数据收集、共享、开放、应用等标准规范"]⟩
theorem rule_2f1dadf24251_7 (e : Evidence) :
    complete check_2f1dadf24251_7 e = true ↔ e.sameCase = true ∧ e.context check_2f1dadf24251_7.subject = .yes ∧
      (∃ a ∈ check_2f1dadf24251_7.actions, documented check_2f1dadf24251_7 e a = true) ∧
      ∀ a ∈ check_2f1dadf24251_7.actions, e.applicable a = .no ∨ documented check_2f1dadf24251_7 e a = true :=
  complete_iff check_2f1dadf24251_7 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十六条（节选）　自治区人民政府数据主管部门应当会同有关部门建设数据采集基础设施，制定物联、数联等数据采集设备的技术标准与安全规范，促进物联、数联设备互联互通。
同一义务下的连续要求记录
-/
def check_2f1dadf24251_16 : Rule :=
  ⟨"自治区人民政府数据主管部门", ["会同有关部门建设数据采集基础设施", "制定物联、数联等数据采集设备的技术标准与安全规范", "促进物联、数联设备互联互通"]⟩
theorem rule_2f1dadf24251_16 (e : Evidence) :
    complete check_2f1dadf24251_16 e = true ↔ e.sameCase = true ∧ e.context check_2f1dadf24251_16.subject = .yes ∧
      (∃ a ∈ check_2f1dadf24251_16.actions, documented check_2f1dadf24251_16 e a = true) ∧
      ∀ a ∈ check_2f1dadf24251_16.actions, e.applicable a = .no ∨ documented check_2f1dadf24251_16 e a = true :=
  complete_iff check_2f1dadf24251_16 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十七条（节选）　自治区数据、通信管理、发展改革、工业和信息化、网信等部门应当优化算力布局，推进全区算力网建设，加强区内算力协同，推动算力与数据、算法一体化应用，促进算力与绿色电力融合，统筹推进算力发展与安全保障。
同一义务下的连续要求记录
-/
def check_2f1dadf24251_17 : Rule :=
  ⟨"自治区数据、通信管理、发展改革、工业和信息化、网信等部门", ["优化算力布局", "推进全区算力网建设", "加强区内算力协同", "推动算力与数据、算法一体化应用", "促进算力与绿色电力融合", "统筹推进算力发展与安全保障"]⟩
theorem rule_2f1dadf24251_17 (e : Evidence) :
    complete check_2f1dadf24251_17 e = true ↔ e.sameCase = true ∧ e.context check_2f1dadf24251_17.subject = .yes ∧
      (∃ a ∈ check_2f1dadf24251_17.actions, documented check_2f1dadf24251_17 e a = true) ∧
      ∀ a ∈ check_2f1dadf24251_17.actions, e.applicable a = .no ∨ documented check_2f1dadf24251_17 e a = true :=
  complete_iff check_2f1dadf24251_17 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十一条（节选）　自治区人民政府数据主管部门应当会同有关部门，按照国家规定建立健全全区统一的公共数据资源体系，推进公共数据资源依法采集汇聚、加工处理，加强数据管理、数据库建设，健全公共数据共享协作机制，加快数据共享开放和创新应用。
同一义务下的连续要求记录
-/
def check_2f1dadf24251_21 : Rule :=
  ⟨"自治区人民政府数据主管部门", ["会同有关部门", "按照国家规定建立健全全区统一的公共数据资源体系", "推进公共数据资源依法采集汇聚、加工处理", "加强数据管理、数据库建设", "健全公共数据共享协作机制", "加快数据共享开放和创新应用"]⟩
theorem rule_2f1dadf24251_21 (e : Evidence) :
    complete check_2f1dadf24251_21 e = true ↔ e.sameCase = true ∧ e.context check_2f1dadf24251_21.subject = .yes ∧
      (∃ a ∈ check_2f1dadf24251_21.actions, documented check_2f1dadf24251_21 e a = true) ∧
      ∀ a ∈ check_2f1dadf24251_21.actions, e.applicable a = .no ∨ documented check_2f1dadf24251_21 e a = true :=
  complete_iff check_2f1dadf24251_21 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十三条（节选）　数据交易应当遵循自愿、平等、公平和诚实守信的原则，依法履行数据安全保护、个人信息保护、知识产权保护等方面的义务。
同一义务下的连续要求记录
-/
def check_2f1dadf24251_43 : Rule :=
  ⟨"数据交易", ["遵循自愿、平等、公平和诚实守信的原则", "依法履行数据安全保护、个人信息保护、知识产权保护等方面的义务"]⟩
theorem rule_2f1dadf24251_43 (e : Evidence) :
    complete check_2f1dadf24251_43 e = true ↔ e.sameCase = true ∧ e.context check_2f1dadf24251_43.subject = .yes ∧
      (∃ a ∈ check_2f1dadf24251_43.actions, documented check_2f1dadf24251_43 e a = true) ∧
      ∀ a ∈ check_2f1dadf24251_43.actions, e.applicable a = .no ∨ documented check_2f1dadf24251_43 e a = true :=
  complete_iff check_2f1dadf24251_43 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_43 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十六条（节选）　自治区有关部门应当按照国家规定制定重要数据目录，建立健全重要数据处理活动的风险评估和报送机制，加强对重要数据的保护。
同一义务下的连续要求记录
-/
def check_2f1dadf24251_56 : Rule :=
  ⟨"自治区有关部门", ["按照国家规定制定重要数据目录", "建立健全重要数据处理活动的风险评估和报送机制", "加强对重要数据的保护"]⟩
theorem rule_2f1dadf24251_56 (e : Evidence) :
    complete check_2f1dadf24251_56 e = true ↔ e.sameCase = true ∧ e.context check_2f1dadf24251_56.subject = .yes ∧
      (∃ a ∈ check_2f1dadf24251_56.actions, documented check_2f1dadf24251_56 e a = true) ∧
      ∀ a ∈ check_2f1dadf24251_56.actions, e.applicable a = .no ∨ documented check_2f1dadf24251_56 e a = true :=
  complete_iff check_2f1dadf24251_56 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_56 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十二条（节选）　编制文化和旅游发展规划应当突出地方特色，遵循严格保护、整体布局、合理开发、优化利用和可持续发展原则。
同一义务下的连续要求记录
-/
def check_75d03c0d81c4_12 : Rule :=
  ⟨"编制文化和旅游发展规划", ["突出地方特色", "遵循严格保护、整体布局、合理开发、优化利用和可持续发展原则"]⟩
theorem rule_75d03c0d81c4_12 (e : Evidence) :
    complete check_75d03c0d81c4_12 e = true ↔ e.sameCase = true ∧ e.context check_75d03c0d81c4_12.subject = .yes ∧
      (∃ a ∈ check_75d03c0d81c4_12.actions, documented check_75d03c0d81c4_12 e a = true) ∧
      ∀ a ∈ check_75d03c0d81c4_12.actions, e.applicable a = .no ∨ documented check_75d03c0d81c4_12 e a = true :=
  complete_iff check_75d03c0d81c4_12 e
set_option maxRecDepth 4096 in
example : tests check_75d03c0d81c4_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第六十条（节选）　旅游景区(点)应当按照国家和自治区有关规定实行门票减、免优惠，提供便利服务。
同一义务下的连续要求记录
-/
def check_75d03c0d81c4_60 : Rule :=
  ⟨"旅游景区(点)", ["按照国家和自治区有关规定实行门票减、免优惠", "提供便利服务"]⟩
theorem rule_75d03c0d81c4_60 (e : Evidence) :
    complete check_75d03c0d81c4_60 e = true ↔ e.sameCase = true ∧ e.context check_75d03c0d81c4_60.subject = .yes ∧
      (∃ a ∈ check_75d03c0d81c4_60.actions, documented check_75d03c0d81c4_60 e a = true) ∧
      ∀ a ∈ check_75d03c0d81c4_60.actions, e.applicable a = .no ∨ documented check_75d03c0d81c4_60 e a = true :=
  complete_iff check_75d03c0d81c4_60 e
set_option maxRecDepth 4096 in
example : tests check_75d03c0d81c4_60 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三条（节选）　保护未成年人应当坚持中国共产党的领导、坚持最有利于未成年人的原则，依法保障未成年人平等地享有生存权、发展权、受保护权、参与权等各项权利。
同一义务下的连续要求记录
-/
def check_5206f77c34a1_3 : Rule :=
  ⟨"保护未成年人", ["坚持中国共产党的领导、坚持最有利于未成年人的原则", "依法保障未成年人平等地享有生存权、发展权、受保护权、参与权等各项权利"]⟩
theorem rule_5206f77c34a1_3 (e : Evidence) :
    complete check_5206f77c34a1_3 e = true ↔ e.sameCase = true ∧ e.context check_5206f77c34a1_3.subject = .yes ∧
      (∃ a ∈ check_5206f77c34a1_3.actions, documented check_5206f77c34a1_3 e a = true) ∧
      ∀ a ∈ check_5206f77c34a1_3.actions, e.applicable a = .no ∨ documented check_5206f77c34a1_3 e a = true :=
  complete_iff check_5206f77c34a1_3 e
set_option maxRecDepth 4096 in
example : tests check_5206f77c34a1_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四条（节选）　政府、社会、学校和家庭应当教育和帮助未成年人维护自身合法权益，增强自我保护的意识和能力。
同一义务下的连续要求记录
-/
def check_5206f77c34a1_4 : Rule :=
  ⟨"政府、社会、学校和家庭", ["教育和帮助未成年人维护自身合法权益", "增强自我保护的意识和能力"]⟩
theorem rule_5206f77c34a1_4 (e : Evidence) :
    complete check_5206f77c34a1_4 e = true ↔ e.sameCase = true ∧ e.context check_5206f77c34a1_4.subject = .yes ∧
      (∃ a ∈ check_5206f77c34a1_4.actions, documented check_5206f77c34a1_4 e a = true) ∧
      ∀ a ∈ check_5206f77c34a1_4.actions, e.applicable a = .no ∨ documented check_5206f77c34a1_4 e a = true :=
  complete_iff check_5206f77c34a1_4 e
set_option maxRecDepth 4096 in
example : tests check_5206f77c34a1_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十一条（节选）　学校应当建立以校长为第一责任人的未成年学生保护工作制度，并明确一名学校领导直接负责未成年学生保护工作。
同一义务下的连续要求记录
-/
def check_5206f77c34a1_11 : Rule :=
  ⟨"学校", ["建立以校长为第一责任人的未成年学生保护工作制度", "并明确一名学校领导直接负责未成年学生保护工作"]⟩
theorem rule_5206f77c34a1_11 (e : Evidence) :
    complete check_5206f77c34a1_11 e = true ↔ e.sameCase = true ∧ e.context check_5206f77c34a1_11.subject = .yes ∧
      (∃ a ∈ check_5206f77c34a1_11.actions, documented check_5206f77c34a1_11 e a = true) ∧
      ∀ a ∈ check_5206f77c34a1_11.actions, e.applicable a = .no ∨ documented check_5206f77c34a1_11 e a = true :=
  complete_iff check_5206f77c34a1_11 e
set_option maxRecDepth 4096 in
example : tests check_5206f77c34a1_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四条（节选）　村民委员会的选举应当依法进行，坚持公开、公平、公正的原则。
同一义务下的连续要求记录
-/
def check_dbf913d3f972_4 : Rule :=
  ⟨"村民委员会的选举", ["依法进行", "坚持公开、公平、公正的原则"]⟩
theorem rule_dbf913d3f972_4 (e : Evidence) :
    complete check_dbf913d3f972_4 e = true ↔ e.sameCase = true ∧ e.context check_dbf913d3f972_4.subject = .yes ∧
      (∃ a ∈ check_dbf913d3f972_4.actions, documented check_dbf913d3f972_4 e a = true) ∧
      ∀ a ∈ check_dbf913d3f972_4.actions, e.applicable a = .no ∨ documented check_dbf913d3f972_4 e a = true :=
  complete_iff check_dbf913d3f972_4 e
set_option maxRecDepth 4096 in
example : tests check_dbf913d3f972_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三条（节选）　标准化工作应当贯彻新发展理念，坚持市场驱动、政府引导、企业为主、社会参与、开放融合的原则。
同一义务下的连续要求记录
-/
def check_6faa9a96f8e2_3 : Rule :=
  ⟨"标准化工作", ["贯彻新发展理念", "坚持市场驱动、政府引导、企业为主、社会参与、开放融合的原则"]⟩
theorem rule_6faa9a96f8e2_3 (e : Evidence) :
    complete check_6faa9a96f8e2_3 e = true ↔ e.sameCase = true ∧ e.context check_6faa9a96f8e2_3.subject = .yes ∧
      (∃ a ∈ check_6faa9a96f8e2_3.actions, documented check_6faa9a96f8e2_3 e a = true) ∧
      ∀ a ∈ check_6faa9a96f8e2_3.actions, e.applicable a = .no ∨ documented check_6faa9a96f8e2_3 e a = true :=
  complete_iff check_6faa9a96f8e2_3 e
set_option maxRecDepth 4096 in
example : tests check_6faa9a96f8e2_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十六条（节选）　自治区人民政府标准化行政主管部门应当会同有关部门建设自治区统一的标准信息公共服务平台，为社会提供标准信息服务。
同一义务下的连续要求记录
-/
def check_6faa9a96f8e2_46 : Rule :=
  ⟨"自治区人民政府标准化行政主管部门", ["会同有关部门建设自治区统一的标准信息公共服务平台", "为社会提供标准信息服务"]⟩
theorem rule_6faa9a96f8e2_46 (e : Evidence) :
    complete check_6faa9a96f8e2_46 e = true ↔ e.sameCase = true ∧ e.context check_6faa9a96f8e2_46.subject = .yes ∧
      (∃ a ∈ check_6faa9a96f8e2_46.actions, documented check_6faa9a96f8e2_46 e a = true) ∧
      ∀ a ∈ check_6faa9a96f8e2_46.actions, e.applicable a = .no ∨ documented check_6faa9a96f8e2_46 e a = true :=
  complete_iff check_6faa9a96f8e2_46 e
set_option maxRecDepth 4096 in
example : tests check_6faa9a96f8e2_46 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第四条（节选）　州、市（地）、县（市、区）人民政府（行政公署）应当结合本地实际，制定提升棉花质量扶持措施，建立健全棉花良种选育、推广以及棉花质量管控体系，加强棉花质量监督管理。
同一义务下的连续要求记录
-/
def check_f236b964ad48_4 : Rule :=
  ⟨"州、市（地）、县（市、区）人民政府（行政公署）", ["结合本地实际", "制定提升棉花质量扶持措施", "建立健全棉花良种选育、推广以及棉花质量管控体系", "加强棉花质量监督管理"]⟩
theorem rule_f236b964ad48_4 (e : Evidence) :
    complete check_f236b964ad48_4 e = true ↔ e.sameCase = true ∧ e.context check_f236b964ad48_4.subject = .yes ∧
      (∃ a ∈ check_f236b964ad48_4.actions, documented check_f236b964ad48_4 e a = true) ∧
      ∀ a ∈ check_f236b964ad48_4.actions, e.applicable a = .no ∨ documented check_f236b964ad48_4 e a = true :=
  complete_iff check_f236b964ad48_4 e
set_option maxRecDepth 4096 in
example : tests check_f236b964ad48_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第六条（节选）　棉花种植者、采收者、收购者、加工者、销售者、承储者（以下统称棉花生产经营者）应当履行质量主体责任，强化棉花质量意识，执行棉花质量国家标准和技术规范，加强棉花质量管控。
同一义务下的连续要求记录
-/
def check_f236b964ad48_6 : Rule :=
  ⟨"棉花种植者、采收者、收购者、加工者、销售者、承储者（以下统称棉花生产经营者）", ["履行质量主体责任", "强化棉花质量意识", "执行棉花质量国家标准和技术规范", "加强棉花质量管控"]⟩
theorem rule_f236b964ad48_6 (e : Evidence) :
    complete check_f236b964ad48_6 e = true ↔ e.sameCase = true ∧ e.context check_f236b964ad48_6.subject = .yes ∧
      (∃ a ∈ check_f236b964ad48_6.actions, documented check_f236b964ad48_6 e a = true) ∧
      ∀ a ∈ check_f236b964ad48_6.actions, e.applicable a = .no ∨ documented check_f236b964ad48_6 e a = true :=
  complete_iff check_f236b964ad48_6 e
set_option maxRecDepth 4096 in
example : tests check_f236b964ad48_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十二条（节选）　国家机关工作人员应当严格执行党的民族宗教政策，在民族团结进步事业中发挥模范带头作用。
同一义务下的连续要求记录
-/
def check_8a20a2d4bd7c_12 : Rule :=
  ⟨"国家机关工作人员", ["严格执行党的民族宗教政策", "在民族团结进步事业中发挥模范带头作用"]⟩
theorem rule_8a20a2d4bd7c_12 (e : Evidence) :
    complete check_8a20a2d4bd7c_12 e = true ↔ e.sameCase = true ∧ e.context check_8a20a2d4bd7c_12.subject = .yes ∧
      (∃ a ∈ check_8a20a2d4bd7c_12.actions, documented check_8a20a2d4bd7c_12 e a = true) ∧
      ∀ a ∈ check_8a20a2d4bd7c_12.actions, e.applicable a = .no ∨ documented check_8a20a2d4bd7c_12 e a = true :=
  complete_iff check_8a20a2d4bd7c_12 e
set_option maxRecDepth 4096 in
example : tests check_8a20a2d4bd7c_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十一条（节选）　各族公民应当互相尊重风俗习惯，坚持习俗的问题用尊重的态度去对待。
同一义务下的连续要求记录
-/
def check_8a20a2d4bd7c_31 : Rule :=
  ⟨"各族公民", ["互相尊重风俗习惯", "坚持习俗的问题用尊重的态度去对待"]⟩
theorem rule_8a20a2d4bd7c_31 (e : Evidence) :
    complete check_8a20a2d4bd7c_31 e = true ↔ e.sameCase = true ∧ e.context check_8a20a2d4bd7c_31.subject = .yes ∧
      (∃ a ∈ check_8a20a2d4bd7c_31.actions, documented check_8a20a2d4bd7c_31 e a = true) ∧
      ∀ a ∈ check_8a20a2d4bd7c_31.actions, e.applicable a = .no ∨ documented check_8a20a2d4bd7c_31 e a = true :=
  complete_iff check_8a20a2d4bd7c_31 e
set_option maxRecDepth 4096 in
example : tests check_8a20a2d4bd7c_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第四条（节选）　气候资源保护和开发利用应当遵循自然生态规律，坚持统筹规划、保护优先、科学开发、趋利避害、合理利用的原则，预防、控制和减少人类活动对生态环境的破坏。
同一义务下的连续要求记录
-/
def check_23e9330b4222_4 : Rule :=
  ⟨"气候资源保护和开发利用", ["遵循自然生态规律", "坚持统筹规划、保护优先、科学开发、趋利避害、合理利用的原则", "预防、控制和减少人类活动对生态环境的破坏"]⟩
theorem rule_23e9330b4222_4 (e : Evidence) :
    complete check_23e9330b4222_4 e = true ↔ e.sameCase = true ∧ e.context check_23e9330b4222_4.subject = .yes ∧
      (∃ a ∈ check_23e9330b4222_4.actions, documented check_23e9330b4222_4 e a = true) ∧
      ∀ a ∈ check_23e9330b4222_4.actions, e.applicable a = .no ∨ documented check_23e9330b4222_4 e a = true :=
  complete_iff check_23e9330b4222_4 e
set_option maxRecDepth 4096 in
example : tests check_23e9330b4222_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第十四条（节选）　自治区气象主管机构应当根据气候资源的探测资料，定期向社会发布包括基本气候状况、主要气候事件、气候影响评价等内容的气候公报。
同一义务下的连续要求记录
-/
def check_23e9330b4222_14 : Rule :=
  ⟨"自治区气象主管机构", ["根据气候资源的探测资料", "定期向社会发布包括基本气候状况、主要气候事件、气候影响评价等内容的气候公报"]⟩
theorem rule_23e9330b4222_14 (e : Evidence) :
    complete check_23e9330b4222_14 e = true ↔ e.sameCase = true ∧ e.context check_23e9330b4222_14.subject = .yes ∧
      (∃ a ∈ check_23e9330b4222_14.actions, documented check_23e9330b4222_14 e a = true) ∧
      ∀ a ∈ check_23e9330b4222_14.actions, e.applicable a = .no ∨ documented check_23e9330b4222_14 e a = true :=
  complete_iff check_23e9330b4222_14 e
set_option maxRecDepth 4096 in
example : tests check_23e9330b4222_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第十六条（节选）　自治区、州、市（地）人民政府（行政公署）应当组织气象主管机构以及有关部门编制本行政区域气候资源综合区划、单项气候资源区划及专业气候资源区划，为生态环境保护、乡村振兴、防汛抗旱减灾以及能源、农（牧）业、林（果）业产业布局等提供科学决策依据。
同一义务下的连续要求记录
-/
def check_23e9330b4222_16 : Rule :=
  ⟨"自治区、州、市（地）人民政府（行政公署）", ["组织气象主管机构以及有关部门编制本行政区域气候资源综合区划、单项气候资源区划及专业气候资源区划", "为生态环境保护、乡村振兴、防汛抗旱减灾以及能源、农（牧）业、林（果）业产业布局等提供科学决策依据"]⟩
theorem rule_23e9330b4222_16 (e : Evidence) :
    complete check_23e9330b4222_16 e = true ↔ e.sameCase = true ∧ e.context check_23e9330b4222_16.subject = .yes ∧
      (∃ a ∈ check_23e9330b4222_16.actions, documented check_23e9330b4222_16 e a = true) ∧
      ∀ a ∈ check_23e9330b4222_16.actions, e.applicable a = .no ∨ documented check_23e9330b4222_16 e a = true :=
  complete_iff check_23e9330b4222_16 e
set_option maxRecDepth 4096 in
example : tests check_23e9330b4222_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十二条（节选）　城市规划和建设应当与当地气候资源承载能力相适应，避免气候和生态环境恶化。
同一义务下的连续要求记录
-/
def check_23e9330b4222_22 : Rule :=
  ⟨"城市规划和建设", ["与当地气候资源承载能力相适应", "避免气候和生态环境恶化"]⟩
theorem rule_23e9330b4222_22 (e : Evidence) :
    complete check_23e9330b4222_22 e = true ↔ e.sameCase = true ∧ e.context check_23e9330b4222_22.subject = .yes ∧
      (∃ a ∈ check_23e9330b4222_22.actions, documented check_23e9330b4222_22 e a = true) ∧
      ∀ a ∈ check_23e9330b4222_22.actions, e.applicable a = .no ∨ documented check_23e9330b4222_22 e a = true :=
  complete_iff check_23e9330b4222_22 e
set_option maxRecDepth 4096 in
example : tests check_23e9330b4222_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第五条（节选）　自治区、州（市、地）、县（市、区）应当健全完善党委领导、政府主导、人大监督、政协支持、部门负责、全社会共同参与、人民群众为主体的法治宣传教育工作体制，加强法治宣传教育组织机构和队伍建设，加大业务指导和培训，提升工作能力和水平。
同一义务下的连续要求记录
-/
def check_ac328a986f09_5 : Rule :=
  ⟨"自治区、州（市、地）、县（市、区）", ["健全完善党委领导、政府主导、人大监督、政协支持、部门负责、全社会共同参与、人民群众为主体的法治宣传教育工作体制", "加强法治宣传教育组织机构和队伍建设", "加大业务指导和培训", "提升工作能力和水平"]⟩
theorem rule_ac328a986f09_5 (e : Evidence) :
    complete check_ac328a986f09_5 e = true ↔ e.sameCase = true ∧ e.context check_ac328a986f09_5.subject = .yes ∧
      (∃ a ∈ check_ac328a986f09_5.actions, documented check_ac328a986f09_5 e a = true) ∧
      ∀ a ∈ check_ac328a986f09_5.actions, e.applicable a = .no ∨ documented check_ac328a986f09_5 e a = true :=
  complete_iff check_ac328a986f09_5 e
set_option maxRecDepth 4096 in
example : tests check_ac328a986f09_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十八条（节选）　自治区、州（市、地）、县（市、区）应当将提升国家工作人员法治素养、法治能力纳入本行政区域干部教育培训总体规划和各级党校（行政学院）、干部院校的培训计划，健全完善国家工作人员学法清单制度、任职法律知识考试制度，并采取法治讲座、网络答题、知识竞赛、旁听庭审案件等多种形式普及法律知识，增强国家工作人员自觉守法、依法办事的意识和能力。
同一义务下的连续要求记录
-/
def check_ac328a986f09_18 : Rule :=
  ⟨"自治区、州（市、地）、县（市、区）", ["将提升国家工作人员法治素养、法治能力纳入本行政区域干部教育培训总体规划和各级党校（行政学院）、干部院校的培训计划", "健全完善国家工作人员学法清单制度、任职法律知识考试制度", "并采取法治讲座、网络答题、知识竞赛、旁听庭审案件等多种形式普及法律知识", "增强国家工作人员自觉守法、依法办事的意识和能力"]⟩
theorem rule_ac328a986f09_18 (e : Evidence) :
    complete check_ac328a986f09_18 e = true ↔ e.sameCase = true ∧ e.context check_ac328a986f09_18.subject = .yes ∧
      (∃ a ∈ check_ac328a986f09_18.actions, documented check_ac328a986f09_18 e a = true) ∧
      ∀ a ∈ check_ac328a986f09_18.actions, e.applicable a = .no ∨ documented check_ac328a986f09_18 e a = true :=
  complete_iff check_ac328a986f09_18 e
set_option maxRecDepth 4096 in
example : tests check_ac328a986f09_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十六条（节选）　村民委员会、居民委员会（社区）应当健全村（社区）小微权力清单、村（居）民说事制度，依托农牧民夜校、公共法律服务工作室、人民调解室等场所和升国旗仪式、集市日等时间节点，开展群众性法治宣传教育和面向家庭的普法主题实践活动，推动民主法治示范村（社区）创建。
同一义务下的连续要求记录
-/
def check_ac328a986f09_26 : Rule :=
  ⟨"村民委员会、居民委员会（社区）", ["健全村（社区）小微权力清单、村（居）民说事制度", "依托农牧民夜校、公共法律服务工作室、人民调解室等场所和升国旗仪式、集市日等时间节点", "开展群众性法治宣传教育和面向家庭的普法主题实践活动", "推动民主法治示范村（社区）创建"]⟩
theorem rule_ac328a986f09_26 (e : Evidence) :
    complete check_ac328a986f09_26 e = true ↔ e.sameCase = true ∧ e.context check_ac328a986f09_26.subject = .yes ∧
      (∃ a ∈ check_ac328a986f09_26.actions, documented check_ac328a986f09_26 e a = true) ∧
      ∀ a ∈ check_ac328a986f09_26.actions, e.applicable a = .no ∨ documented check_ac328a986f09_26 e a = true :=
  complete_iff check_ac328a986f09_26 e
set_option maxRecDepth 4096 in
example : tests check_ac328a986f09_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第四条（节选）　流动人口服务管理应当遵循以人为本、公平对待、便捷服务、依法管理的原则，建立党委领导、政府负责、部门协同、公众参与、齐抓共管的工作机制。
同一义务下的连续要求记录
-/
def check_d4995dd07292_4 : Rule :=
  ⟨"流动人口服务管理", ["遵循以人为本、公平对待、便捷服务、依法管理的原则", "建立党委领导、政府负责、部门协同、公众参与、齐抓共管的工作机制"]⟩
theorem rule_d4995dd07292_4 (e : Evidence) :
    complete check_d4995dd07292_4 e = true ↔ e.sameCase = true ∧ e.context check_d4995dd07292_4.subject = .yes ∧
      (∃ a ∈ check_d4995dd07292_4.actions, documented check_d4995dd07292_4 e a = true) ∧
      ∀ a ∈ check_d4995dd07292_4.actions, e.applicable a = .no ∨ documented check_d4995dd07292_4 e a = true :=
  complete_iff check_d4995dd07292_4 e
set_option maxRecDepth 4096 in
example : tests check_d4995dd07292_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十条（节选）　旅游景区（点）应当建立健全卫生管理制度，完善公共厕所、垃圾收集容器等公共卫生设施，做好垃圾、粪便、污水的无害化处理，保持景区（点）环境卫生。
同一义务下的连续要求记录
-/
def check_a50b22545b23_20 : Rule :=
  ⟨"旅游景区（点）", ["建立健全卫生管理制度", "完善公共厕所、垃圾收集容器等公共卫生设施", "做好垃圾、粪便、污水的无害化处理", "保持景区（点）环境卫生"]⟩
theorem rule_a50b22545b23_20 (e : Evidence) :
    complete check_a50b22545b23_20 e = true ↔ e.sameCase = true ∧ e.context check_a50b22545b23_20.subject = .yes ∧
      (∃ a ∈ check_a50b22545b23_20.actions, documented check_a50b22545b23_20 e a = true) ∧
      ∀ a ∈ check_a50b22545b23_20.actions, e.applicable a = .no ∨ documented check_a50b22545b23_20 e a = true :=
  complete_iff check_a50b22545b23_20 e
set_option maxRecDepth 4096 in
example : tests check_a50b22545b23_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
