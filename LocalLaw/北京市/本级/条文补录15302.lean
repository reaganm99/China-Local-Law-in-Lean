import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第十九条（节选）　区分所有权的住宅共用部位、共用设施设备发生危及房屋建筑使用安全等紧急情况需要立即消除安全隐患的，可以按照国家和本市关于应急使用住宅专项维修资金的规定启动应急维修。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0358d2cfdd3e_19 : Rule :=
  ⟨"区分所有权的住宅共用部位、共用设施设备发生危及房屋建筑使用安全等紧急情况需要立即消除安全隐患的，", "本分句依上下文确定的适用主体", "", "按照国家和本市关于应急使用住宅专项维修资金的规定启动应急维修", .choice⟩
theorem rule_0358d2cfdd3e_19 (e : Evidence) :
    review check_0358d2cfdd3e_19 e = outcome check_0358d2cfdd3e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0358d2cfdd3e_19.context = .yes ∧ e.party check_0358d2cfdd3e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0358d2cfdd3e_19.action = .yes ∧ qualification check_0358d2cfdd3e_19 e = .yes :=
  review_iff check_0358d2cfdd3e_19 e
example : tests check_0358d2cfdd3e_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第十条（节选）　京津冀社会保障卡持卡人可以按照规定，凭社会保障卡在三地办理就业创业、劳动关系、人才人事等人力资源业务，养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45d8995b8dcc_10 : Rule :=
  ⟨"京津冀社会保障卡持卡人", "本分句依上下文确定的适用主体", "", "按照规定，凭社会保障卡在三地办理就业创业、劳动关系、人才人事等人力资源业务，养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务", .choice⟩
theorem rule_45d8995b8dcc_10 (e : Evidence) :
    review check_45d8995b8dcc_10 e = outcome check_45d8995b8dcc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_45d8995b8dcc_10.context = .yes ∧ e.party check_45d8995b8dcc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45d8995b8dcc_10.action = .yes ∧ qualification check_45d8995b8dcc_10 e = .yes :=
  review_iff check_45d8995b8dcc_10 e
example : tests check_45d8995b8dcc_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第十三条（节选）　京津冀社会保障卡持卡人可以凭社会保障卡，在纳入应用项目清单的图书馆、博物馆、旅游景区、公园等文化和旅游场所入馆借阅、入馆参观、入园游览。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45d8995b8dcc_13 : Rule :=
  ⟨"京津冀社会保障卡持卡人", "本分句依上下文确定的适用主体", "", "凭社会保障卡，在纳入应用项目清单的图书馆、博物馆、旅游景区、公园等文化和旅游场所入馆借阅、入馆参观、入园游览", .choice⟩
theorem rule_45d8995b8dcc_13 (e : Evidence) :
    review check_45d8995b8dcc_13 e = outcome check_45d8995b8dcc_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_45d8995b8dcc_13.context = .yes ∧ e.party check_45d8995b8dcc_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45d8995b8dcc_13.action = .yes ∧ qualification check_45d8995b8dcc_13 e = .yes :=
  review_iff check_45d8995b8dcc_13 e
example : tests check_45d8995b8dcc_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十九条（节选）　市人民政府可以开展公共数据专区授权运营。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38d40b066a52_19 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "开展公共数据专区授权运营", .choice⟩
theorem rule_38d40b066a52_19 (e : Evidence) :
    review check_38d40b066a52_19 e = outcome check_38d40b066a52_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_38d40b066a52_19.context = .yes ∧ e.party check_38d40b066a52_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38d40b066a52_19.action = .yes ∧ qualification check_38d40b066a52_19 e = .yes :=
  review_iff check_38d40b066a52_19 e
example : tests check_38d40b066a52_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第五十一条（节选）　网信、教育、人力资源和社会保障、人才工作等部门应当组织实施全民数字素养与技能提升计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38d40b066a52_51 : Rule :=
  ⟨"网信、教育、人力资源和社会保障、人才工作等部门", "网信、教育、人力资源和社会保障、人才工作等部门", "", "组织实施全民数字素养与技能提升计划", .duty⟩
theorem rule_38d40b066a52_51 (e : Evidence) :
    review check_38d40b066a52_51 e = outcome check_38d40b066a52_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_38d40b066a52_51.context = .yes ∧ e.party check_38d40b066a52_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38d40b066a52_51.action = .yes ∧ qualification check_38d40b066a52_51 e = .yes :=
  review_iff check_38d40b066a52_51 e
example : tests check_38d40b066a52_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第十一条（节选）　公民应当牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f169fc7964b5_11 : Rule :=
  ⟨"公民", "公民", "", "牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结", .duty⟩
theorem rule_f169fc7964b5_11 (e : Evidence) :
    review check_f169fc7964b5_11 e = outcome check_f169fc7964b5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f169fc7964b5_11.context = .yes ∧ e.party check_f169fc7964b5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f169fc7964b5_11.action = .yes ∧ qualification check_f169fc7964b5_11 e = .yes :=
  review_iff check_f169fc7964b5_11 e
example : tests check_f169fc7964b5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第十二条（节选）　公民应当增强首都意识，维护首都文明形象，积极支持和参与国家及本市依法组织的重大活动，注重国际交往文明礼仪，配合相关管理措施，参与相关服务保障活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f169fc7964b5_12 : Rule :=
  ⟨"公民", "公民", "", "增强首都意识，维护首都文明形象，积极支持和参与国家及本市依法组织的重大活动，注重国际交往文明礼仪，配合相关管理措施，参与相关服务保障活动", .duty⟩
theorem rule_f169fc7964b5_12 (e : Evidence) :
    review check_f169fc7964b5_12 e = outcome check_f169fc7964b5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f169fc7964b5_12.context = .yes ∧ e.party check_f169fc7964b5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f169fc7964b5_12.action = .yes ∧ qualification check_f169fc7964b5_12 e = .yes :=
  review_iff check_f169fc7964b5_12 e
example : tests check_f169fc7964b5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第五十三条（节选）　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f169fc7964b5_53 : Rule :=
  ⟨"政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等", "本分句依上下文确定的适用主体", "", "发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务", .duty⟩
theorem rule_f169fc7964b5_53 (e : Evidence) :
    review check_f169fc7964b5_53 e = outcome check_f169fc7964b5_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_f169fc7964b5_53.context = .yes ∧ e.party check_f169fc7964b5_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f169fc7964b5_53.action = .yes ∧ qualification check_f169fc7964b5_53 e = .yes :=
  review_iff check_f169fc7964b5_53 e
example : tests check_f169fc7964b5_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第六条（节选）　准予特殊保障的单位，应当建立无人驾驶航空器及其核心部件的购买、运输、存放和使用安全管理制度，明确管理责任，防止出租、出借、丢失、被盗、被抢等情况发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af87a787019d_6 : Rule :=
  ⟨"准予特殊保障的单位，", "本分句依上下文确定的适用主体", "", "建立无人驾驶航空器及其核心部件的购买、运输、存放和使用安全管理制度，明确管理责任，防止出租、出借、丢失、被盗、被抢等情况发生", .duty⟩
theorem rule_af87a787019d_6 (e : Evidence) :
    review check_af87a787019d_6 e = outcome check_af87a787019d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_af87a787019d_6.context = .yes ∧ e.party check_af87a787019d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af87a787019d_6.action = .yes ∧ qualification check_af87a787019d_6 e = .yes :=
  review_iff check_af87a787019d_6 e
example : tests check_af87a787019d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十六条（节选）　市、区广播电视台应当创造条件，在播出电视节目时同步配备字幕；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79c697495497_26 : Rule :=
  ⟨"市、区广播电视台", "本分句依上下文确定的适用主体", "", "创造条件，在播出电视节目时同步配备字幕", .duty⟩
theorem rule_79c697495497_26 (e : Evidence) :
    review check_79c697495497_26 e = outcome check_79c697495497_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_79c697495497_26.context = .yes ∧ e.party check_79c697495497_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79c697495497_26.action = .yes ∧ qualification check_79c697495497_26 e = .yes :=
  review_iff check_79c697495497_26 e
example : tests check_79c697495497_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第七条（节选）　政府、家庭、学校、社会应当教育、帮助、指导未成年人树立自尊、自信、自立、自强意识，引导未成年人增强自我保护意识，依法维护自身合法权益；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1885527c062b_7 : Rule :=
  ⟨"政府、家庭、学校、社会", "本分句依上下文确定的适用主体", "", "教育、帮助、指导未成年人树立自尊、自信、自立、自强意识，引导未成年人增强自我保护意识，依法维护自身合法权益", .duty⟩
theorem rule_1885527c062b_7 (e : Evidence) :
    review check_1885527c062b_7 e = outcome check_1885527c062b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_7.context = .yes ∧ e.party check_1885527c062b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_7.action = .yes ∧ qualification check_1885527c062b_7 e = .yes :=
  review_iff check_1885527c062b_7 e
example : tests check_1885527c062b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第二十五条（节选）　学校、幼儿园应当加强与未成年学生、幼儿的父母或者其他监护人的联系，及时沟通其学习、生活、身心健康、安全等情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1885527c062b_25 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "加强与未成年学生、幼儿的父母或者其他监护人的联系，及时沟通其学习、生活、身心健康、安全等情况", .duty⟩
theorem rule_1885527c062b_25 (e : Evidence) :
    review check_1885527c062b_25 e = outcome check_1885527c062b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_25.context = .yes ∧ e.party check_1885527c062b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_25.action = .yes ∧ qualification check_1885527c062b_25 e = .yes :=
  review_iff check_1885527c062b_25 e
example : tests check_1885527c062b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第三十一条（节选）　旅馆、宾馆、酒店、民宿等住宿经营者接待未成年人入住时，应当询问其父母或者其他监护人的联系方式、同住人员身份关系等情况，并如实记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1885527c062b_31 : Rule :=
  ⟨"旅馆、宾馆、酒店、民宿等住宿经营者接待未成年人入住时，", "本分句依上下文确定的适用主体", "", "询问其父母或者其他监护人的联系方式、同住人员身份关系等情况，并如实记录", .duty⟩
theorem rule_1885527c062b_31 (e : Evidence) :
    review check_1885527c062b_31 e = outcome check_1885527c062b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_31.context = .yes ∧ e.party check_1885527c062b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_31.action = .yes ∧ qualification check_1885527c062b_31 e = .yes :=
  review_iff check_1885527c062b_31 e
example : tests check_1885527c062b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十七条（节选）　公安机关在办案过程中或者接受报告后，发现未成年人的父母或者其他监护人严重伤害未成年人或者实施其他严重侵犯未成年人合法权益行为，致使未成年人面临人身安全威胁、处于无人照料等危险状况的，应当立即制止，将面临紧急危险的未成年人带离危险环境，并通知住所地民政部门、居民委员会或者村民委员会依法进行安置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1885527c062b_47 : Rule :=
  ⟨"公安机关在办案过程中或者接受报告后，发现未成年人的父母或者其他监护人严重伤害未成年人或者实施其他严重侵犯未成年人合法权益行为，致使未成年人面临人身安全威胁、处于无人照料等危险状况的，", "本分句依上下文确定的适用主体", "立即", "制止，将面临紧急危险的未成年人带离危险环境，并通知住所地民政部门、居民委员会或者村民委员会依法进行安置", .duty⟩
theorem rule_1885527c062b_47 (e : Evidence) :
    review check_1885527c062b_47 e = outcome check_1885527c062b_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_47.context = .yes ∧ e.party check_1885527c062b_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_47.action = .yes ∧ qualification check_1885527c062b_47 e = .yes :=
  review_iff check_1885527c062b_47 e
example : tests check_1885527c062b_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第十九条（节选）　新建、改建、扩建交通客运换乘场站、中小学校、医院及其他客流集中的公共场所，应当在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68a446d89fc1_19 : Rule :=
  ⟨"新建、改建、扩建交通客运换乘场站、中小学校、医院及其他客流集中的公共场所，", "本分句依上下文确定的适用主体", "", "在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用", .duty⟩
theorem rule_68a446d89fc1_19 (e : Evidence) :
    review check_68a446d89fc1_19 e = outcome check_68a446d89fc1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a446d89fc1_19.context = .yes ∧ e.party check_68a446d89fc1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a446d89fc1_19.action = .yes ∧ qualification check_68a446d89fc1_19 e = .yes :=
  review_iff check_68a446d89fc1_19 e
example : tests check_68a446d89fc1_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第四十二条（节选）　乡镇人民政府、街道办事处确定的停车监督、管理人员，以及受委托专业化停车企业人员应当协助公安机关交通管理部门维护道路停车秩序，劝阻、告知道路停车违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68a446d89fc1_42 : Rule :=
  ⟨"乡镇人民政府、街道办事处确定的停车监督、管理人员", "以及受委托专业化停车企业人员", "", "协助公安机关交通管理部门维护道路停车秩序，劝阻、告知道路停车违法行为", .duty⟩
theorem rule_68a446d89fc1_42 (e : Evidence) :
    review check_68a446d89fc1_42 e = outcome check_68a446d89fc1_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a446d89fc1_42.context = .yes ∧ e.party check_68a446d89fc1_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a446d89fc1_42.action = .yes ∧ qualification check_68a446d89fc1_42 e = .yes :=
  review_iff check_68a446d89fc1_42 e
example : tests check_68a446d89fc1_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第三十三条（节选）　大型群众性活动的主办者或者承办者应当将气象灾害风险评估纳入安全风险预测或者安全风险评估，主动获取气象灾害预警信息，并根据气象灾害预警信息调整活动方案，确保活动安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3672cad15814_33 : Rule :=
  ⟨"大型群众性活动的主办者或者承办者", "本分句依上下文确定的适用主体", "", "将气象灾害风险评估纳入安全风险预测或者安全风险评估，主动获取气象灾害预警信息，并根据气象灾害预警信息调整活动方案，确保活动安全", .duty⟩
theorem rule_3672cad15814_33 (e : Evidence) :
    review check_3672cad15814_33 e = outcome check_3672cad15814_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3672cad15814_33.context = .yes ∧ e.party check_3672cad15814_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3672cad15814_33.action = .yes ∧ qualification check_3672cad15814_33 e = .yes :=
  review_iff check_3672cad15814_33 e
example : tests check_3672cad15814_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第四十条（节选）　建筑物、构筑物、户外广告牌、玻璃幕墙、树木的所有权人或者管理人，应当定期开展防风避险巡查，设置必要的警示标识，采取措施及时消除搁置物、悬挂物脱落、坠落和树木折断等安全隐患，避免和减轻大风灾害造成的危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3672cad15814_40 : Rule :=
  ⟨"建筑物、构筑物、户外广告牌、玻璃幕墙、树木的所有权人或者管理人，", "本分句依上下文确定的适用主体", "定期", "开展防风避险巡查，设置必要的警示标识，采取措施及时消除搁置物、悬挂物脱落、坠落和树木折断等安全隐患，避免和减轻大风灾害造成的危害", .duty⟩
theorem rule_3672cad15814_40 (e : Evidence) :
    review check_3672cad15814_40 e = outcome check_3672cad15814_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3672cad15814_40.context = .yes ∧ e.party check_3672cad15814_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3672cad15814_40.action = .yes ∧ qualification check_3672cad15814_40 e = .yes :=
  review_iff check_3672cad15814_40 e
example : tests check_3672cad15814_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第八条（节选）　单位和个体工商户排放水污染物，不得超过国家和本市规定的水污染物排放标准及重点水污染物排放总量控制指标。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c07088b7d566_8 : Rule :=
  ⟨"单位和个体工商户排放水污染物，", "本分句依上下文确定的适用主体", "", "超过国家和本市规定的水污染物排放标准及重点水污染物排放总量控制指标", .ban⟩
theorem rule_c07088b7d566_8 (e : Evidence) :
    review check_c07088b7d566_8 e = outcome check_c07088b7d566_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c07088b7d566_8.context = .yes ∧ e.party check_c07088b7d566_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c07088b7d566_8.action = .yes ∧ qualification check_c07088b7d566_8 e = .yes :=
  review_iff check_c07088b7d566_8 e
example : tests check_c07088b7d566_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十八条（节选）　遇到重大及以上洪涝灾害的，有关区人民政府应当组织编制重建计划，推进受灾地区恢复重建。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1d28a3cc3d7_28 : Rule :=
  ⟨"遇到重大及以上洪涝灾害的", "有关区人民政府", "", "组织编制重建计划，推进受灾地区恢复重建", .duty⟩
theorem rule_a1d28a3cc3d7_28 (e : Evidence) :
    review check_a1d28a3cc3d7_28 e = outcome check_a1d28a3cc3d7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1d28a3cc3d7_28.context = .yes ∧ e.party check_a1d28a3cc3d7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1d28a3cc3d7_28.action = .yes ∧ qualification check_a1d28a3cc3d7_28 e = .yes :=
  review_iff check_a1d28a3cc3d7_28 e
example : tests check_a1d28a3cc3d7_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第二十条（节选）　在堤防和护堤地以外的河道、湖泊和其他水工程管理范围内，在不影响河势稳定或者防洪安全的情况下，经过批准可以取土、开采地下资源、进行考古发掘等活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67ba9cb96090_20 : Rule :=
  ⟨"在堤防和护堤地以外的河道、湖泊和其他水工程管理范围内，在不影响河势稳定或者防洪安全的情况下，经过批准", "本分句依上下文确定的适用主体", "", "取土、开采地下资源、进行考古发掘等活动", .choice⟩
theorem rule_67ba9cb96090_20 (e : Evidence) :
    review check_67ba9cb96090_20 e = outcome check_67ba9cb96090_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_67ba9cb96090_20.context = .yes ∧ e.party check_67ba9cb96090_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67ba9cb96090_20.action = .yes ∧ qualification check_67ba9cb96090_20 e = .yes :=
  review_iff check_67ba9cb96090_20 e
example : tests check_67ba9cb96090_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第三十二条（节选）　在河流两岸和湖泊、水库、塘坝周边从事规模畜禽养殖的，应当符合全市畜牧业发展规划，并对畜禽粪便、废物进行无害化处理，实行污水达标排放，保证水源质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67ba9cb96090_32 : Rule :=
  ⟨"在河流两岸和湖泊、水库、塘坝周边从事规模畜禽养殖的，", "本分句依上下文确定的适用主体", "", "符合全市畜牧业发展规划，并对畜禽粪便、废物进行无害化处理，实行污水达标排放，保证水源质量", .duty⟩
theorem rule_67ba9cb96090_32 (e : Evidence) :
    review check_67ba9cb96090_32 e = outcome check_67ba9cb96090_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_67ba9cb96090_32.context = .yes ∧ e.party check_67ba9cb96090_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67ba9cb96090_32.action = .yes ∧ qualification check_67ba9cb96090_32 e = .yes :=
  review_iff check_67ba9cb96090_32 e
example : tests check_67ba9cb96090_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第三十一条（节选）　基础测绘成果和使用财政资金完成的其他测绘成果，用于政府决策和社会公益性事业的，应当无偿提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c48ba73bd3a9_31 : Rule :=
  ⟨"基础测绘成果和使用财政资金完成的其他测绘成果，用于政府决策和社会公益性事业的，", "本分句依上下文确定的适用主体", "", "无偿提供", .duty⟩
theorem rule_c48ba73bd3a9_31 (e : Evidence) :
    review check_c48ba73bd3a9_31 e = outcome check_c48ba73bd3a9_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c48ba73bd3a9_31.context = .yes ∧ e.party check_c48ba73bd3a9_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c48ba73bd3a9_31.action = .yes ∧ qualification check_c48ba73bd3a9_31 e = .yes :=
  review_iff check_c48ba73bd3a9_31 e
example : tests check_c48ba73bd3a9_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二条（节选）　本市行政区域内的机关、团体、企业、事业等单位及个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9ae54ac125c_2 : Rule :=
  ⟨"本市行政区域内的机关、团体、企业、事业等单位及个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_e9ae54ac125c_2 (e : Evidence) :
    review check_e9ae54ac125c_2 e = outcome check_e9ae54ac125c_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_2.context = .yes ∧ e.party check_e9ae54ac125c_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_2.action = .yes ∧ qualification check_e9ae54ac125c_2 e = .yes :=
  review_iff check_e9ae54ac125c_2 e
example : tests check_e9ae54ac125c_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二十五条（节选）　建筑物由一个所有权人直接管理使用的，所有权人应当履行消防安全责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9ae54ac125c_25 : Rule :=
  ⟨"建筑物由一个所有权人直接管理使用的", "所有权人", "", "履行消防安全责任", .duty⟩
theorem rule_e9ae54ac125c_25 (e : Evidence) :
    review check_e9ae54ac125c_25 e = outcome check_e9ae54ac125c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_25.context = .yes ∧ e.party check_e9ae54ac125c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_25.action = .yes ∧ qualification check_e9ae54ac125c_25 e = .yes :=
  review_iff check_e9ae54ac125c_25 e
example : tests check_e9ae54ac125c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五十条（节选）　智慧消防应当纳入智慧城市建设总体布局，统一规划、同步建设实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9ae54ac125c_50 : Rule :=
  ⟨"智慧消防", "本分句依上下文确定的适用主体", "", "纳入智慧城市建设总体布局，统一规划、同步建设实施", .duty⟩
theorem rule_e9ae54ac125c_50 (e : Evidence) :
    review check_e9ae54ac125c_50 e = outcome check_e9ae54ac125c_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_50.context = .yes ∧ e.party check_e9ae54ac125c_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_50.action = .yes ∧ qualification check_e9ae54ac125c_50 e = .yes :=
  review_iff check_e9ae54ac125c_50 e
example : tests check_e9ae54ac125c_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十四条（节选）　消防监管部门统一组织和指挥火灾现场扑救，参与火灾扑救的单位和个人必须服从消防监管部门的统一指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9ae54ac125c_74 : Rule :=
  ⟨"消防监管部门统一组织和指挥火灾现场扑救", "参与火灾扑救的单位和个人", "", "服从消防监管部门的统一指挥", .duty⟩
theorem rule_e9ae54ac125c_74 (e : Evidence) :
    review check_e9ae54ac125c_74 e = outcome check_e9ae54ac125c_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_74.context = .yes ∧ e.party check_e9ae54ac125c_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_74.action = .yes ∧ qualification check_e9ae54ac125c_74 e = .yes :=
  review_iff check_e9ae54ac125c_74 e
example : tests check_e9ae54ac125c_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第二十七条（节选）　燃气用户应当在具备安全用气条件的场所正确使用燃气和管道燃气自闭阀、气瓶调压器等设施设备；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f15951357a5_27 : Rule :=
  ⟨"燃气用户", "本分句依上下文确定的适用主体", "", "在具备安全用气条件的场所正确使用燃气和管道燃气自闭阀、气瓶调压器等设施设备", .duty⟩
theorem rule_5f15951357a5_27 (e : Evidence) :
    review check_5f15951357a5_27 e = outcome check_5f15951357a5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f15951357a5_27.context = .yes ∧ e.party check_5f15951357a5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f15951357a5_27.action = .yes ∧ qualification check_5f15951357a5_27 e = .yes :=
  review_iff check_5f15951357a5_27 e
example : tests check_5f15951357a5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第七十八条（节选）　业主、物业使用人应当遵守法律法规和规章的规定以及临时管理规约、管理规约的约定，按照规划用途合理、安全使用物业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6387d871123_78 : Rule :=
  ⟨"业主、物业使用人", "本分句依上下文确定的适用主体", "", "遵守法律法规和规章的规定以及临时管理规约、管理规约的约定，按照规划用途合理、安全使用物业", .duty⟩
theorem rule_f6387d871123_78 (e : Evidence) :
    review check_f6387d871123_78 e = outcome check_f6387d871123_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6387d871123_78.context = .yes ∧ e.party check_f6387d871123_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6387d871123_78.action = .yes ∧ qualification check_f6387d871123_78 e = .yes :=
  review_iff check_f6387d871123_78 e
example : tests check_f6387d871123_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第十八条（节选）　血站应当向献血者颁发国务院卫生健康部门统一制作的无偿献血证书，为献血者购买保险；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_04091771d681_18 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "向献血者颁发国务院卫生健康部门统一制作的无偿献血证书，为献血者购买保险", .duty⟩
theorem rule_04091771d681_18 (e : Evidence) :
    review check_04091771d681_18 e = outcome check_04091771d681_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_04091771d681_18.context = .yes ∧ e.party check_04091771d681_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04091771d681_18.action = .yes ∧ qualification check_04091771d681_18 e = .yes :=
  review_iff check_04091771d681_18 e
example : tests check_04091771d681_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第三十九条（节选）　医疗机构开展用血量大的医疗服务项目应当征求为其供血的血站意见，并同步制定用血保障计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_04091771d681_39 : Rule :=
  ⟨"医疗机构开展用血量大的医疗服务项目", "医疗机构开展用血量大的医疗服务项目", "", "征求为其供血的血站意见，并同步制定用血保障计划", .duty⟩
theorem rule_04091771d681_39 (e : Evidence) :
    review check_04091771d681_39 e = outcome check_04091771d681_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_04091771d681_39.context = .yes ∧ e.party check_04091771d681_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04091771d681_39.action = .yes ∧ qualification check_04091771d681_39 e = .yes :=
  review_iff check_04091771d681_39 e
example : tests check_04091771d681_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第十六条（节选）　市生态环境部门应当会同政府有关部门和有关区人民政府制定生态涵养区生物多样性保护规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c0366df0d92_16 : Rule :=
  ⟨"市生态环境部门", "市生态环境部门", "", "会同政府有关部门和有关区人民政府制定生态涵养区生物多样性保护规划", .duty⟩
theorem rule_3c0366df0d92_16 (e : Evidence) :
    review check_3c0366df0d92_16 e = outcome check_3c0366df0d92_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0366df0d92_16.context = .yes ∧ e.party check_3c0366df0d92_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0366df0d92_16.action = .yes ∧ qualification check_3c0366df0d92_16 e = .yes :=
  review_iff check_3c0366df0d92_16 e
example : tests check_3c0366df0d92_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第六条（节选）　饮用水必须符合国家卫生标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9760137ced04_6 : Rule :=
  ⟨"饮用水", "本分句依上下文确定的适用主体", "", "符合国家卫生标准", .duty⟩
theorem rule_9760137ced04_6 (e : Evidence) :
    review check_9760137ced04_6 e = outcome check_9760137ced04_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9760137ced04_6.context = .yes ∧ e.party check_9760137ced04_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9760137ced04_6.action = .yes ∧ qualification check_9760137ced04_6 e = .yes :=
  review_iff check_9760137ced04_6 e
example : tests check_9760137ced04_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十一条（节选）　对尚未列入国家规定管制的、具有成瘾性的物质，公安机关应当会同卫生健康、药品监督管理等部门组织专家进行风险评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea0d759128f0_21 : Rule :=
  ⟨"对尚未列入国家规定管制的、具有成瘾性的物质", "公安机关", "", "会同卫生健康、药品监督管理等部门组织专家进行风险评估", .duty⟩
theorem rule_ea0d759128f0_21 (e : Evidence) :
    review check_ea0d759128f0_21 e = outcome check_ea0d759128f0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_21.context = .yes ∧ e.party check_ea0d759128f0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_21.action = .yes ∧ qualification check_ea0d759128f0_21 e = .yes :=
  review_iff check_ea0d759128f0_21 e
example : tests check_ea0d759128f0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十二条（节选）　有关航空、铁路、公路运输经营单位、物流寄递企业及个人应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea0d759128f0_22 : Rule :=
  ⟨"有关航空、铁路、公路运输经营单位、物流寄递企业及个人", "有关航空、铁路、公路运输经营单位、物流寄递企业及个人", "", "予以配合", .duty⟩
theorem rule_ea0d759128f0_22 (e : Evidence) :
    review check_ea0d759128f0_22 e = outcome check_ea0d759128f0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_22.context = .yes ∧ e.party check_ea0d759128f0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_22.action = .yes ∧ qualification check_ea0d759128f0_22 e = .yes :=
  review_iff check_ea0d759128f0_22 e
example : tests check_ea0d759128f0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三条（节选）　突发公共卫生事件应急工作应当坚持人民至上、生命至上，遵循预防为主、防治结合、健康优先的方针，党委统一领导、政府分级负责、社会共同参与，落实属地、部门、单位和个人四方责任，科学、依法、精准应对。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d3c410d074_3 : Rule :=
  ⟨"突发公共卫生事件应急工作", "突发公共卫生事件应急工作", "", "坚持人民至上、生命至上，遵循预防为主、防治结合、健康优先的方针，党委统一领导、政府分级负责、社会共同参与，落实属地、部门、单位和个人四方责任，科学、依法、精准应对", .duty⟩
theorem rule_d0d3c410d074_3 (e : Evidence) :
    review check_d0d3c410d074_3 e = outcome check_d0d3c410d074_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_3.context = .yes ∧ e.party check_d0d3c410d074_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_3.action = .yes ∧ qualification check_d0d3c410d074_3 e = .yes :=
  review_iff check_d0d3c410d074_3 e
example : tests check_d0d3c410d074_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第七条（节选）　市、区人民政府及其有关部门采取的突发公共卫生事件应对措施，应当与事件可能造成的社会危害性质、程度和范围相适应；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d3c410d074_7 : Rule :=
  ⟨"市、区人民政府及其有关部门采取的突发公共卫生事件应对措施，", "本分句依上下文确定的适用主体", "", "与事件可能造成的社会危害性质、程度和范围相适应", .duty⟩
theorem rule_d0d3c410d074_7 (e : Evidence) :
    review check_d0d3c410d074_7 e = outcome check_d0d3c410d074_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_7.context = .yes ∧ e.party check_d0d3c410d074_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_7.action = .yes ∧ qualification check_d0d3c410d074_7 e = .yes :=
  review_iff check_d0d3c410d074_7 e
example : tests check_d0d3c410d074_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第十九条（节选）　市、区疾病预防控制机构应当对其他医疗卫生机构、城乡社区开展公共卫生工作进行技术指导、人员培训、考核，建立相互间信息、资源共享与互联互通等协作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d3c410d074_19 : Rule :=
  ⟨"市、区疾病预防控制机构", "市、区疾病预防控制机构", "", "对其他医疗卫生机构、城乡社区开展公共卫生工作进行技术指导、人员培训、考核，建立相互间信息、资源共享与互联互通等协作机制", .duty⟩
theorem rule_d0d3c410d074_19 (e : Evidence) :
    review check_d0d3c410d074_19 e = outcome check_d0d3c410d074_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_19.context = .yes ∧ e.party check_d0d3c410d074_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_19.action = .yes ∧ qualification check_d0d3c410d074_19 e = .yes :=
  review_iff check_d0d3c410d074_19 e
example : tests check_d0d3c410d074_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十五条（节选）　市、区人民政府有关部门应当规范监管场所、养老机构、儿童福利机构、残疾人服务机构、救助机构、精神卫生医疗机构等场所的应对措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d3c410d074_35 : Rule :=
  ⟨"市、区人民政府有关部门", "市、区人民政府有关部门", "", "规范监管场所、养老机构、儿童福利机构、残疾人服务机构、救助机构、精神卫生医疗机构等场所的应对措施", .duty⟩
theorem rule_d0d3c410d074_35 (e : Evidence) :
    review check_d0d3c410d074_35 e = outcome check_d0d3c410d074_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_35.context = .yes ∧ e.party check_d0d3c410d074_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_35.action = .yes ∧ qualification check_d0d3c410d074_35 e = .yes :=
  review_iff check_d0d3c410d074_35 e
example : tests check_d0d3c410d074_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十四条（节选）　物业服务人应当制定突发公共卫生事件应对工作方案，在街道办事处、乡镇人民政府的指导下，服从居民委员会、村民委员会安排、调度，配合做好社区、村群防群治工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d3c410d074_44 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "", "制定突发公共卫生事件应对工作方案，在街道办事处、乡镇人民政府的指导下，服从居民委员会、村民委员会安排、调度，配合做好社区、村群防群治工作", .duty⟩
theorem rule_d0d3c410d074_44 (e : Evidence) :
    review check_d0d3c410d074_44 e = outcome check_d0d3c410d074_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_44.context = .yes ∧ e.party check_d0d3c410d074_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_44.action = .yes ∧ qualification check_d0d3c410d074_44 e = .yes :=
  review_iff check_d0d3c410d074_44 e
example : tests check_d0d3c410d074_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十八条（节选）　市、区卫生健康部门应当加强对本行政区域内监测哨点、医疗卫生机构、第三方检验检测机构等单位履职情况的指导、监督，严厉查处未取得执业许可、登记注册的机构、个人非法从事诊疗活动的行为，规范有关单位、个人依法履行公共卫生职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0d3c410d074_48 : Rule :=
  ⟨"市、区卫生健康部门", "市、区卫生健康部门", "", "加强对本行政区域内监测哨点、医疗卫生机构、第三方检验检测机构等单位履职情况的指导、监督，严厉查处未取得执业许可、登记注册的机构、个人非法从事诊疗活动的行为，规范有关单位、个人依法履行公共卫生职责", .duty⟩
theorem rule_d0d3c410d074_48 (e : Evidence) :
    review check_d0d3c410d074_48 e = outcome check_d0d3c410d074_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_48.context = .yes ∧ e.party check_d0d3c410d074_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_48.action = .yes ∧ qualification check_d0d3c410d074_48 e = .yes :=
  review_iff check_d0d3c410d074_48 e
example : tests check_d0d3c410d074_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十九条（节选）　自愿住院接受治疗的精神疾病患者，可以自行决定出院；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20a816d10e6c_29 : Rule :=
  ⟨"自愿住院接受治疗的精神疾病患者，", "本分句依上下文确定的适用主体", "", "自行决定出院", .choice⟩
theorem rule_20a816d10e6c_29 (e : Evidence) :
    review check_20a816d10e6c_29 e = outcome check_20a816d10e6c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a816d10e6c_29.context = .yes ∧ e.party check_20a816d10e6c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a816d10e6c_29.action = .yes ∧ qualification check_20a816d10e6c_29 e = .yes :=
  review_iff check_20a816d10e6c_29 e
example : tests check_20a816d10e6c_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第三十一条（节选）　精神疾病患者有危害或者严重威胁公共安全或者他人人身、财产安全的行为的，公安机关可以将其送至精神卫生医疗机构，并及时通知其监护人或者近亲属；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20a816d10e6c_31 : Rule :=
  ⟨"精神疾病患者有危害或者严重威胁公共安全或者他人人身、财产安全的行为的", "公安机关", "", "将其送至精神卫生医疗机构，并及时通知其监护人或者近亲属", .choice⟩
theorem rule_20a816d10e6c_31 (e : Evidence) :
    review check_20a816d10e6c_31 e = outcome check_20a816d10e6c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a816d10e6c_31.context = .yes ∧ e.party check_20a816d10e6c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a816d10e6c_31.action = .yes ∧ qualification check_20a816d10e6c_31 e = .yes :=
  review_iff check_20a816d10e6c_31 e
example : tests check_20a816d10e6c_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第三十七条（节选）　精神卫生医疗机构应当安排适当的人员和场地，为住院治疗的精神疾病患者提供医疗康复服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20a816d10e6c_37 : Rule :=
  ⟨"精神卫生医疗机构", "精神卫生医疗机构", "", "安排适当的人员和场地，为住院治疗的精神疾病患者提供医疗康复服务", .duty⟩
theorem rule_20a816d10e6c_37 (e : Evidence) :
    review check_20a816d10e6c_37 e = outcome check_20a816d10e6c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a816d10e6c_37.context = .yes ∧ e.party check_20a816d10e6c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a816d10e6c_37.action = .yes ∧ qualification check_20a816d10e6c_37 e = .yes :=
  review_iff check_20a816d10e6c_37 e
example : tests check_20a816d10e6c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第三十九条（节选）　精神疾病预防控制机构、精神卫生医疗机构和社区卫生服务机构，应当指导社区康复机构和精神疾病患者家庭开展精神疾病的康复治疗，向精神疾病患者或者其监护人、近亲属传授康复方法、普及康复知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20a816d10e6c_39 : Rule :=
  ⟨"精神疾病预防控制机构、精神卫生医疗机构和社区卫生服务机构，", "本分句依上下文确定的适用主体", "", "指导社区康复机构和精神疾病患者家庭开展精神疾病的康复治疗，向精神疾病患者或者其监护人、近亲属传授康复方法、普及康复知识", .duty⟩
theorem rule_20a816d10e6c_39 (e : Evidence) :
    review check_20a816d10e6c_39 e = outcome check_20a816d10e6c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a816d10e6c_39.context = .yes ∧ e.party check_20a816d10e6c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a816d10e6c_39.action = .yes ∧ qualification check_20a816d10e6c_39 e = .yes :=
  review_iff check_20a816d10e6c_39 e
example : tests check_20a816d10e6c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十八条（节选）　绿地建设应当严格按照绿化规划实施，坚持生态、景观、文化协调统一和节约资源的原则，充分利用乡土植物，注重营造植物景观，突出生物多样性，形成合理的种植结构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0073d439641f_18 : Rule :=
  ⟨"绿地建设", "绿地建设", "", "严格按照绿化规划实施，坚持生态、景观、文化协调统一和节约资源的原则，充分利用乡土植物，注重营造植物景观，突出生物多样性，形成合理的种植结构", .duty⟩
theorem rule_0073d439641f_18 (e : Evidence) :
    review check_0073d439641f_18 e = outcome check_0073d439641f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0073d439641f_18.context = .yes ∧ e.party check_0073d439641f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0073d439641f_18.action = .yes ∧ qualification check_0073d439641f_18 e = .yes :=
  review_iff check_0073d439641f_18 e
example : tests check_0073d439641f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十八条（节选）　农村地区应当科学布局绿化用地，按照村庄园林化、道路林荫化、河渠风景化、农田林网化的要求实施绿化；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0073d439641f_28 : Rule :=
  ⟨"农村地区", "本分句依上下文确定的适用主体", "", "科学布局绿化用地，按照村庄园林化、道路林荫化、河渠风景化、农田林网化的要求实施绿化", .duty⟩
theorem rule_0073d439641f_28 (e : Evidence) :
    review check_0073d439641f_28 e = outcome check_0073d439641f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0073d439641f_28.context = .yes ∧ e.party check_0073d439641f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0073d439641f_28.action = .yes ∧ qualification check_0073d439641f_28 e = .yes :=
  review_iff check_0073d439641f_28 e
example : tests check_0073d439641f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第五十九条（节选）　砍伐许可证应当在砍伐现场公示，接受公众监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0073d439641f_59 : Rule :=
  ⟨"砍伐许可证", "本分句依上下文确定的适用主体", "", "在砍伐现场公示，接受公众监督", .duty⟩
theorem rule_0073d439641f_59 (e : Evidence) :
    review check_0073d439641f_59 e = outcome check_0073d439641f_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_0073d439641f_59.context = .yes ∧ e.party check_0073d439641f_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0073d439641f_59.action = .yes ∧ qualification check_0073d439641f_59 e = .yes :=
  review_iff check_0073d439641f_59 e
example : tests check_0073d439641f_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二十一条（节选）　参加养老保险社会统筹和大病医疗费用社会统筹的企业，在亏损或者破产后，应当依法缴纳或者清偿社会保险费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5aafec255f5_21 : Rule :=
  ⟨"参加养老保险社会统筹和大病医疗费用社会统筹的企业，在亏损或者破产后，", "本分句依上下文确定的适用主体", "依法", "缴纳或者清偿社会保险费用", .duty⟩
theorem rule_e5aafec255f5_21 (e : Evidence) :
    review check_e5aafec255f5_21 e = outcome check_e5aafec255f5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5aafec255f5_21.context = .yes ∧ e.party check_e5aafec255f5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5aafec255f5_21.action = .yes ∧ qualification check_e5aafec255f5_21 e = .yes :=
  review_iff check_e5aafec255f5_21 e
example : tests check_e5aafec255f5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第二十二条（节选）　轨道交通地面线路、高架线路桥下空间、车辆段和停车场，除道路、铁路等通行需要外，应当实行全封闭管理，并按照规定设置封闭设施和警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74c873796ae2_22 : Rule :=
  ⟨"轨道交通地面线路、高架线路桥下空间、车辆段和停车场，除道路、铁路等通行需要外，", "本分句依上下文确定的适用主体", "", "实行全封闭管理，并按照规定设置封闭设施和警示标志", .duty⟩
theorem rule_74c873796ae2_22 (e : Evidence) :
    review check_74c873796ae2_22 e = outcome check_74c873796ae2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_74c873796ae2_22.context = .yes ∧ e.party check_74c873796ae2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74c873796ae2_22.action = .yes ∧ qualification check_74c873796ae2_22 e = .yes :=
  review_iff check_74c873796ae2_22 e
example : tests check_74c873796ae2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第二十二条（节选）　旅客应当持有效客票乘车，遵守社会公德和乘车秩序，讲究文明卫生；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80728dd05c7f_22 : Rule :=
  ⟨"旅客", "本分句依上下文确定的适用主体", "", "持有效客票乘车，遵守社会公德和乘车秩序，讲究文明卫生", .duty⟩
theorem rule_80728dd05c7f_22 (e : Evidence) :
    review check_80728dd05c7f_22 e = outcome check_80728dd05c7f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_80728dd05c7f_22.context = .yes ∧ e.party check_80728dd05c7f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80728dd05c7f_22.action = .yes ∧ qualification check_80728dd05c7f_22 e = .yes :=
  review_iff check_80728dd05c7f_22 e
example : tests check_80728dd05c7f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第二十二条（节选）　猎捕有重要生态、科学、社会价值的陆生野生动物和北京市重点保护野生动物的，应当依法取得区野生动物主管部门核发的狩猎证，并服从猎捕量限额管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57c160480a31_22 : Rule :=
  ⟨"猎捕有重要生态、科学、社会价值的陆生野生动物和北京市重点保护野生动物的，", "本分句依上下文确定的适用主体", "依法", "取得区野生动物主管部门核发的狩猎证，并服从猎捕量限额管理", .duty⟩
theorem rule_57c160480a31_22 (e : Evidence) :
    review check_57c160480a31_22 e = outcome check_57c160480a31_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_57c160480a31_22.context = .yes ∧ e.party check_57c160480a31_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57c160480a31_22.action = .yes ∧ qualification check_57c160480a31_22 e = .yes :=
  review_iff check_57c160480a31_22 e
example : tests check_57c160480a31_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第三十一条（节选）　科技、经济信息化、城市管理、交通、邮政管理、城市管理综合执法、海关、网信、电信管理等部门和机构应当按照职责分工依法对野生动物及其制品出售、购买、利用、运输、寄递等活动进行监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57c160480a31_31 : Rule :=
  ⟨"科技、经济信息化、城市管理、交通、邮政管理、城市管理综合执法、海关、网信、电信管理等部门和机构", "科技、经济信息化、城市管理、交通、邮政管理、城市管理综合执法、海关、网信、电信管理等部门和机构", "", "按照职责分工依法对野生动物及其制品出售、购买、利用、运输、寄递等活动进行监督管理", .duty⟩
theorem rule_57c160480a31_31 (e : Evidence) :
    review check_57c160480a31_31 e = outcome check_57c160480a31_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_57c160480a31_31.context = .yes ∧ e.party check_57c160480a31_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57c160480a31_31.action = .yes ∧ qualification check_57c160480a31_31 e = .yes :=
  review_iff check_57c160480a31_31 e
example : tests check_57c160480a31_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第十四条（节选）　在长城建设控制地带内进行建设工程，不得破坏长城的历史风貌和生态环境；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d89de885c8e2_14 : Rule :=
  ⟨"在长城建设控制地带内进行建设工程，", "本分句依上下文确定的适用主体", "", "破坏长城的历史风貌和生态环境", .ban⟩
theorem rule_d89de885c8e2_14 (e : Evidence) :
    review check_d89de885c8e2_14 e = outcome check_d89de885c8e2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d89de885c8e2_14.context = .yes ∧ e.party check_d89de885c8e2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d89de885c8e2_14.action = .yes ∧ qualification check_d89de885c8e2_14 e = .yes :=
  review_iff check_d89de885c8e2_14 e
example : tests check_d89de885c8e2_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三十七条（节选）　市卫生健康、交通、公安机关交通管理部门应当建立院前救护车信息共享机制，为院前救护车管理和通行提供保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07bdbb0617bb_37 : Rule :=
  ⟨"市卫生健康、交通、公安机关交通管理部门", "市卫生健康、交通、公安机关交通管理部门", "", "建立院前救护车信息共享机制，为院前救护车管理和通行提供保障", .duty⟩
theorem rule_07bdbb0617bb_37 (e : Evidence) :
    review check_07bdbb0617bb_37 e = outcome check_07bdbb0617bb_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_07bdbb0617bb_37.context = .yes ∧ e.party check_07bdbb0617bb_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07bdbb0617bb_37.action = .yes ∧ qualification check_07bdbb0617bb_37 e = .yes :=
  review_iff check_07bdbb0617bb_37 e
example : tests check_07bdbb0617bb_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五条（节选）　用人单位与职工签订的劳动合同中约定的劳动条件和劳动报酬等标准，不得低于集体合同的规定。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c4a53bd9021_5 : Rule :=
  ⟨"用人单位与职工签订的劳动合同中约定的劳动条件和劳动报酬等标准，", "本分句依上下文确定的适用主体", "", "低于集体合同的规定", .ban⟩
theorem rule_6c4a53bd9021_5 (e : Evidence) :
    review check_6c4a53bd9021_5 e = outcome check_6c4a53bd9021_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c4a53bd9021_5.context = .yes ∧ e.party check_6c4a53bd9021_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c4a53bd9021_5.action = .yes ∧ qualification check_6c4a53bd9021_5 e = .yes :=
  review_iff check_6c4a53bd9021_5 e
example : tests check_6c4a53bd9021_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第四条（节选）　本市非机动车相关行业协会应当依据章程加强行业自律管理，组织会员制定并遵守行业自律公约，引导、协调、监督会员依法从事生产经营活动，维护公平竞争的市场秩序；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b6d4c5db074_4 : Rule :=
  ⟨"本市非机动车相关行业协会", "本市非机动车相关行业协会", "", "依据章程加强行业自律管理，组织会员制定并遵守行业自律公约，引导、协调、监督会员依法从事生产经营活动，维护公平竞争的市场秩序", .duty⟩
theorem rule_3b6d4c5db074_4 (e : Evidence) :
    review check_3b6d4c5db074_4 e = outcome check_3b6d4c5db074_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b6d4c5db074_4.context = .yes ∧ e.party check_3b6d4c5db074_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b6d4c5db074_4.action = .yes ∧ qualification check_3b6d4c5db074_4 e = .yes :=
  review_iff check_3b6d4c5db074_4 e
example : tests check_3b6d4c5db074_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第十三条（节选）　在本市销售电动自行车、电动自行车电池的生产者应当为有关部门开展电动自行车、电动自行车电池安全管理活动依法提供技术支持与协助，共享相关安全监测信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b6d4c5db074_13 : Rule :=
  ⟨"在本市销售电动自行车、电动自行车电池的生产者", "本分句依上下文确定的适用主体", "", "为有关部门开展电动自行车、电动自行车电池安全管理活动依法提供技术支持与协助，共享相关安全监测信息", .duty⟩
theorem rule_3b6d4c5db074_13 (e : Evidence) :
    review check_3b6d4c5db074_13 e = outcome check_3b6d4c5db074_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b6d4c5db074_13.context = .yes ∧ e.party check_3b6d4c5db074_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b6d4c5db074_13.action = .yes ∧ qualification check_3b6d4c5db074_13 e = .yes :=
  review_iff check_3b6d4c5db074_13 e
example : tests check_3b6d4c5db074_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十三条（节选）　市、区文化和旅游主管部门应当综合运用图片、文字、录音、录像、数字化多媒体等形式，建立规范化的非物质文化遗产档案及相关数据库。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5d83e6244aa_13 : Rule :=
  ⟨"市、区文化和旅游主管部门", "市、区文化和旅游主管部门", "", "综合运用图片、文字、录音、录像、数字化多媒体等形式，建立规范化的非物质文化遗产档案及相关数据库", .duty⟩
theorem rule_b5d83e6244aa_13 (e : Evidence) :
    review check_b5d83e6244aa_13 e = outcome check_b5d83e6244aa_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5d83e6244aa_13.context = .yes ∧ e.party check_b5d83e6244aa_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5d83e6244aa_13.action = .yes ∧ qualification check_b5d83e6244aa_13 e = .yes :=
  review_iff check_b5d83e6244aa_13 e
example : tests check_b5d83e6244aa_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
