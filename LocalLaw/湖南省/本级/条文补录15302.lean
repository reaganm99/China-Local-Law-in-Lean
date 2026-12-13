import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省秸秆综合利用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0571e86607c76
原文节选
第五条（节选）　省人民政府应当组织生态环境、住房和城乡建设、交通运输、农业农村、林业、教育、科学技术、卫生健康、文化和旅游、应急管理、消防救援、气象、机场管理等部门和机构科学合理划定禁烧区域和规定禁烧时段。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_021985285fb8_5 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "组织生态环境、住房和城乡建设、交通运输、农业农村、林业、教育、科学技术、卫生健康、文化和旅游、应急管理、消防救援、气象、机场管理等部门和机构科学合理划定禁烧区域和规定禁烧时段", .duty⟩
theorem rule_021985285fb8_5 (e : Evidence) :
    review check_021985285fb8_5 e = outcome check_021985285fb8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_021985285fb8_5.context = .yes ∧ e.party check_021985285fb8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_021985285fb8_5.action = .yes ∧ qualification check_021985285fb8_5 e = .yes :=
  review_iff check_021985285fb8_5 e
example : tests check_021985285fb8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第十六条（节选）　严格保护梅山龙宫溶洞内的石笋、石钟乳、鹅管、雾凇等自然岩溶资源，不得敲打、攀折、损毁；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_702541819ee8_16 : Rule :=
  ⟨"严格保护梅山龙宫溶洞内的石笋、石钟乳、鹅管、雾凇等自然岩溶资源，", "本分句依上下文确定的适用主体", "", "敲打、攀折、损毁", .ban⟩
theorem rule_702541819ee8_16 (e : Evidence) :
    review check_702541819ee8_16 e = outcome check_702541819ee8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_702541819ee8_16.context = .yes ∧ e.party check_702541819ee8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_702541819ee8_16.action = .yes ∧ qualification check_702541819ee8_16 e = .yes :=
  review_iff check_702541819ee8_16 e
example : tests check_702541819ee8_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第六条（节选）　县级以上文化和旅游、文物、退役军人事务、档案等红色资源管理部门（以下简称红色资源管理部门）应当在同级党委宣传部门牵头建立的红色资源保护和利用联席会议统筹、协调和指导下，根据各自职责负责本行政区域内红色资源管理保护和利用工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01b09441d620_6 : Rule :=
  ⟨"县级以上文化和旅游、文物、退役军人事务、档案等红色资源管理部门（以下简称红色资源管理部门）", "本分句依上下文确定的适用主体", "", "在同级党委宣传部门牵头建立的红色资源保护和利用联席会议统筹、协调和指导下，根据各自职责负责本行政区域内红色资源管理保护和利用工作", .duty⟩
theorem rule_01b09441d620_6 (e : Evidence) :
    review check_01b09441d620_6 e = outcome check_01b09441d620_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_01b09441d620_6.context = .yes ∧ e.party check_01b09441d620_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01b09441d620_6.action = .yes ∧ qualification check_01b09441d620_6 e = .yes :=
  review_iff check_01b09441d620_6 e
example : tests check_01b09441d620_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第十三条（节选）　耕地使用者应当按照有关法律法规的规定，科学、合理、安全使用农药，降低农药在耕地中的残留量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76716ab7445e_13 : Rule :=
  ⟨"耕地使用者", "耕地使用者", "", "按照有关法律法规的规定，科学、合理、安全使用农药，降低农药在耕地中的残留量", .duty⟩
theorem rule_76716ab7445e_13 (e : Evidence) :
    review check_76716ab7445e_13 e = outcome check_76716ab7445e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_76716ab7445e_13.context = .yes ∧ e.party check_76716ab7445e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76716ab7445e_13.action = .yes ∧ qualification check_76716ab7445e_13 e = .yes :=
  review_iff check_76716ab7445e_13 e
example : tests check_76716ab7445e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第三条（节选）　用人单位应当建立并落实职业病防治责任制，明确各相关岗位职业病防治的责任人、责任范围、考核标准等内容，并与责任人签订责任状，定期对责任人进行考核。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d702b0d0b3c_3 : Rule :=
  ⟨"用人单位", "用人单位", "", "建立并落实职业病防治责任制，明确各相关岗位职业病防治的责任人、责任范围、考核标准等内容，并与责任人签订责任状，定期对责任人进行考核", .duty⟩
theorem rule_2d702b0d0b3c_3 (e : Evidence) :
    review check_2d702b0d0b3c_3 e = outcome check_2d702b0d0b3c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d702b0d0b3c_3.context = .yes ∧ e.party check_2d702b0d0b3c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d702b0d0b3c_3.action = .yes ∧ qualification check_2d702b0d0b3c_3 e = .yes :=
  review_iff check_2d702b0d0b3c_3 e
example : tests check_2d702b0d0b3c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省茶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018413719d87237a
原文节选
第十条（节选）　省人民政府农业农村、教育、科技、人力资源社会保障等主管部门应当建立茶产业人才培养体系和职业技能等级认定体系，加强茶叶种植、加工、营销和茶文化等方面实用人才和职业技能人才培养、引进。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acd13ab3f000_10 : Rule :=
  ⟨"省人民政府农业农村、教育、科技、人力资源社会保障等主管部门", "省人民政府农业农村、教育、科技、人力资源社会保障等主管部门", "", "建立茶产业人才培养体系和职业技能等级认定体系，加强茶叶种植、加工、营销和茶文化等方面实用人才和职业技能人才培养、引进", .duty⟩
theorem rule_acd13ab3f000_10 (e : Evidence) :
    review check_acd13ab3f000_10 e = outcome check_acd13ab3f000_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_acd13ab3f000_10.context = .yes ∧ e.party check_acd13ab3f000_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acd13ab3f000_10.action = .yes ∧ qualification check_acd13ab3f000_10 e = .yes :=
  review_iff check_acd13ab3f000_10 e
example : tests check_acd13ab3f000_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第二十五条（节选）　已经达到国家规定的血吸虫病控制或者消灭标准的地区，当地人民政府应当组织有关部门、机构定期进行监测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d70a33be870_25 : Rule :=
  ⟨"已经达到国家规定的血吸虫病控制或者消灭标准的地区", "当地人民政府", "", "组织有关部门、机构定期进行监测", .duty⟩
theorem rule_1d70a33be870_25 (e : Evidence) :
    review check_1d70a33be870_25 e = outcome check_1d70a33be870_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d70a33be870_25.context = .yes ∧ e.party check_1d70a33be870_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d70a33be870_25.action = .yes ∧ qualification check_1d70a33be870_25 e = .yes :=
  review_iff check_1d70a33be870_25 e
example : tests check_1d70a33be870_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第二十六条（节选）　血防区县级以上人民政府卫生、农业（畜牧兽医、渔业、农机）、水利、林业、交通等主管部门应当切实履行血防工作职责，加强监督检查，及时纠正和查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d70a33be870_26 : Rule :=
  ⟨"血防区县级以上人民政府卫生、农业（畜牧兽医、渔业、农机）、水利、林业、交通等主管部门", "血防区县级以上人民政府卫生、农业（畜牧兽医、渔业、农机）、水利、林业、交通等主管部门", "", "切实履行血防工作职责，加强监督检查，及时纠正和查处违法行为", .duty⟩
theorem rule_1d70a33be870_26 (e : Evidence) :
    review check_1d70a33be870_26 e = outcome check_1d70a33be870_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d70a33be870_26.context = .yes ∧ e.party check_1d70a33be870_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d70a33be870_26.action = .yes ∧ qualification check_1d70a33be870_26 e = .yes :=
  review_iff check_1d70a33be870_26 e
example : tests check_1d70a33be870_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c0a9eb25aed
原文节选
第六条（节选）　行政执法机关及其行政执法人员履行行政执法职责，应当优化政务服务，提升行政效能，坚持问题导向，加强和规范事中事后监管，加大关系人民群众切身利益的重点领域执法力度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2212b37bff8f_6 : Rule :=
  ⟨"行政执法机关及其行政执法人员履行行政执法职责，", "本分句依上下文确定的适用主体", "", "优化政务服务，提升行政效能，坚持问题导向，加强和规范事中事后监管，加大关系人民群众切身利益的重点领域执法力度", .duty⟩
theorem rule_2212b37bff8f_6 (e : Evidence) :
    review check_2212b37bff8f_6 e = outcome check_2212b37bff8f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2212b37bff8f_6.context = .yes ∧ e.party check_2212b37bff8f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2212b37bff8f_6.action = .yes ∧ qualification check_2212b37bff8f_6 e = .yes :=
  review_iff check_2212b37bff8f_6 e
example : tests check_2212b37bff8f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第六条（节选）　招聘方案应当报上一级公安机关、人力资源和社会保障部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59148009aa74_6 : Rule :=
  ⟨"招聘方案", "招聘方案", "", "报上一级公安机关、人力资源和社会保障部门备案", .duty⟩
theorem rule_59148009aa74_6 (e : Evidence) :
    review check_59148009aa74_6 e = outcome check_59148009aa74_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_59148009aa74_6.context = .yes ∧ e.party check_59148009aa74_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59148009aa74_6.action = .yes ∧ qualification check_59148009aa74_6 e = .yes :=
  review_iff check_59148009aa74_6 e
example : tests check_59148009aa74_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第十三条（节选）　县级以上公安机关应当为直接协助参与执法执勤以及高危险岗位的警务辅助人员购买人身意外伤害保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59148009aa74_13 : Rule :=
  ⟨"县级以上公安机关", "县级以上公安机关", "", "为直接协助参与执法执勤以及高危险岗位的警务辅助人员购买人身意外伤害保险", .duty⟩
theorem rule_59148009aa74_13 (e : Evidence) :
    review check_59148009aa74_13 e = outcome check_59148009aa74_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_59148009aa74_13.context = .yes ∧ e.party check_59148009aa74_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59148009aa74_13.action = .yes ∧ qualification check_59148009aa74_13 e = .yes :=
  review_iff check_59148009aa74_13 e
example : tests check_59148009aa74_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二十三条（节选）　在协助开展执法执勤时，警务辅助人员遇有可能影响其公正履行职责的情形需要回避的，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59148009aa74_23 : Rule :=
  ⟨"在协助开展执法执勤时，警务辅助人员遇有可能影响其公正履行职责的情形需要回避的，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_59148009aa74_23 (e : Evidence) :
    review check_59148009aa74_23 e = outcome check_59148009aa74_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_59148009aa74_23.context = .yes ∧ e.party check_59148009aa74_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59148009aa74_23.action = .yes ∧ qualification check_59148009aa74_23 e = .yes :=
  review_iff check_59148009aa74_23 e
example : tests check_59148009aa74_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第三十八条（节选）　建立健全打击生产、销售和使用非法移动通信基站等违法行为的联动机制，市场监督管理等行政主管部门，无线电管理机构和通信管理机构应当配合公安机关对相关违法行为的查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fc5fe70fe96_38 : Rule :=
  ⟨"建立健全打击生产、销售和使用非法移动通信基站等违法行为的联动机制，市场监督管理等行政主管部门", "无线电管理机构和通信管理机构", "", "配合公安机关对相关违法行为的查处", .duty⟩
theorem rule_7fc5fe70fe96_38 (e : Evidence) :
    review check_7fc5fe70fe96_38 e = outcome check_7fc5fe70fe96_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fc5fe70fe96_38.context = .yes ∧ e.party check_7fc5fe70fe96_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fc5fe70fe96_38.action = .yes ∧ qualification check_7fc5fe70fe96_38 e = .yes :=
  review_iff check_7fc5fe70fe96_38 e
example : tests check_7fc5fe70fe96_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第二十三条（节选）　机动车驾驶员培训经营者应当按照国家规定的教学大纲实施培训，建立学员教学日志、培训记录和档案，向县（市、区）人民政府交通运输主管部门报送学员培训记录；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64b038802951_23 : Rule :=
  ⟨"机动车驾驶员培训经营者", "机动车驾驶员培训经营者", "", "按照国家规定的教学大纲实施培训，建立学员教学日志、培训记录和档案，向县（市、区）人民政府交通运输主管部门报送学员培训记录", .duty⟩
theorem rule_64b038802951_23 (e : Evidence) :
    review check_64b038802951_23 e = outcome check_64b038802951_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_64b038802951_23.context = .yes ∧ e.party check_64b038802951_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64b038802951_23.action = .yes ∧ qualification check_64b038802951_23 e = .yes :=
  review_iff check_64b038802951_23 e
example : tests check_64b038802951_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第三十八条（节选）　邮政企业、快递企业应当按照国家规定建立突发事件应急机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_02f218506635_38 : Rule :=
  ⟨"邮政企业、快递企业", "邮政企业、快递企业", "", "按照国家规定建立突发事件应急机制", .duty⟩
theorem rule_02f218506635_38 (e : Evidence) :
    review check_02f218506635_38 e = outcome check_02f218506635_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_02f218506635_38.context = .yes ∧ e.party check_02f218506635_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02f218506635_38.action = .yes ∧ qualification check_02f218506635_38 e = .yes :=
  review_iff check_02f218506635_38 e
example : tests check_02f218506635_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第四十六条（节选）　开办集邮票品集中交易市场，应当经邮政管理部门依法许可，并按照许可经营的业务范围依法经营。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_02f218506635_46 : Rule :=
  ⟨"开办集邮票品集中交易市场，", "本分句依上下文确定的适用主体", "", "经邮政管理部门依法许可，并按照许可经营的业务范围依法经营", .duty⟩
theorem rule_02f218506635_46 (e : Evidence) :
    review check_02f218506635_46 e = outcome check_02f218506635_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_02f218506635_46.context = .yes ∧ e.party check_02f218506635_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02f218506635_46.action = .yes ∧ qualification check_02f218506635_46 e = .yes :=
  review_iff check_02f218506635_46 e
example : tests check_02f218506635_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第八条（节选）　有关主管部门应当在自然保护区、禁猎采区采取生物措施和工程技术措施，改善野生动物的栖息环境、食物条件和野生植物的生长条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34c58cabc6c3_8 : Rule :=
  ⟨"有关主管部门", "有关主管部门", "", "在自然保护区、禁猎采区采取生物措施和工程技术措施，改善野生动物的栖息环境、食物条件和野生植物的生长条件", .duty⟩
theorem rule_34c58cabc6c3_8 (e : Evidence) :
    review check_34c58cabc6c3_8 e = outcome check_34c58cabc6c3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_34c58cabc6c3_8.context = .yes ∧ e.party check_34c58cabc6c3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34c58cabc6c3_8.action = .yes ∧ qualification check_34c58cabc6c3_8 e = .yes :=
  review_iff check_34c58cabc6c3_8 e
example : tests check_34c58cabc6c3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十一条（节选）　猎捕有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物的，应当依法取得县级以上人民政府林业行政主管部门核发的狩猎证，并服从猎捕量限额管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34c58cabc6c3_11 : Rule :=
  ⟨"猎捕有重要生态、科学、社会价值的陆生野生动物和省重点保护野生动物的，", "本分句依上下文确定的适用主体", "依法", "取得县级以上人民政府林业行政主管部门核发的狩猎证，并服从猎捕量限额管理", .duty⟩
theorem rule_34c58cabc6c3_11 (e : Evidence) :
    review check_34c58cabc6c3_11 e = outcome check_34c58cabc6c3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_34c58cabc6c3_11.context = .yes ∧ e.party check_34c58cabc6c3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34c58cabc6c3_11.action = .yes ∧ qualification check_34c58cabc6c3_11 e = .yes :=
  review_iff check_34c58cabc6c3_11 e
example : tests check_34c58cabc6c3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十六条（节选）　宾馆、饭店、招待所和个体饮食摊担等，不得收购、宰杀、加工、出售重点保护的野生动物及其产品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34c58cabc6c3_16 : Rule :=
  ⟨"宾馆、饭店、招待所和个体饮食摊担等，", "本分句依上下文确定的适用主体", "", "收购、宰杀、加工、出售重点保护的野生动物及其产品", .ban⟩
theorem rule_34c58cabc6c3_16 (e : Evidence) :
    review check_34c58cabc6c3_16 e = outcome check_34c58cabc6c3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_34c58cabc6c3_16.context = .yes ∧ e.party check_34c58cabc6c3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34c58cabc6c3_16.action = .yes ∧ qualification check_34c58cabc6c3_16 e = .yes :=
  review_iff check_34c58cabc6c3_16 e
example : tests check_34c58cabc6c3_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十九条（节选）　各级人民政府应当支持、指导、帮助以食用为目的和非因科研、药用、展示等特殊情况养殖野生动物的经营主体调整、转变生产经营活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34c58cabc6c3_19 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "支持、指导、帮助以食用为目的和非因科研、药用、展示等特殊情况养殖野生动物的经营主体调整、转变生产经营活动", .duty⟩
theorem rule_34c58cabc6c3_19 (e : Evidence) :
    review check_34c58cabc6c3_19 e = outcome check_34c58cabc6c3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_34c58cabc6c3_19.context = .yes ∧ e.party check_34c58cabc6c3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34c58cabc6c3_19.action = .yes ∧ qualification check_34c58cabc6c3_19 e = .yes :=
  review_iff check_34c58cabc6c3_19 e
example : tests check_34c58cabc6c3_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十三条（节选）　自创区内园区管理机构可以根据需要，设立或者参与设立主要从事科学研究、技术创新和研发服务，投资主体多元化、管理制度现代化、运行机制市场化、用人机制灵活且具有独立法人资格的新型研发机构。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92f6502760a3_13 : Rule :=
  ⟨"自创区内园区管理机构", "自创区内园区管理机构", "", "根据需要，设立或者参与设立主要从事科学研究、技术创新和研发服务，投资主体多元化、管理制度现代化、运行机制市场化、用人机制灵活且具有独立法人资格的新型研发机构", .choice⟩
theorem rule_92f6502760a3_13 (e : Evidence) :
    review check_92f6502760a3_13 e = outcome check_92f6502760a3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_92f6502760a3_13.context = .yes ∧ e.party check_92f6502760a3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92f6502760a3_13.action = .yes ∧ qualification check_92f6502760a3_13 e = .yes :=
  review_iff check_92f6502760a3_13 e
example : tests check_92f6502760a3_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第十三条（节选）　对核心生态保护区实行利益补偿制度，省人民政府应当根据本条规定及时制定补偿的具体办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e14b7212c4f1_13 : Rule :=
  ⟨"对核心生态保护区实行利益补偿制度", "省人民政府", "", "根据本条规定及时制定补偿的具体办法", .duty⟩
theorem rule_e14b7212c4f1_13 (e : Evidence) :
    review check_e14b7212c4f1_13 e = outcome check_e14b7212c4f1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e14b7212c4f1_13.context = .yes ∧ e.party check_e14b7212c4f1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e14b7212c4f1_13.action = .yes ∧ qualification check_e14b7212c4f1_13 e = .yes :=
  review_iff check_e14b7212c4f1_13 e
example : tests check_e14b7212c4f1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第四十四条（节选）　在不影响桥梁结构完好和运行安全的情况下，跨城区或者居民聚集区高速公路桥梁桥下空间可以用于群众休闲娱乐、体育健身或者其他公益活动，具体办法由省人民政府交通运输主管部门会同公安、应急管理等部门制定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d85874de50f2_44 : Rule :=
  ⟨"在不影响桥梁结构完好和运行安全的情况下，跨城区或者居民聚集区高速公路桥梁桥下空间", "本分句依上下文确定的适用主体", "", "用于群众休闲娱乐、体育健身或者其他公益活动，具体办法由省人民政府交通运输主管部门会同公安、应急管理等部门制定", .choice⟩
theorem rule_d85874de50f2_44 (e : Evidence) :
    review check_d85874de50f2_44 e = outcome check_d85874de50f2_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d85874de50f2_44.context = .yes ∧ e.party check_d85874de50f2_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d85874de50f2_44.action = .yes ∧ qualification check_d85874de50f2_44 e = .yes :=
  review_iff check_d85874de50f2_44 e
example : tests check_d85874de50f2_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第四十九条（节选）　执行任务的警车、消防车、救护车、救援车以及从事高速公路管理、养护活动的车辆和设备可以使用应急车道；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d85874de50f2_49 : Rule :=
  ⟨"执行任务的警车、消防车、救护车、救援车以及从事高速公路管理、养护活动的车辆和设备", "本分句依上下文确定的适用主体", "", "使用应急车道", .choice⟩
theorem rule_d85874de50f2_49 (e : Evidence) :
    review check_d85874de50f2_49 e = outcome check_d85874de50f2_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_d85874de50f2_49.context = .yes ∧ e.party check_d85874de50f2_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d85874de50f2_49.action = .yes ∧ qualification check_d85874de50f2_49 e = .yes :=
  review_iff check_d85874de50f2_49 e
example : tests check_d85874de50f2_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
