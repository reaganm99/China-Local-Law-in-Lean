import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第二十四条（节选）　市人民代表大会常务委员会制定、修改和废止除应当由市人民代表大会制定的地方性法规以外的地方性法规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18200e5f990_24 : Rule :=
  ⟨"市人民代表大会常务委员会制定、修改和废止除", "本分句依上下文确定的适用主体", "", "由市人民代表大会制定的地方性法规以外的地方性法规", .duty⟩
theorem rule_e18200e5f990_24 (e : Evidence) :
    review check_e18200e5f990_24 e = outcome check_e18200e5f990_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18200e5f990_24.context = .yes ∧ e.party check_e18200e5f990_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18200e5f990_24.action = .yes ∧ qualification check_e18200e5f990_24 e = .yes :=
  review_iff check_e18200e5f990_24 e
example : tests check_e18200e5f990_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十四条（节选）　随时可能发生安全事故的房屋，房屋所有权人或者使用人应当立即排除隐患或者立即采取相应的防护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b4bde82e44b_34 : Rule :=
  ⟨"随时可能发生安全事故的房屋，房屋所有权人或者使用人", "本分句依上下文确定的适用主体", "立即", "排除隐患或者立即采取相应的防护措施", .duty⟩
theorem rule_2b4bde82e44b_34 (e : Evidence) :
    review check_2b4bde82e44b_34 e = outcome check_2b4bde82e44b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4bde82e44b_34.context = .yes ∧ e.party check_2b4bde82e44b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4bde82e44b_34.action = .yes ∧ qualification check_2b4bde82e44b_34 e = .yes :=
  review_iff check_2b4bde82e44b_34 e
example : tests check_2b4bde82e44b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第十七条（节选）　土地使用权的出让金标准和底价，不得低于市、县级人民政府定期公布的基准地价。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7efacf4f037_17 : Rule :=
  ⟨"土地使用权的出让金标准和底价，", "本分句依上下文确定的适用主体", "", "低于市、县级人民政府定期公布的基准地价", .ban⟩
theorem rule_a7efacf4f037_17 (e : Evidence) :
    review check_a7efacf4f037_17 e = outcome check_a7efacf4f037_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7efacf4f037_17.context = .yes ∧ e.party check_a7efacf4f037_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7efacf4f037_17.action = .yes ∧ qualification check_a7efacf4f037_17 e = .yes :=
  review_iff check_a7efacf4f037_17 e
example : tests check_a7efacf4f037_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第九条（节选）　医院及医护人员应当弘扬医德医风，提供适当且优质的医疗服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_043e2d3e4340_9 : Rule :=
  ⟨"医院及医护人员", "医院及医护人员", "", "弘扬医德医风，提供适当且优质的医疗服务", .duty⟩
theorem rule_043e2d3e4340_9 (e : Evidence) :
    review check_043e2d3e4340_9 e = outcome check_043e2d3e4340_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_043e2d3e4340_9.context = .yes ∧ e.party check_043e2d3e4340_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_043e2d3e4340_9.action = .yes ∧ qualification check_043e2d3e4340_9 e = .yes :=
  review_iff check_043e2d3e4340_9 e
example : tests check_043e2d3e4340_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第十六条（节选）　市、县级综合档案馆应当对本行政区域内的名人名家、名胜古迹及各级各类文化遗产等具有地方特色、民族特色的珍贵档案资料，及时开展接收、征集、抢救、保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b19f1ba95a1e_16 : Rule :=
  ⟨"市、县级综合档案馆", "本分句依上下文确定的适用主体", "", "对本行政区域内的名人名家、名胜古迹及各级各类文化遗产等具有地方特色、民族特色的珍贵档案资料，及时开展接收、征集、抢救、保护工作", .duty⟩
theorem rule_b19f1ba95a1e_16 (e : Evidence) :
    review check_b19f1ba95a1e_16 e = outcome check_b19f1ba95a1e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b19f1ba95a1e_16.context = .yes ∧ e.party check_b19f1ba95a1e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b19f1ba95a1e_16.action = .yes ∧ qualification check_b19f1ba95a1e_16 e = .yes :=
  review_iff check_b19f1ba95a1e_16 e
example : tests check_b19f1ba95a1e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第十条（节选）　气象灾害防御系统建设规划和气象灾害防御重要设施装备建设计划的调整、修改，必须报原批准机关批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc61d3ffe012_10 : Rule :=
  ⟨"气象灾害防御系统建设规划和气象灾害防御重要设施装备建设计划的调整、修改，", "本分句依上下文确定的适用主体", "", "报原批准机关批准", .duty⟩
theorem rule_bc61d3ffe012_10 (e : Evidence) :
    review check_bc61d3ffe012_10 e = outcome check_bc61d3ffe012_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc61d3ffe012_10.context = .yes ∧ e.party check_bc61d3ffe012_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc61d3ffe012_10.action = .yes ∧ qualification check_bc61d3ffe012_10 e = .yes :=
  review_iff check_bc61d3ffe012_10 e
example : tests check_bc61d3ffe012_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十一条（节选）　根据堤防的重要程度、堤基土质条件等，河道主管部门报经本级人民政府批准，可以在河道管理范围的相连地域划定堤防安全保护区。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1730cf77969b_21 : Rule :=
  ⟨"根据堤防的重要程度、堤基土质条件等，河道主管部门报经本级人民政府批准，", "本分句依上下文确定的适用主体", "", "在河道管理范围的相连地域划定堤防安全保护区", .choice⟩
theorem rule_1730cf77969b_21 (e : Evidence) :
    review check_1730cf77969b_21 e = outcome check_1730cf77969b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1730cf77969b_21.context = .yes ∧ e.party check_1730cf77969b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1730cf77969b_21.action = .yes ∧ qualification check_1730cf77969b_21 e = .yes :=
  review_iff check_1730cf77969b_21 e
example : tests check_1730cf77969b_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第九条（节选）　集贸市场清真食品与食用清真食品的民族忌食食品摊位应分开设置，双方的生产经营人员不得混岗。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fb00f18dead6_9 : Rule :=
  ⟨"集贸市场清真食品与食用清真食品的民族忌食食品摊位应分开设置", "双方的生产经营人员", "", "混岗", .ban⟩
theorem rule_fb00f18dead6_9 (e : Evidence) :
    review check_fb00f18dead6_9 e = outcome check_fb00f18dead6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb00f18dead6_9.context = .yes ∧ e.party check_fb00f18dead6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb00f18dead6_9.action = .yes ∧ qualification check_fb00f18dead6_9 e = .yes :=
  review_iff check_fb00f18dead6_9 e
example : tests check_fb00f18dead6_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第二十七条（节选）　市、县（市）区卫生健康行政部门应当组织疾病预防控制机构定期开展病媒生物种群分布、密度和抗药性监测，建立病媒生物监测网络，定期开展风险评估和控制效果评价，科学制定防治方案，并及时将监测评估结果报告当地爱卫会。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_331f7a43daa4_27 : Rule :=
  ⟨"市、县（市）区卫生健康行政部门", "市、县（市）区卫生健康行政部门", "", "组织疾病预防控制机构定期开展病媒生物种群分布、密度和抗药性监测，建立病媒生物监测网络，定期开展风险评估和控制效果评价，科学制定防治方案，并及时将监测评估结果报告当地爱卫会", .duty⟩
theorem rule_331f7a43daa4_27 (e : Evidence) :
    review check_331f7a43daa4_27 e = outcome check_331f7a43daa4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_331f7a43daa4_27.context = .yes ∧ e.party check_331f7a43daa4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_331f7a43daa4_27.action = .yes ∧ qualification check_331f7a43daa4_27 e = .yes :=
  review_iff check_331f7a43daa4_27 e
example : tests check_331f7a43daa4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第二十八条（节选）　居民应当做好住宅内的病媒生物预防控制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_331f7a43daa4_28 : Rule :=
  ⟨"居民", "居民", "", "做好住宅内的病媒生物预防控制", .duty⟩
theorem rule_331f7a43daa4_28 (e : Evidence) :
    review check_331f7a43daa4_28 e = outcome check_331f7a43daa4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_331f7a43daa4_28.context = .yes ∧ e.party check_331f7a43daa4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_331f7a43daa4_28.action = .yes ∧ qualification check_331f7a43daa4_28 e = .yes :=
  review_iff check_331f7a43daa4_28 e
example : tests check_331f7a43daa4_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第三十一条（节选）　在本市行政区域从事病媒生物预防控制服务的机构应当按照规定备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_331f7a43daa4_31 : Rule :=
  ⟨"在本市行政区域从事病媒生物预防控制服务的机构", "在本市行政区域从事病媒生物预防控制服务的机构", "", "按照规定备案", .duty⟩
theorem rule_331f7a43daa4_31 (e : Evidence) :
    review check_331f7a43daa4_31 e = outcome check_331f7a43daa4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_331f7a43daa4_31.context = .yes ∧ e.party check_331f7a43daa4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_331f7a43daa4_31.action = .yes ∧ qualification check_331f7a43daa4_31 e = .yes :=
  review_iff check_331f7a43daa4_31 e
example : tests check_331f7a43daa4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十条（节选）　高新技术产业开发区和经济技术开发区是实施科学技术成果转化、发展高新技术产业的重要基地，应当在发展高新技术产业、改造传统产业中起到辐射带动作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86bf61c1e355_20 : Rule :=
  ⟨"高新技术产业开发区和经济技术开发区是实施科学技术成果转化、发展高新技术产业的重要基地，", "本分句依上下文确定的适用主体", "", "在发展高新技术产业、改造传统产业中起到辐射带动作用", .duty⟩
theorem rule_86bf61c1e355_20 (e : Evidence) :
    review check_86bf61c1e355_20 e = outcome check_86bf61c1e355_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_86bf61c1e355_20.context = .yes ∧ e.party check_86bf61c1e355_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86bf61c1e355_20.action = .yes ∧ qualification check_86bf61c1e355_20 e = .yes :=
  review_iff check_86bf61c1e355_20 e
example : tests check_86bf61c1e355_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第九条（节选）　划定后的防洪工程设施管理范围，应按有关法律、法规规定确权、登记和发证，由防洪工程管理单位统一管理、使用，任何单位和个人不得侵占。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79a6d7b4b86b_9 : Rule :=
  ⟨"划定后的防洪工程设施管理范围，应按有关法律、法规规定确权、登记和发证，由防洪工程管理单位统一管理、使用", "任何单位和个人", "", "侵占", .ban⟩
theorem rule_79a6d7b4b86b_9 (e : Evidence) :
    review check_79a6d7b4b86b_9 e = outcome check_79a6d7b4b86b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_79a6d7b4b86b_9.context = .yes ∧ e.party check_79a6d7b4b86b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79a6d7b4b86b_9.action = .yes ∧ qualification check_79a6d7b4b86b_9 e = .yes :=
  review_iff check_79a6d7b4b86b_9 e
example : tests check_79a6d7b4b86b_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第七条（节选）　从事高危体育经营活动的经营者，必须配备取得相应资格的救护人员和救护设施，并为项目参与者办理人身意外伤害保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d67817f844a9_7 : Rule :=
  ⟨"从事高危体育经营活动的经营者，", "本分句依上下文确定的适用主体", "", "配备取得相应资格的救护人员和救护设施，并为项目参与者办理人身意外伤害保险", .duty⟩
theorem rule_d67817f844a9_7 (e : Evidence) :
    review check_d67817f844a9_7 e = outcome check_d67817f844a9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d67817f844a9_7.context = .yes ∧ e.party check_d67817f844a9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d67817f844a9_7.action = .yes ∧ qualification check_d67817f844a9_7 e = .yes :=
  review_iff check_d67817f844a9_7 e
example : tests check_d67817f844a9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
