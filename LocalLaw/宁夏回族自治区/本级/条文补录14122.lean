import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十条（节选）　销售限制使用的农业投入品，销售者应当向购买者提供关于该产品用法、用量、使用范围等注意事项的书面说明，并进行使用限制提示。
适用语境与履行义务
-/
def check_06422e514f3a_20 : Rule :=
  ⟨"销售限制使用的农业投入品", "销售者", "", "向购买者提供关于该产品用法、用量、使用范围等注意事项的书面说明，并进行使用限制提示", .duty⟩
theorem rule_06422e514f3a_20 (e : Evidence) :
    review check_06422e514f3a_20 e = outcome check_06422e514f3a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_20.context = .yes ∧ e.party check_06422e514f3a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_20.action = .yes ∧ qualification check_06422e514f3a_20 e = .yes :=
  review_iff check_06422e514f3a_20 e
example : tests check_06422e514f3a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十三条（节选）　县级以上人民政府应当建立农产品质量安全信息发布制度，统一发布农产品质量安全监测信息、事件信息和监督管理信息。
适用语境与履行义务
-/
def check_06422e514f3a_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立农产品质量安全信息发布制度，统一发布农产品质量安全监测信息、事件信息和监督管理信息", .duty⟩
theorem rule_06422e514f3a_33 (e : Evidence) :
    review check_06422e514f3a_33 e = outcome check_06422e514f3a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_33.context = .yes ∧ e.party check_06422e514f3a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_33.action = .yes ∧ qualification check_06422e514f3a_33 e = .yes :=
  review_iff check_06422e514f3a_33 e
example : tests check_06422e514f3a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十七条（节选）　农产品生产记录和农业投入品销售记录应当保存二年。
适用语境与履行义务
-/
def check_06422e514f3a_37 : Rule :=
  ⟨"农产品生产记录和农业投入品销售记录", "农产品生产记录和农业投入品销售记录", "", "保存二年", .duty⟩
theorem rule_06422e514f3a_37 (e : Evidence) :
    review check_06422e514f3a_37 e = outcome check_06422e514f3a_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_37.context = .yes ∧ e.party check_06422e514f3a_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_37.action = .yes ∧ qualification check_06422e514f3a_37 e = .yes :=
  review_iff check_06422e514f3a_37 e
example : tests check_06422e514f3a_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第六条（节选）　联动监督可以邀请在宁全国人大代表和自治区、设区的市、县级、乡镇人民代表大会代表共同参与。
适用语境与选择办理
-/
def check_b4591d5a5cb1_6 : Rule :=
  ⟨"联动监督", "联动监督", "", "邀请在宁全国人大代表和自治区、设区的市、县级、乡镇人民代表大会代表共同参与", .choice⟩
theorem rule_b4591d5a5cb1_6 (e : Evidence) :
    review check_b4591d5a5cb1_6 e = outcome check_b4591d5a5cb1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_6.context = .yes ∧ e.party check_b4591d5a5cb1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_6.action = .yes ∧ qualification check_b4591d5a5cb1_6 e = .yes :=
  review_iff check_b4591d5a5cb1_6 e
example : tests check_b4591d5a5cb1_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十条（节选）　年度监督工作计划应当明确监督议题、监督形式、重点内容、承办机构、实施时间等内容。
适用语境与履行义务
-/
def check_b4591d5a5cb1_10 : Rule :=
  ⟨"年度监督工作计划", "年度监督工作计划", "", "明确监督议题、监督形式、重点内容、承办机构、实施时间等内容", .duty⟩
theorem rule_b4591d5a5cb1_10 (e : Evidence) :
    review check_b4591d5a5cb1_10 e = outcome check_b4591d5a5cb1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_10.context = .yes ∧ e.party check_b4591d5a5cb1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_10.action = .yes ∧ qualification check_b4591d5a5cb1_10 e = .yes :=
  review_iff check_b4591d5a5cb1_10 e
example : tests check_b4591d5a5cb1_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第二十三条（节选）　必要时，主任会议可以决定将有关报告提请常务委员会审议。
适用语境与选择办理
-/
def check_b4591d5a5cb1_23 : Rule :=
  ⟨"必要时", "主任会议", "", "决定将有关报告提请常务委员会审议", .choice⟩
theorem rule_b4591d5a5cb1_23 (e : Evidence) :
    review check_b4591d5a5cb1_23 e = outcome check_b4591d5a5cb1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_23.context = .yes ∧ e.party check_b4591d5a5cb1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_23.action = .yes ∧ qualification check_b4591d5a5cb1_23 e = .yes :=
  review_iff check_b4591d5a5cb1_23 e
example : tests check_b4591d5a5cb1_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十四条（节选）　执法检查前，本级人民代表大会有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
适用语境与选择办理
-/
def check_b4591d5a5cb1_34 : Rule :=
  ⟨"执法检查前", "本级人民代表大会有关专门委员会或者常务委员会有关工作机构", "", "对重点问题开展专题调查研究", .choice⟩
theorem rule_b4591d5a5cb1_34 (e : Evidence) :
    review check_b4591d5a5cb1_34 e = outcome check_b4591d5a5cb1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_34.context = .yes ∧ e.party check_b4591d5a5cb1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_34.action = .yes ∧ qualification check_b4591d5a5cb1_34 e = .yes :=
  review_iff check_b4591d5a5cb1_34 e
example : tests check_b4591d5a5cb1_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十七条（节选）　执法检查开展前，执法检查组可以听取本级人民政府、监察委员会、人民法院或者人民检察院有关部门关于法律法规实施情况的汇报，开展集中培训。
适用语境与选择办理
-/
def check_b4591d5a5cb1_37 : Rule :=
  ⟨"执法检查开展前", "执法检查组", "", "听取本级人民政府、监察委员会、人民法院或者人民检察院有关部门关于法律法规实施情况的汇报，开展集中培训", .choice⟩
theorem rule_b4591d5a5cb1_37 (e : Evidence) :
    review check_b4591d5a5cb1_37 e = outcome check_b4591d5a5cb1_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_37.context = .yes ∧ e.party check_b4591d5a5cb1_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_37.action = .yes ∧ qualification check_b4591d5a5cb1_37 e = .yes :=
  review_iff check_b4591d5a5cb1_37 e
example : tests check_b4591d5a5cb1_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三十八条（节选）　执法检查可以采取座谈会、实地检查、第三方评估、问卷调查、或者抽查等形式，深入了解情况，广泛听取意见。
适用语境与选择办理
-/
def check_b4591d5a5cb1_38 : Rule :=
  ⟨"执法检查", "执法检查", "", "采取座谈会、实地检查、第三方评估、问卷调查、或者抽查等形式，深入了解情况，广泛听取意见", .choice⟩
theorem rule_b4591d5a5cb1_38 (e : Evidence) :
    review check_b4591d5a5cb1_38 e = outcome check_b4591d5a5cb1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_38.context = .yes ∧ e.party check_b4591d5a5cb1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_38.action = .yes ∧ qualification check_b4591d5a5cb1_38 e = .yes :=
  review_iff check_b4591d5a5cb1_38 e
example : tests check_b4591d5a5cb1_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十条（节选）　常务委员会听取执法检查报告时，应当由执法检查组组长或者副组长作报告。
适用语境与履行义务
-/
def check_b4591d5a5cb1_40 : Rule :=
  ⟨"常务委员会听取执法检查报告时", "常务委员会听取执法检查报告时", "", "由执法检查组组长或者副组长作报告", .duty⟩
theorem rule_b4591d5a5cb1_40 (e : Evidence) :
    review check_b4591d5a5cb1_40 e = outcome check_b4591d5a5cb1_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_40.context = .yes ∧ e.party check_b4591d5a5cb1_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_40.action = .yes ∧ qualification check_b4591d5a5cb1_40 e = .yes :=
  review_iff check_b4591d5a5cb1_40 e
example : tests check_b4591d5a5cb1_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十三条（节选）　常务委员会会议审议议案和有关报告时，本级人民政府、监察委员会、人民法院或者人民检察院的负责人应当到会，听取意见，回答询问。
适用语境与履行义务
-/
def check_b4591d5a5cb1_43 : Rule :=
  ⟨"常务委员会会议审议议案和有关报告时", "本级人民政府、监察委员会、人民法院或者人民检察院的负责人", "", "到会，听取意见，回答询问", .duty⟩
theorem rule_b4591d5a5cb1_43 (e : Evidence) :
    review check_b4591d5a5cb1_43 e = outcome check_b4591d5a5cb1_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_43.context = .yes ∧ e.party check_b4591d5a5cb1_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_43.action = .yes ∧ qualification check_b4591d5a5cb1_43 e = .yes :=
  review_iff check_b4591d5a5cb1_43 e
example : tests check_b4591d5a5cb1_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十九条（节选）　审议意见应当全面、准确反映常务委员会组成人员的意见。
适用语境与履行义务
-/
def check_b4591d5a5cb1_49 : Rule :=
  ⟨"审议意见", "审议意见", "", "全面、准确反映常务委员会组成人员的意见", .duty⟩
theorem rule_b4591d5a5cb1_49 (e : Evidence) :
    review check_b4591d5a5cb1_49 e = outcome check_b4591d5a5cb1_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_49.context = .yes ∧ e.party check_b4591d5a5cb1_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_49.action = .yes ∧ qualification check_b4591d5a5cb1_49 e = .yes :=
  review_iff check_b4591d5a5cb1_49 e
example : tests check_b4591d5a5cb1_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五十五条（节选）　常务委员会举行会议时，可以邀请公民旁听。
适用语境与选择办理
-/
def check_b4591d5a5cb1_55 : Rule :=
  ⟨"常务委员会举行会议时", "常务委员会举行会议时", "", "邀请公民旁听", .choice⟩
theorem rule_b4591d5a5cb1_55 (e : Evidence) :
    review check_b4591d5a5cb1_55 e = outcome check_b4591d5a5cb1_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_55.context = .yes ∧ e.party check_b4591d5a5cb1_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_55.action = .yes ∧ qualification check_b4591d5a5cb1_55 e = .yes :=
  review_iff check_b4591d5a5cb1_55 e
example : tests check_b4591d5a5cb1_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第九条（节选）　居民委员会及其成员应当遵守宪法、法律、法规，遵守党和国家的政策，遵守并组织实施居民自治章程、居民公约，执行居民会议、居民代表会议的决定、决议，办事公道，廉洁奉公，热心为居民服务，接受居民监督。
适用语境与履行义务
-/
def check_db5c74670888_9 : Rule :=
  ⟨"居民委员会及其成员", "居民委员会及其成员", "", "遵守宪法、法律、法规，遵守党和国家的政策，遵守并组织实施居民自治章程、居民公约，执行居民会议、居民代表会议的决定、决议，办事公道，廉洁奉公，热心为居民服务，接受居民监督", .duty⟩
theorem rule_db5c74670888_9 (e : Evidence) :
    review check_db5c74670888_9 e = outcome check_db5c74670888_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_db5c74670888_9.context = .yes ∧ e.party check_db5c74670888_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db5c74670888_9.action = .yes ∧ qualification check_db5c74670888_9 e = .yes :=
  review_iff check_db5c74670888_9 e
example : tests check_db5c74670888_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二十一条（节选）　社区应当建立居务监督委员会。
适用语境与履行义务
-/
def check_db5c74670888_21 : Rule :=
  ⟨"社区", "社区", "", "建立居务监督委员会", .duty⟩
theorem rule_db5c74670888_21 (e : Evidence) :
    review check_db5c74670888_21 e = outcome check_db5c74670888_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_db5c74670888_21.context = .yes ∧ e.party check_db5c74670888_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db5c74670888_21.action = .yes ∧ qualification check_db5c74670888_21 e = .yes :=
  review_iff check_db5c74670888_21 e
example : tests check_db5c74670888_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第三条（节选）　任何组织和个人不得对参加和组织工会的职工打击报复。
适用语境与禁止行为
-/
def check_14a8966173ab_3 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "对参加和组织工会的职工打击报复", .ban⟩
theorem rule_14a8966173ab_3 (e : Evidence) :
    review check_14a8966173ab_3 e = outcome check_14a8966173ab_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_14a8966173ab_3.context = .yes ∧ e.party check_14a8966173ab_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14a8966173ab_3.action = .yes ∧ qualification check_14a8966173ab_3 e = .yes :=
  review_iff check_14a8966173ab_3 e
example : tests check_14a8966173ab_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十二条（节选）　工会有权对用人单位侵犯职工合法权益的问题进行调查。
适用语境与行使权利
-/
def check_14a8966173ab_22 : Rule :=
  ⟨"工会", "工会", "", "对用人单位侵犯职工合法权益的问题进行调查", .right⟩
theorem rule_14a8966173ab_22 (e : Evidence) :
    review check_14a8966173ab_22 e = outcome check_14a8966173ab_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_14a8966173ab_22.context = .yes ∧ e.party check_14a8966173ab_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14a8966173ab_22.action = .yes ∧ qualification check_14a8966173ab_22 e = .yes :=
  review_iff check_14a8966173ab_22 e
example : tests check_14a8966173ab_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门研究制定劳动就业、工资、劳动安全卫生、社会保险等涉及职工切身利益的政策、措施时，应当吸收本级工会参加，听取工会意见。
适用语境与履行义务
-/
def check_14a8966173ab_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门研究制定劳动就业、工资、劳动安全卫生、社会保险等涉及职工切身利益的政策、措施时", "县级以上人民政府及其有关部门研究制定劳动就业、工资、劳动安全卫生、社会保险等涉及职工切身利益的政策、措施时", "", "吸收本级工会参加，听取工会意见", .duty⟩
theorem rule_14a8966173ab_29 (e : Evidence) :
    review check_14a8966173ab_29 e = outcome check_14a8966173ab_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_14a8966173ab_29.context = .yes ∧ e.party check_14a8966173ab_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14a8966173ab_29.action = .yes ∧ qualification check_14a8966173ab_29 e = .yes :=
  review_iff check_14a8966173ab_29 e
example : tests check_14a8966173ab_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第七条（节选）　自治区人民代表大会和归侨、侨眷人数较多的市、县（区）人民代表大会应当有适当名额的归侨或者侨眷代表。
适用语境与履行义务
-/
def check_a65552261a7d_7 : Rule :=
  ⟨"自治区人民代表大会和归侨、侨眷人数较多的市、县（区）人民代表大会", "自治区人民代表大会和归侨、侨眷人数较多的市、县（区）人民代表大会", "", "有适当名额的归侨或者侨眷代表", .duty⟩
theorem rule_a65552261a7d_7 (e : Evidence) :
    review check_a65552261a7d_7 e = outcome check_a65552261a7d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_7.context = .yes ∧ e.party check_a65552261a7d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_7.action = .yes ∧ qualification check_a65552261a7d_7 e = .yes :=
  review_iff check_a65552261a7d_7 e
example : tests check_a65552261a7d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第八条（节选）　各级人民政府及其教育行政部门和其他学校主管部门应当在每年的教育经费中保证校长和教师培训专项经费。
适用语境与履行义务
-/
def check_0b1039559448_8 : Rule :=
  ⟨"各级人民政府及其教育行政部门和其他学校主管部门", "各级人民政府及其教育行政部门和其他学校主管部门", "", "在每年的教育经费中保证校长和教师培训专项经费", .duty⟩
theorem rule_0b1039559448_8 (e : Evidence) :
    review check_0b1039559448_8 e = outcome check_0b1039559448_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b1039559448_8.context = .yes ∧ e.party check_0b1039559448_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b1039559448_8.action = .yes ∧ qualification check_0b1039559448_8 e = .yes :=
  review_iff check_0b1039559448_8 e
example : tests check_0b1039559448_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第十八条（节选）　进行大型基本建设工程，建设单位应当事先报请自治区文物行政主管部门在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
适用语境与履行义务
-/
def check_c16c85cf3155_18 : Rule :=
  ⟨"进行大型基本建设工程", "建设单位", "", "事先报请自治区文物行政主管部门在工程范围内有可能埋藏文物的地方进行考古调查、勘探", .duty⟩
theorem rule_c16c85cf3155_18 (e : Evidence) :
    review check_c16c85cf3155_18 e = outcome check_c16c85cf3155_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16c85cf3155_18.context = .yes ∧ e.party check_c16c85cf3155_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16c85cf3155_18.action = .yes ∧ qualification check_c16c85cf3155_18 e = .yes :=
  review_iff check_c16c85cf3155_18 e
example : tests check_c16c85cf3155_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十四条（节选）　自治区文物行政主管部门应当组织文物专家对文物收藏单位收藏的文物进行鉴定。
适用语境与履行义务
-/
def check_c16c85cf3155_24 : Rule :=
  ⟨"自治区文物行政主管部门", "自治区文物行政主管部门", "", "组织文物专家对文物收藏单位收藏的文物进行鉴定", .duty⟩
theorem rule_c16c85cf3155_24 (e : Evidence) :
    review check_c16c85cf3155_24 e = outcome check_c16c85cf3155_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16c85cf3155_24.context = .yes ∧ e.party check_c16c85cf3155_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16c85cf3155_24.action = .yes ∧ qualification check_c16c85cf3155_24 e = .yes :=
  review_iff check_c16c85cf3155_24 e
example : tests check_c16c85cf3155_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第九条（节选）　对实施欺凌的未成年学生，学校应当根据欺凌行为的性质和程度依法加强管教，并对其父母或者其他监护人提出加强管教的要求。
适用语境与履行义务
-/
def check_8c3e7e9b926d_9 : Rule :=
  ⟨"对实施欺凌的未成年学生", "学校", "", "根据欺凌行为的性质和程度依法加强管教，并对其父母或者其他监护人提出加强管教的要求", .duty⟩
theorem rule_8c3e7e9b926d_9 (e : Evidence) :
    review check_8c3e7e9b926d_9 e = outcome check_8c3e7e9b926d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_9.context = .yes ∧ e.party check_8c3e7e9b926d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_9.action = .yes ∧ qualification check_8c3e7e9b926d_9 e = .yes :=
  review_iff check_8c3e7e9b926d_9 e
example : tests check_8c3e7e9b926d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十三条（节选）　县级以上人民政府教育行政部门可以将性教育和防范性侵害、性骚扰教育纳入对学校、幼儿园的考核体系。
适用语境与选择办理
-/
def check_8c3e7e9b926d_13 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "县级以上人民政府教育行政部门", "", "将性教育和防范性侵害、性骚扰教育纳入对学校、幼儿园的考核体系", .choice⟩
theorem rule_8c3e7e9b926d_13 (e : Evidence) :
    review check_8c3e7e9b926d_13 e = outcome check_8c3e7e9b926d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_13.context = .yes ∧ e.party check_8c3e7e9b926d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_13.action = .yes ∧ qualification check_8c3e7e9b926d_13 e = .yes :=
  review_iff check_8c3e7e9b926d_13 e
example : tests check_8c3e7e9b926d_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二十二条（节选）　县级以上人民政府应当依托12345政务服务热线、12355青少年服务台、12338妇女维权公益服务热线、12356心理援助热线等受理、转介涉及未成年人合法权益的诉求，收集意见、建议，为未成年人提供心理咨询、法律咨询、自护教育等服务。
适用语境与履行义务
-/
def check_8c3e7e9b926d_22 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "依托12345政务服务热线、12355青少年服务台、12338妇女维权公益服务热线、12356心理援助热线等受理、转介涉及未成年人合法权益的诉求，收集意见、建议，为未成年人提供心理咨询、法律咨询、自护教育等服务", .duty⟩
theorem rule_8c3e7e9b926d_22 (e : Evidence) :
    review check_8c3e7e9b926d_22 e = outcome check_8c3e7e9b926d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_22.context = .yes ∧ e.party check_8c3e7e9b926d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_22.action = .yes ∧ qualification check_8c3e7e9b926d_22 e = .yes :=
  review_iff check_8c3e7e9b926d_22 e
example : tests check_8c3e7e9b926d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第九条（节选）　村民小组组长应当在村民委员会换届选举后五日内，依法推选产生。
适用语境与履行义务
-/
def check_9726ff218fbc_9 : Rule :=
  ⟨"村民小组组长", "村民小组组长", "", "在村民委员会换届选举后五日内，依法推选产生", .duty⟩
theorem rule_9726ff218fbc_9 (e : Evidence) :
    review check_9726ff218fbc_9 e = outcome check_9726ff218fbc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9726ff218fbc_9.context = .yes ∧ e.party check_9726ff218fbc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9726ff218fbc_9.action = .yes ∧ qualification check_9726ff218fbc_9 e = .yes :=
  review_iff check_9726ff218fbc_9 e
example : tests check_9726ff218fbc_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第十四条（节选）　村民委员会换届选举后的五日内，村民委员会应当组织村民推选村民代表。
适用语境与履行义务
-/
def check_9726ff218fbc_14 : Rule :=
  ⟨"村民委员会换届选举后的五日内", "村民委员会", "", "组织村民推选村民代表", .duty⟩
theorem rule_9726ff218fbc_14 (e : Evidence) :
    review check_9726ff218fbc_14 e = outcome check_9726ff218fbc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9726ff218fbc_14.context = .yes ∧ e.party check_9726ff218fbc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9726ff218fbc_14.action = .yes ∧ qualification check_9726ff218fbc_14 e = .yes :=
  review_iff check_9726ff218fbc_14 e
example : tests check_9726ff218fbc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十八条（节选）　村集体经济收入应当适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴。
适用语境与履行义务
-/
def check_9726ff218fbc_28 : Rule :=
  ⟨"村集体经济收入", "村集体经济收入", "", "适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴", .duty⟩
theorem rule_9726ff218fbc_28 (e : Evidence) :
    review check_9726ff218fbc_28 e = outcome check_9726ff218fbc_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9726ff218fbc_28.context = .yes ∧ e.party check_9726ff218fbc_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9726ff218fbc_28.action = .yes ∧ qualification check_9726ff218fbc_28 e = .yes :=
  review_iff check_9726ff218fbc_28 e
example : tests check_9726ff218fbc_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十九条（节选）　乡镇人民政府对村民委员会协助政府开展工作应当提供必要的经费和条件。
适用语境与履行义务
-/
def check_9726ff218fbc_29 : Rule :=
  ⟨"乡镇人民政府对村民委员会协助政府开展工作", "乡镇人民政府对村民委员会协助政府开展工作", "", "提供必要的经费和条件", .duty⟩
theorem rule_9726ff218fbc_29 (e : Evidence) :
    review check_9726ff218fbc_29 e = outcome check_9726ff218fbc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9726ff218fbc_29.context = .yes ∧ e.party check_9726ff218fbc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9726ff218fbc_29.action = .yes ∧ qualification check_9726ff218fbc_29 e = .yes :=
  review_iff check_9726ff218fbc_29 e
example : tests check_9726ff218fbc_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第九条（节选）　县级以上人民政府应当建立残疾儿童康复救助制度。
适用语境与履行义务
-/
def check_fba39083c630_9 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立残疾儿童康复救助制度", .duty⟩
theorem rule_fba39083c630_9 (e : Evidence) :
    review check_fba39083c630_9 e = outcome check_fba39083c630_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_9.context = .yes ∧ e.party check_fba39083c630_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_9.action = .yes ∧ qualification check_fba39083c630_9 e = .yes :=
  review_iff check_fba39083c630_9 e
example : tests check_fba39083c630_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十条（节选）　特殊教育学校，普通学校设置的残疾人特殊教育班，社会福利性单位，应当配备专职或者兼职康复工作人员，配置康复设施和器械，开展残疾人生理、心理康复训练。
适用语境与履行义务
-/
def check_fba39083c630_10 : Rule :=
  ⟨"特殊教育学校，普通学校设置的残疾人特殊教育班，社会福利性单位", "特殊教育学校，普通学校设置的残疾人特殊教育班，社会福利性单位", "", "配备专职或者兼职康复工作人员，配置康复设施和器械，开展残疾人生理、心理康复训练", .duty⟩
theorem rule_fba39083c630_10 (e : Evidence) :
    review check_fba39083c630_10 e = outcome check_fba39083c630_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_10.context = .yes ∧ e.party check_fba39083c630_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_10.action = .yes ∧ qualification check_fba39083c630_10 e = .yes :=
  review_iff check_fba39083c630_10 e
example : tests check_fba39083c630_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十条（节选）　县级以上人民政府安排的创业发展资金和就业专项资金应当优先照顾残疾人创业和就业。
适用语境与履行义务
-/
def check_fba39083c630_20 : Rule :=
  ⟨"县级以上人民政府安排的创业发展资金和就业专项资金", "县级以上人民政府安排的创业发展资金和就业专项资金", "", "优先照顾残疾人创业和就业", .duty⟩
theorem rule_fba39083c630_20 (e : Evidence) :
    review check_fba39083c630_20 e = outcome check_fba39083c630_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_20.context = .yes ∧ e.party check_fba39083c630_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_20.action = .yes ∧ qualification check_fba39083c630_20 e = .yes :=
  review_iff check_fba39083c630_20 e
example : tests check_fba39083c630_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十一条（节选）　创业园区、街区等创业基地应当优先为残疾人创业提供场地或者设施。
适用语境与履行义务
-/
def check_fba39083c630_21 : Rule :=
  ⟨"创业园区、街区等创业基地", "创业园区、街区等创业基地", "", "优先为残疾人创业提供场地或者设施", .duty⟩
theorem rule_fba39083c630_21 (e : Evidence) :
    review check_fba39083c630_21 e = outcome check_fba39083c630_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_21.context = .yes ∧ e.party check_fba39083c630_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_21.action = .yes ∧ qualification check_fba39083c630_21 e = .yes :=
  review_iff check_fba39083c630_21 e
example : tests check_fba39083c630_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十八条（节选）　社会各界应当鼓励、帮助残疾人进行文学、艺术、科学技术研究和创作，对残疾人创作的文艺作品或者研究成果的出版、发行给予帮助。
适用语境与履行义务
-/
def check_fba39083c630_28 : Rule :=
  ⟨"社会各界", "社会各界", "", "鼓励、帮助残疾人进行文学、艺术、科学技术研究和创作，对残疾人创作的文艺作品或者研究成果的出版、发行给予帮助", .duty⟩
theorem rule_fba39083c630_28 (e : Evidence) :
    review check_fba39083c630_28 e = outcome check_fba39083c630_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_28.context = .yes ∧ e.party check_fba39083c630_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_28.action = .yes ∧ qualification check_fba39083c630_28 e = .yes :=
  review_iff check_fba39083c630_28 e
example : tests check_fba39083c630_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十三条（节选）　盲人、重度肢体残疾人免费乘坐市内公共交通工具，其他残疾人可以持残疾人证半费乘坐市内公共交通工具。
适用语境与选择办理
-/
def check_fba39083c630_33 : Rule :=
  ⟨"盲人、重度肢体残疾人免费乘坐市内公共交通工具", "其他残疾人", "", "持残疾人证半费乘坐市内公共交通工具", .choice⟩
theorem rule_fba39083c630_33 (e : Evidence) :
    review check_fba39083c630_33 e = outcome check_fba39083c630_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_33.context = .yes ∧ e.party check_fba39083c630_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_33.action = .yes ∧ qualification check_fba39083c630_33 e = .yes :=
  review_iff check_fba39083c630_33 e
example : tests check_fba39083c630_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十七条（节选）　街道、社区应当依托乡村或社区服务设施、福利机构对重度肢体残疾、智力残疾、精神残疾和老年残疾人提供日间生活照料，康复养护、文化娱乐和辅助性劳动等服务。
适用语境与履行义务
-/
def check_fba39083c630_37 : Rule :=
  ⟨"街道、社区", "街道、社区", "", "依托乡村或社区服务设施、福利机构对重度肢体残疾、智力残疾、精神残疾和老年残疾人提供日间生活照料，康复养护、文化娱乐和辅助性劳动等服务", .duty⟩
theorem rule_fba39083c630_37 (e : Evidence) :
    review check_fba39083c630_37 e = outcome check_fba39083c630_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_37.context = .yes ∧ e.party check_fba39083c630_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_37.action = .yes ∧ qualification check_fba39083c630_37 e = .yes :=
  review_iff check_fba39083c630_37 e
example : tests check_fba39083c630_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十一条（节选）　在二十五度以上陡坡地种植经济林的，应当科学选择树种，合理确定规模，采取水土保持措施，防止造成水土流失。
适用语境与履行义务
-/
def check_3d1da0e2e8d2_11 : Rule :=
  ⟨"在二十五度以上陡坡地种植经济林的", "在二十五度以上陡坡地种植经济林的", "", "科学选择树种，合理确定规模，采取水土保持措施，防止造成水土流失", .duty⟩
theorem rule_3d1da0e2e8d2_11 (e : Evidence) :
    review check_3d1da0e2e8d2_11 e = outcome check_3d1da0e2e8d2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d1da0e2e8d2_11.context = .yes ∧ e.party check_3d1da0e2e8d2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d1da0e2e8d2_11.action = .yes ∧ qualification check_3d1da0e2e8d2_11 e = .yes :=
  review_iff check_3d1da0e2e8d2_11 e
example : tests check_3d1da0e2e8d2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十九条（节选）　对重点区域、重大生产建设项目水土流失动态，可以根据实际情况适时发布。
适用语境与选择办理
-/
def check_3d1da0e2e8d2_19 : Rule :=
  ⟨"对重点区域、重大生产建设项目水土流失动态", "对重点区域、重大生产建设项目水土流失动态", "", "根据实际情况适时发布", .choice⟩
theorem rule_3d1da0e2e8d2_19 (e : Evidence) :
    review check_3d1da0e2e8d2_19 e = outcome check_3d1da0e2e8d2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d1da0e2e8d2_19.context = .yes ∧ e.party check_3d1da0e2e8d2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d1da0e2e8d2_19.action = .yes ∧ qualification check_3d1da0e2e8d2_19 e = .yes :=
  review_iff check_3d1da0e2e8d2_19 e
example : tests check_3d1da0e2e8d2_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十一条（节选）　自治区人民政府水行政主管部门应当根据经济社会发展需要和水资源开发利用现状组织编制全区水资源综合规划，对开发、利用、节约、保护水资源和防治水害作出总体部署，报自治区人民政府批准后实施。
适用语境与履行义务
-/
def check_0422c44dafe8_11 : Rule :=
  ⟨"自治区人民政府水行政主管部门", "自治区人民政府水行政主管部门", "", "根据经济社会发展需要和水资源开发利用现状组织编制全区水资源综合规划，对开发、利用、节约、保护水资源和防治水害作出总体部署，报自治区人民政府批准后实施", .duty⟩
theorem rule_0422c44dafe8_11 (e : Evidence) :
    review check_0422c44dafe8_11 e = outcome check_0422c44dafe8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0422c44dafe8_11.context = .yes ∧ e.party check_0422c44dafe8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0422c44dafe8_11.action = .yes ∧ qualification check_0422c44dafe8_11 e = .yes :=
  review_iff check_0422c44dafe8_11 e
example : tests check_0422c44dafe8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十五条（节选）　建设水工程应当符合流域综合规划和有关法律、法规规定。
适用语境与履行义务
-/
def check_0422c44dafe8_15 : Rule :=
  ⟨"建设水工程", "建设水工程", "", "符合流域综合规划和有关法律、法规规定", .duty⟩
theorem rule_0422c44dafe8_15 (e : Evidence) :
    review check_0422c44dafe8_15 e = outcome check_0422c44dafe8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0422c44dafe8_15.context = .yes ∧ e.party check_0422c44dafe8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0422c44dafe8_15.action = .yes ∧ qualification check_0422c44dafe8_15 e = .yes :=
  review_iff check_0422c44dafe8_15 e
example : tests check_0422c44dafe8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十七条（节选）　县级以上人民政府应当加强水文、水资源监测信息系统建设和管理，统一规划布局水文、水资源监测站网。
适用语境与履行义务
-/
def check_0422c44dafe8_17 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强水文、水资源监测信息系统建设和管理，统一规划布局水文、水资源监测站网", .duty⟩
theorem rule_0422c44dafe8_17 (e : Evidence) :
    review check_0422c44dafe8_17 e = outcome check_0422c44dafe8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0422c44dafe8_17.context = .yes ∧ e.party check_0422c44dafe8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0422c44dafe8_17.action = .yes ∧ qualification check_0422c44dafe8_17 e = .yes :=
  review_iff check_0422c44dafe8_17 e
example : tests check_0422c44dafe8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十三条（节选）　县级以上人民政府水行政主管部门及其他有关部门在制定水资源开发、利用规划和调度水资源时，应当维持河流合理流量或者湖泊、水库、地下水合理水位，维护水体的自然净化能力，防止对生态环境造成破坏。
适用语境与履行义务
-/
def check_0422c44dafe8_23 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及其他有关部门在制定水资源开发、利用规划和调度水资源时", "县级以上人民政府水行政主管部门及其他有关部门在制定水资源开发、利用规划和调度水资源时", "", "维持河流合理流量或者湖泊、水库、地下水合理水位，维护水体的自然净化能力，防止对生态环境造成破坏", .duty⟩
theorem rule_0422c44dafe8_23 (e : Evidence) :
    review check_0422c44dafe8_23 e = outcome check_0422c44dafe8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0422c44dafe8_23.context = .yes ∧ e.party check_0422c44dafe8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0422c44dafe8_23.action = .yes ∧ qualification check_0422c44dafe8_23 e = .yes :=
  review_iff check_0422c44dafe8_23 e
example : tests check_0422c44dafe8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十四条（节选）　开采地下水应当在水资源勘查评价的基础上，实行统一规划，加强监督管理和动态监测，防止盲目开采和过量开采。
适用语境与履行义务
-/
def check_0422c44dafe8_24 : Rule :=
  ⟨"开采地下水", "开采地下水", "", "在水资源勘查评价的基础上，实行统一规划，加强监督管理和动态监测，防止盲目开采和过量开采", .duty⟩
theorem rule_0422c44dafe8_24 (e : Evidence) :
    review check_0422c44dafe8_24 e = outcome check_0422c44dafe8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0422c44dafe8_24.context = .yes ∧ e.party check_0422c44dafe8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0422c44dafe8_24.action = .yes ∧ qualification check_0422c44dafe8_24 e = .yes :=
  review_iff check_0422c44dafe8_24 e
example : tests check_0422c44dafe8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十七条（节选）　水量分配与调度应当遵循水权管理、统一分配、统一调度的原则。
适用语境与履行义务
-/
def check_0422c44dafe8_37 : Rule :=
  ⟨"水量分配与调度", "水量分配与调度", "", "遵循水权管理、统一分配、统一调度的原则", .duty⟩
theorem rule_0422c44dafe8_37 (e : Evidence) :
    review check_0422c44dafe8_37 e = outcome check_0422c44dafe8_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0422c44dafe8_37.context = .yes ∧ e.party check_0422c44dafe8_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0422c44dafe8_37.action = .yes ∧ qualification check_0422c44dafe8_37 e = .yes :=
  review_iff check_0422c44dafe8_37 e
example : tests check_0422c44dafe8_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十二条（节选）　水工程供水价格应当采取统一定价原则，分级管理方式，实行政府定价或者政府指导价。
适用语境与履行义务
-/
def check_0422c44dafe8_42 : Rule :=
  ⟨"水工程供水价格", "水工程供水价格", "", "采取统一定价原则，分级管理方式，实行政府定价或者政府指导价", .duty⟩
theorem rule_0422c44dafe8_42 (e : Evidence) :
    review check_0422c44dafe8_42 e = outcome check_0422c44dafe8_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0422c44dafe8_42.context = .yes ∧ e.party check_0422c44dafe8_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0422c44dafe8_42.action = .yes ∧ qualification check_0422c44dafe8_42 e = .yes :=
  review_iff check_0422c44dafe8_42 e
example : tests check_0422c44dafe8_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三条（节选）　矿山企业必须加强安全管理，改善职工劳动条件，保证安全生产。
适用语境与履行义务
-/
def check_0e915245e41b_3 : Rule :=
  ⟨"矿山企业", "矿山企业", "", "加强安全管理，改善职工劳动条件，保证安全生产", .duty⟩
theorem rule_0e915245e41b_3 (e : Evidence) :
    review check_0e915245e41b_3 e = outcome check_0e915245e41b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_3.context = .yes ∧ e.party check_0e915245e41b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_3.action = .yes ∧ qualification check_0e915245e41b_3 e = .yes :=
  review_iff check_0e915245e41b_3 e
example : tests check_0e915245e41b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第八条（节选）　矿山建设工程必须按照管理矿山企业的主管部门批准的设计文件施工。
适用语境与履行义务
-/
def check_0e915245e41b_8 : Rule :=
  ⟨"矿山建设工程", "矿山建设工程", "", "按照管理矿山企业的主管部门批准的设计文件施工", .duty⟩
theorem rule_0e915245e41b_8 (e : Evidence) :
    review check_0e915245e41b_8 e = outcome check_0e915245e41b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_8.context = .yes ∧ e.party check_0e915245e41b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_8.action = .yes ∧ qualification check_0e915245e41b_8 e = .yes :=
  review_iff check_0e915245e41b_8 e
example : tests check_0e915245e41b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十三条（节选）　检查、维修应当执行国家标准和行业标准。
适用语境与履行义务
-/
def check_0e915245e41b_13 : Rule :=
  ⟨"检查、维修", "检查、维修", "", "执行国家标准和行业标准", .duty⟩
theorem rule_0e915245e41b_13 (e : Evidence) :
    review check_0e915245e41b_13 e = outcome check_0e915245e41b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_13.context = .yes ∧ e.party check_0e915245e41b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_13.action = .yes ∧ qualification check_0e915245e41b_13 e = .yes :=
  review_iff check_0e915245e41b_13 e
example : tests check_0e915245e41b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十四条（节选）　井下风量、风质、风速、局部通风必须符合矿山安全规程和行业技术规范。
适用语境与履行义务
-/
def check_0e915245e41b_14 : Rule :=
  ⟨"井下风量、风质、风速、局部通风", "井下风量、风质、风速、局部通风", "", "符合矿山安全规程和行业技术规范", .duty⟩
theorem rule_0e915245e41b_14 (e : Evidence) :
    review check_0e915245e41b_14 e = outcome check_0e915245e41b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_14.context = .yes ∧ e.party check_0e915245e41b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_14.action = .yes ∧ qualification check_0e915245e41b_14 e = .yes :=
  review_iff check_0e915245e41b_14 e
example : tests check_0e915245e41b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十六条（节选）　采掘作业通过地质破碎带或其他顶帮破碎地点时，应当加强支护。
适用语境与履行义务
-/
def check_0e915245e41b_16 : Rule :=
  ⟨"采掘作业通过地质破碎带或其他顶帮破碎地点时", "采掘作业通过地质破碎带或其他顶帮破碎地点时", "", "加强支护", .duty⟩
theorem rule_0e915245e41b_16 (e : Evidence) :
    review check_0e915245e41b_16 e = outcome check_0e915245e41b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_16.context = .yes ∧ e.party check_0e915245e41b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_16.action = .yes ∧ qualification check_0e915245e41b_16 e = .yes :=
  review_iff check_0e915245e41b_16 e
example : tests check_0e915245e41b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十七条（节选）　有自然发火可能性的矿井，必须执行矿山企业规程和技术规程，采取预防措施。
适用语境与履行义务
-/
def check_0e915245e41b_17 : Rule :=
  ⟨"有自然发火可能性的矿井", "有自然发火可能性的矿井", "", "执行矿山企业规程和技术规程，采取预防措施", .duty⟩
theorem rule_0e915245e41b_17 (e : Evidence) :
    review check_0e915245e41b_17 e = outcome check_0e915245e41b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_17.context = .yes ∧ e.party check_0e915245e41b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_17.action = .yes ∧ qualification check_0e915245e41b_17 e = .yes :=
  review_iff check_0e915245e41b_17 e
example : tests check_0e915245e41b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十五条（节选）　闭坑报告应当有安全措施内容并附有关图纸资料。
适用语境与履行义务
-/
def check_0e915245e41b_25 : Rule :=
  ⟨"闭坑报告", "闭坑报告", "", "有安全措施内容并附有关图纸资料", .duty⟩
theorem rule_0e915245e41b_25 (e : Evidence) :
    review check_0e915245e41b_25 e = outcome check_0e915245e41b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_25.context = .yes ∧ e.party check_0e915245e41b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_25.action = .yes ∧ qualification check_0e915245e41b_25 e = .yes :=
  review_iff check_0e915245e41b_25 e
example : tests check_0e915245e41b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第二十八条（节选）　矿山企业应当设置管理安全生产的机构或者配备专职安全工作人员。
适用语境与履行义务
-/
def check_0e915245e41b_28 : Rule :=
  ⟨"矿山企业", "矿山企业", "", "设置管理安全生产的机构或者配备专职安全工作人员", .duty⟩
theorem rule_0e915245e41b_28 (e : Evidence) :
    review check_0e915245e41b_28 e = outcome check_0e915245e41b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_28.context = .yes ∧ e.party check_0e915245e41b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_28.action = .yes ∧ qualification check_0e915245e41b_28 e = .yes :=
  review_iff check_0e915245e41b_28 e
example : tests check_0e915245e41b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十五条（节选）　矿山安全监督员有权进入企业现场检查，参加有关会议，调阅有关资料，向有关单位和人员了解情况。
适用语境与行使权利
-/
def check_0e915245e41b_35 : Rule :=
  ⟨"矿山安全监督员", "矿山安全监督员", "", "进入企业现场检查，参加有关会议，调阅有关资料，向有关单位和人员了解情况", .right⟩
theorem rule_0e915245e41b_35 (e : Evidence) :
    review check_0e915245e41b_35 e = outcome check_0e915245e41b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_35.context = .yes ∧ e.party check_0e915245e41b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_35.action = .yes ∧ qualification check_0e915245e41b_35 e = .yes :=
  review_iff check_0e915245e41b_35 e
example : tests check_0e915245e41b_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第五条（节选）　政府有关部门应当在职责范围内为红十字会开展工作提供条件和便利。
适用语境与履行义务
-/
def check_e27477af83f1_5 : Rule :=
  ⟨"政府有关部门", "政府有关部门", "", "在职责范围内为红十字会开展工作提供条件和便利", .duty⟩
theorem rule_e27477af83f1_5 (e : Evidence) :
    review check_e27477af83f1_5 e = outcome check_e27477af83f1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27477af83f1_5.context = .yes ∧ e.party check_e27477af83f1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27477af83f1_5.action = .yes ∧ qualification check_e27477af83f1_5 e = .yes :=
  review_iff check_e27477af83f1_5 e
example : tests check_e27477af83f1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第七条（节选）　县级以上红十字会应当根据本地区的经济社会发展水平，针对不同的灾情和救助对象，制定相应的救助方案和社会救助预案。
适用语境与履行义务
-/
def check_e27477af83f1_7 : Rule :=
  ⟨"县级以上红十字会", "县级以上红十字会", "", "根据本地区的经济社会发展水平，针对不同的灾情和救助对象，制定相应的救助方案和社会救助预案", .duty⟩
theorem rule_e27477af83f1_7 (e : Evidence) :
    review check_e27477af83f1_7 e = outcome check_e27477af83f1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27477af83f1_7.context = .yes ∧ e.party check_e27477af83f1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27477af83f1_7.action = .yes ∧ qualification check_e27477af83f1_7 e = .yes :=
  review_iff check_e27477af83f1_7 e
example : tests check_e27477af83f1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第十五条（节选）　有条件的县级以上红十字会依照国家有关规定，可以设立红十字救助基金或者基金会，接受和管理境内外组织和个人向红十字会的捐赠，用于发展红十字事业。
适用语境与选择办理
-/
def check_e27477af83f1_15 : Rule :=
  ⟨"有条件的县级以上红十字会依照国家有关规定", "有条件的县级以上红十字会依照国家有关规定", "", "设立红十字救助基金或者基金会，接受和管理境内外组织和个人向红十字会的捐赠，用于发展红十字事业", .choice⟩
theorem rule_e27477af83f1_15 (e : Evidence) :
    review check_e27477af83f1_15 e = outcome check_e27477af83f1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27477af83f1_15.context = .yes ∧ e.party check_e27477af83f1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27477af83f1_15.action = .yes ∧ qualification check_e27477af83f1_15 e = .yes :=
  review_iff check_e27477af83f1_15 e
example : tests check_e27477af83f1_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第十七条（节选）　红十字会接受的款物及红十字会的财产受法律保护，任何组织和个人不得侵占、截留和挪用。
适用语境与禁止行为
-/
def check_e27477af83f1_17 : Rule :=
  ⟨"红十字会接受的款物及红十字会的财产受法律保护", "任何组织和个人", "", "侵占、截留和挪用", .ban⟩
theorem rule_e27477af83f1_17 (e : Evidence) :
    review check_e27477af83f1_17 e = outcome check_e27477af83f1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27477af83f1_17.context = .yes ∧ e.party check_e27477af83f1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27477af83f1_17.action = .yes ∧ qualification check_e27477af83f1_17 e = .yes :=
  review_iff check_e27477af83f1_17 e
example : tests check_e27477af83f1_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第二十一条（节选）　县级以上人民政府或者红十字会应当对在红十字事业中做出突出贡献的单位和个人给予表彰、奖励。
适用语境与履行义务
-/
def check_e27477af83f1_21 : Rule :=
  ⟨"县级以上人民政府或者红十字会", "县级以上人民政府或者红十字会", "", "对在红十字事业中做出突出贡献的单位和个人给予表彰、奖励", .duty⟩
theorem rule_e27477af83f1_21 (e : Evidence) :
    review check_e27477af83f1_21 e = outcome check_e27477af83f1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27477af83f1_21.context = .yes ∧ e.party check_e27477af83f1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27477af83f1_21.action = .yes ∧ qualification check_e27477af83f1_21 e = .yes :=
  review_iff check_e27477af83f1_21 e
example : tests check_e27477af83f1_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第二十二条（节选）　任何组织和个人不得拒绝、阻碍红十字会工作人员依法履行职责。
适用语境与禁止行为
-/
def check_e27477af83f1_22 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "拒绝、阻碍红十字会工作人员依法履行职责", .ban⟩
theorem rule_e27477af83f1_22 (e : Evidence) :
    review check_e27477af83f1_22 e = outcome check_e27477af83f1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e27477af83f1_22.context = .yes ∧ e.party check_e27477af83f1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e27477af83f1_22.action = .yes ∧ qualification check_e27477af83f1_22 e = .yes :=
  review_iff check_e27477af83f1_22 e
example : tests check_e27477af83f1_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第七条（节选）　自治区统计部门应当会同自治区节能行政主管部门定期向社会公布设区的市和主要用能行业的能源消费和节能情况等信息。
适用语境与履行义务
-/
def check_cc38368cd389_7 : Rule :=
  ⟨"自治区统计部门", "自治区统计部门", "", "会同自治区节能行政主管部门定期向社会公布设区的市和主要用能行业的能源消费和节能情况等信息", .duty⟩
theorem rule_cc38368cd389_7 (e : Evidence) :
    review check_cc38368cd389_7 e = outcome check_cc38368cd389_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_7.context = .yes ∧ e.party check_cc38368cd389_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_7.action = .yes ∧ qualification check_cc38368cd389_7 e = .yes :=
  review_iff check_cc38368cd389_7 e
example : tests check_cc38368cd389_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第九条（节选）　固定资产投资项目可行性研究报告或者项目申请报告中，应当包括节能分析篇（章）。
适用语境与履行义务
-/
def check_cc38368cd389_9 : Rule :=
  ⟨"固定资产投资项目可行性研究报告或者项目申请报告中", "固定资产投资项目可行性研究报告或者项目申请报告中", "", "包括节能分析篇（章）", .duty⟩
theorem rule_cc38368cd389_9 (e : Evidence) :
    review check_cc38368cd389_9 e = outcome check_cc38368cd389_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_9.context = .yes ∧ e.party check_cc38368cd389_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_9.action = .yes ∧ qualification check_cc38368cd389_9 e = .yes :=
  review_iff check_cc38368cd389_9 e
example : tests check_cc38368cd389_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十五条（节选）　改建、扩建具备集中供汽（气）、供热条件的工业园区、产业基地时，应当制定集中供汽（气）、供热的规划和实施方案。
适用语境与履行义务
-/
def check_cc38368cd389_15 : Rule :=
  ⟨"改建、扩建具备集中供汽（气）、供热条件的工业园区、产业基地时", "改建、扩建具备集中供汽（气）、供热条件的工业园区、产业基地时", "", "制定集中供汽（气）、供热的规划和实施方案", .duty⟩
theorem rule_cc38368cd389_15 (e : Evidence) :
    review check_cc38368cd389_15 e = outcome check_cc38368cd389_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_15.context = .yes ∧ e.party check_cc38368cd389_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_15.action = .yes ∧ qualification check_cc38368cd389_15 e = .yes :=
  review_iff check_cc38368cd389_15 e
example : tests check_cc38368cd389_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十八条（节选）　有关部门在编制城市规划时，建筑物的布局、形状、朝向、通风和绿化等，应当符合建筑节能的要求。
适用语境与履行义务
-/
def check_cc38368cd389_18 : Rule :=
  ⟨"有关部门在编制城市规划时，建筑物的布局、形状、朝向、通风和绿化等", "有关部门在编制城市规划时，建筑物的布局、形状、朝向、通风和绿化等", "", "符合建筑节能的要求", .duty⟩
theorem rule_cc38368cd389_18 (e : Evidence) :
    review check_cc38368cd389_18 e = outcome check_cc38368cd389_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_18.context = .yes ∧ e.party check_cc38368cd389_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_18.action = .yes ∧ qualification check_cc38368cd389_18 e = .yes :=
  review_iff check_cc38368cd389_18 e
example : tests check_cc38368cd389_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十三条（节选）　县级以上人民政府应当加大对农村节能技术改造、节能产品推广应用的资金投入。
适用语境与履行义务
-/
def check_cc38368cd389_23 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加大对农村节能技术改造、节能产品推广应用的资金投入", .duty⟩
theorem rule_cc38368cd389_23 (e : Evidence) :
    review check_cc38368cd389_23 e = outcome check_cc38368cd389_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_23.context = .yes ∧ e.party check_cc38368cd389_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_23.action = .yes ∧ qualification check_cc38368cd389_23 e = .yes :=
  review_iff check_cc38368cd389_23 e
example : tests check_cc38368cd389_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十六条（节选）　自治区人民政府应当将节能技术研究开发作为科技投入的重点领域，并安排资金支持企业、科研单位和高等院校研发通用性、关键性节能技术和设备，建立专业性的节能技术交易市场，促进节能技术的成果转化和应用推广。
适用语境与履行义务
-/
def check_cc38368cd389_36 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "将节能技术研究开发作为科技投入的重点领域，并安排资金支持企业、科研单位和高等院校研发通用性、关键性节能技术和设备，建立专业性的节能技术交易市场，促进节能技术的成果转化和应用推广", .duty⟩
theorem rule_cc38368cd389_36 (e : Evidence) :
    review check_cc38368cd389_36 e = outcome check_cc38368cd389_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_36.context = .yes ∧ e.party check_cc38368cd389_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_36.action = .yes ∧ qualification check_cc38368cd389_36 e = .yes :=
  review_iff check_cc38368cd389_36 e
example : tests check_cc38368cd389_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十七条（节选）　自治区人民政府应当设立用于支持节能工作的专项资金。
适用语境与履行义务
-/
def check_cc38368cd389_37 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "设立用于支持节能工作的专项资金", .duty⟩
theorem rule_cc38368cd389_37 (e : Evidence) :
    review check_cc38368cd389_37 e = outcome check_cc38368cd389_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_37.context = .yes ∧ e.party check_cc38368cd389_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_37.action = .yes ∧ qualification check_cc38368cd389_37 e = .yes :=
  review_iff check_cc38368cd389_37 e
example : tests check_cc38368cd389_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第二条（节选）　凡在本自治区行政区域内的公共道路和露天公共场所举行的集会、游行、示威，必须遵守《集会游行示威法》和本办法。
适用语境与履行义务
-/
def check_a9b58b671801_2 : Rule :=
  ⟨"凡在本自治区行政区域内的公共道路和露天公共场所举行的集会、游行、示威", "凡在本自治区行政区域内的公共道路和露天公共场所举行的集会、游行、示威", "", "遵守《集会游行示威法》和本办法", .duty⟩
theorem rule_a9b58b671801_2 (e : Evidence) :
    review check_a9b58b671801_2 e = outcome check_a9b58b671801_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9b58b671801_2.context = .yes ∧ e.party check_a9b58b671801_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9b58b671801_2.action = .yes ∧ qualification check_a9b58b671801_2 e = .yes :=
  review_iff check_a9b58b671801_2 e
example : tests check_a9b58b671801_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第三条（节选）　公民依法行使集会、游行、示威的权利，各级人民政府应当依法予以保障。
限定方式与履行义务
-/
def check_a9b58b671801_3 : Rule :=
  ⟨"公民依法行使集会、游行、示威的权利", "各级人民政府", "依法", "予以保障", .duty⟩
theorem rule_a9b58b671801_3 (e : Evidence) :
    review check_a9b58b671801_3 e = outcome check_a9b58b671801_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9b58b671801_3.context = .yes ∧ e.party check_a9b58b671801_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9b58b671801_3.action = .yes ∧ qualification check_a9b58b671801_3 e = .yes :=
  review_iff check_a9b58b671801_3 e
example : tests check_a9b58b671801_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第八条（节选）　审计机关作出的审计决定，被审计单位应当执行。
适用语境与履行义务
-/
def check_4fb2fbdb2a09_8 : Rule :=
  ⟨"审计机关作出的审计决定", "被审计单位", "", "执行", .duty⟩
theorem rule_4fb2fbdb2a09_8 (e : Evidence) :
    review check_4fb2fbdb2a09_8 e = outcome check_4fb2fbdb2a09_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fb2fbdb2a09_8.context = .yes ∧ e.party check_4fb2fbdb2a09_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fb2fbdb2a09_8.action = .yes ∧ qualification check_4fb2fbdb2a09_8 e = .yes :=
  review_iff check_4fb2fbdb2a09_8 e
example : tests check_4fb2fbdb2a09_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十三条（节选）　审计人员应当具备相应的专业知识和业务能力。
适用语境与履行义务
-/
def check_4fb2fbdb2a09_13 : Rule :=
  ⟨"审计人员", "审计人员", "", "具备相应的专业知识和业务能力", .duty⟩
theorem rule_4fb2fbdb2a09_13 (e : Evidence) :
    review check_4fb2fbdb2a09_13 e = outcome check_4fb2fbdb2a09_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fb2fbdb2a09_13.context = .yes ∧ e.party check_4fb2fbdb2a09_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fb2fbdb2a09_13.action = .yes ∧ qualification check_4fb2fbdb2a09_13 e = .yes :=
  review_iff check_4fb2fbdb2a09_13 e
example : tests check_4fb2fbdb2a09_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十九条（节选）　审计机关进行审计时，有权就审计事项有关问题向有关单位和个人进行调查，并取得证明材料。
适用语境与行使权利
-/
def check_4fb2fbdb2a09_29 : Rule :=
  ⟨"审计机关进行审计时", "审计机关进行审计时", "", "就审计事项有关问题向有关单位和个人进行调查，并取得证明材料", .right⟩
theorem rule_4fb2fbdb2a09_29 (e : Evidence) :
    review check_4fb2fbdb2a09_29 e = outcome check_4fb2fbdb2a09_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fb2fbdb2a09_29.context = .yes ∧ e.party check_4fb2fbdb2a09_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fb2fbdb2a09_29.action = .yes ∧ qualification check_4fb2fbdb2a09_29 e = .yes :=
  review_iff check_4fb2fbdb2a09_29 e
example : tests check_4fb2fbdb2a09_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四条（节选）　家庭服务业的发展应当遵循政府引导、市场运作、规范发展的原则。
适用语境与履行义务
-/
def check_0a83b2fe9373_4 : Rule :=
  ⟨"家庭服务业的发展", "家庭服务业的发展", "", "遵循政府引导、市场运作、规范发展的原则", .duty⟩
theorem rule_0a83b2fe9373_4 (e : Evidence) :
    review check_0a83b2fe9373_4 e = outcome check_0a83b2fe9373_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a83b2fe9373_4.context = .yes ∧ e.party check_0a83b2fe9373_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a83b2fe9373_4.action = .yes ∧ qualification check_0a83b2fe9373_4 e = .yes :=
  review_iff check_0a83b2fe9373_4 e
example : tests check_0a83b2fe9373_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十九条（节选）　家庭服务消费者有权要求家庭服务经营者按照家庭服务合同的约定指派家庭服务人员和提供服务。
适用语境与行使权利
-/
def check_0a83b2fe9373_29 : Rule :=
  ⟨"家庭服务消费者", "家庭服务消费者", "", "要求家庭服务经营者按照家庭服务合同的约定指派家庭服务人员和提供服务", .right⟩
theorem rule_0a83b2fe9373_29 (e : Evidence) :
    review check_0a83b2fe9373_29 e = outcome check_0a83b2fe9373_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a83b2fe9373_29.context = .yes ∧ e.party check_0a83b2fe9373_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a83b2fe9373_29.action = .yes ∧ qualification check_0a83b2fe9373_29 e = .yes :=
  review_iff check_0a83b2fe9373_29 e
example : tests check_0a83b2fe9373_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十二条（节选）　在岩画文物保护单位的保护范围和建设控制地带内，禁止建设破坏岩画本体、历史环境风貌和造成环境污染的设施。
适用语境与禁止行为
-/
def check_67b64eb1b442_12 : Rule :=
  ⟨"在岩画文物保护单位的保护范围和建设控制地带内", "在岩画文物保护单位的保护范围和建设控制地带内", "", "建设破坏岩画本体、历史环境风貌和造成环境污染的设施", .ban⟩
theorem rule_67b64eb1b442_12 (e : Evidence) :
    review check_67b64eb1b442_12 e = outcome check_67b64eb1b442_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_67b64eb1b442_12.context = .yes ∧ e.party check_67b64eb1b442_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67b64eb1b442_12.action = .yes ∧ qualification check_67b64eb1b442_12 e = .yes :=
  review_iff check_67b64eb1b442_12 e
example : tests check_67b64eb1b442_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十四条（节选）　配套建设的公共厕所及其他环境卫生设施应当与主体工程同时投入使用。
适用语境与履行义务
-/
def check_788d88d6087e_14 : Rule :=
  ⟨"配套建设的公共厕所及其他环境卫生设施", "配套建设的公共厕所及其他环境卫生设施", "", "与主体工程同时投入使用", .duty⟩
theorem rule_788d88d6087e_14 (e : Evidence) :
    review check_788d88d6087e_14 e = outcome check_788d88d6087e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_788d88d6087e_14.context = .yes ∧ e.party check_788d88d6087e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_788d88d6087e_14.action = .yes ∧ qualification check_788d88d6087e_14 e = .yes :=
  review_iff check_788d88d6087e_14 e
example : tests check_788d88d6087e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第七条（节选）　在建筑活动、建筑科学研究方面做出显著成绩的单位或个人，县级以上人民政府或有关行政主管部门应当予以表彰和奖励。
适用语境与履行义务
-/
def check_270a545e5fe5_7 : Rule :=
  ⟨"在建筑活动、建筑科学研究方面做出显著成绩的单位或个人", "县级以上人民政府或有关行政主管部门", "", "予以表彰和奖励", .duty⟩
theorem rule_270a545e5fe5_7 (e : Evidence) :
    review check_270a545e5fe5_7 e = outcome check_270a545e5fe5_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_7.context = .yes ∧ e.party check_270a545e5fe5_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_7.action = .yes ∧ qualification check_270a545e5fe5_7 e = .yes :=
  review_iff check_270a545e5fe5_7 e
example : tests check_270a545e5fe5_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第九条（节选）　从事建筑活动的专业技术人员，应当依法取得相应的执业资格证书，并在执业资格证书许可的范围内从事建筑活动。
适用语境与履行义务
-/
def check_270a545e5fe5_9 : Rule :=
  ⟨"从事建筑活动的专业技术人员", "从事建筑活动的专业技术人员", "", "依法取得相应的执业资格证书，并在执业资格证书许可的范围内从事建筑活动", .duty⟩
theorem rule_270a545e5fe5_9 (e : Evidence) :
    review check_270a545e5fe5_9 e = outcome check_270a545e5fe5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_9.context = .yes ∧ e.party check_270a545e5fe5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_9.action = .yes ∧ qualification check_270a545e5fe5_9 e = .yes :=
  review_iff check_270a545e5fe5_9 e
example : tests check_270a545e5fe5_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十八条（节选）　建设单位委托工程监理单位监理，应当签订书面合同。
适用语境与履行义务
-/
def check_270a545e5fe5_28 : Rule :=
  ⟨"建设单位委托工程监理单位监理", "建设单位委托工程监理单位监理", "", "签订书面合同", .duty⟩
theorem rule_270a545e5fe5_28 (e : Evidence) :
    review check_270a545e5fe5_28 e = outcome check_270a545e5fe5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_28.context = .yes ∧ e.party check_270a545e5fe5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_28.action = .yes ∧ qualification check_270a545e5fe5_28 e = .yes :=
  review_iff check_270a545e5fe5_28 e
example : tests check_270a545e5fe5_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十六条（节选）　建筑工程安全生产管理必须坚持安全第一、预防为主的方针，建立健全安全生产的责任制度和群防群治制度。
适用语境与履行义务
-/
def check_270a545e5fe5_36 : Rule :=
  ⟨"建筑工程安全生产管理", "建筑工程安全生产管理", "", "坚持安全第一、预防为主的方针，建立健全安全生产的责任制度和群防群治制度", .duty⟩
theorem rule_270a545e5fe5_36 (e : Evidence) :
    review check_270a545e5fe5_36 e = outcome check_270a545e5fe5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_36.context = .yes ∧ e.party check_270a545e5fe5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_36.action = .yes ∧ qualification check_270a545e5fe5_36 e = .yes :=
  review_iff check_270a545e5fe5_36 e
example : tests check_270a545e5fe5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十条（节选）　建筑业企业应当遵守有关环境、卫生保护和安全生产的法律、法规的规定，采取措施控制和处理施工现场的各种粉尘、废气、废水、固体废物以及噪声、振动对环境污染和危害。
适用语境与履行义务
-/
def check_270a545e5fe5_40 : Rule :=
  ⟨"建筑业企业", "建筑业企业", "", "遵守有关环境、卫生保护和安全生产的法律、法规的规定，采取措施控制和处理施工现场的各种粉尘、废气、废水、固体废物以及噪声、振动对环境污染和危害", .duty⟩
theorem rule_270a545e5fe5_40 (e : Evidence) :
    review check_270a545e5fe5_40 e = outcome check_270a545e5fe5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_40.context = .yes ∧ e.party check_270a545e5fe5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_40.action = .yes ∧ qualification check_270a545e5fe5_40 e = .yes :=
  review_iff check_270a545e5fe5_40 e
example : tests check_270a545e5fe5_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十七条（节选）　建筑工程勘察、设计、施工、材料设备的质量必须符合法律、法规和有关工程技术标准、质量验评标准、安全标准和抗震标准的要求。
适用语境与履行义务
-/
def check_270a545e5fe5_47 : Rule :=
  ⟨"建筑工程勘察、设计、施工、材料设备的质量", "建筑工程勘察、设计、施工、材料设备的质量", "", "符合法律、法规和有关工程技术标准、质量验评标准、安全标准和抗震标准的要求", .duty⟩
theorem rule_270a545e5fe5_47 (e : Evidence) :
    review check_270a545e5fe5_47 e = outcome check_270a545e5fe5_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_47.context = .yes ∧ e.party check_270a545e5fe5_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_47.action = .yes ∧ qualification check_270a545e5fe5_47 e = .yes :=
  review_iff check_270a545e5fe5_47 e
example : tests check_270a545e5fe5_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十三条（节选）　建筑工程应当按国家规定实行质量保修。
适用语境与履行义务
-/
def check_270a545e5fe5_53 : Rule :=
  ⟨"建筑工程", "建筑工程", "", "按国家规定实行质量保修", .duty⟩
theorem rule_270a545e5fe5_53 (e : Evidence) :
    review check_270a545e5fe5_53 e = outcome check_270a545e5fe5_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_53.context = .yes ∧ e.party check_270a545e5fe5_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_53.action = .yes ∧ qualification check_270a545e5fe5_53 e = .yes :=
  review_iff check_270a545e5fe5_53 e
example : tests check_270a545e5fe5_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十九条（节选）　建设工程勘察、设计应当执行国家强制性标准。
适用语境与履行义务
-/
def check_6ee58cbdb214_29 : Rule :=
  ⟨"建设工程勘察、设计", "建设工程勘察、设计", "", "执行国家强制性标准", .duty⟩
theorem rule_6ee58cbdb214_29 (e : Evidence) :
    review check_6ee58cbdb214_29 e = outcome check_6ee58cbdb214_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_29.context = .yes ∧ e.party check_6ee58cbdb214_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_29.action = .yes ∧ qualification check_6ee58cbdb214_29 e = .yes :=
  review_iff check_6ee58cbdb214_29 e
example : tests check_6ee58cbdb214_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第四条（节选）　发展和改革、财政等行政管理部门，应当依据各自职责共同做好建设工程造价监督工作。
适用语境与履行义务
-/
def check_dc8ed44634e3_4 : Rule :=
  ⟨"发展和改革、财政等行政管理部门", "发展和改革、财政等行政管理部门", "", "依据各自职责共同做好建设工程造价监督工作", .duty⟩
theorem rule_dc8ed44634e3_4 (e : Evidence) :
    review check_dc8ed44634e3_4 e = outcome check_dc8ed44634e3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc8ed44634e3_4.context = .yes ∧ e.party check_dc8ed44634e3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc8ed44634e3_4.action = .yes ∧ qualification check_dc8ed44634e3_4 e = .yes :=
  review_iff check_dc8ed44634e3_4 e
example : tests check_dc8ed44634e3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十二条（节选）　编制建设工程造价，应当按照建设工程造价依据进行。
适用语境与履行义务
-/
def check_dc8ed44634e3_12 : Rule :=
  ⟨"编制建设工程造价", "编制建设工程造价", "", "按照建设工程造价依据进行", .duty⟩
theorem rule_dc8ed44634e3_12 (e : Evidence) :
    review check_dc8ed44634e3_12 e = outcome check_dc8ed44634e3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc8ed44634e3_12.context = .yes ∧ e.party check_dc8ed44634e3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc8ed44634e3_12.action = .yes ∧ qualification check_dc8ed44634e3_12 e = .yes :=
  review_iff check_dc8ed44634e3_12 e
example : tests check_dc8ed44634e3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十三条（节选）　政府投资工程建设项目可以采用全过程造价咨询，鼓励其他投资的建设工程项目采用全过程造价咨询。
适用语境与选择办理
-/
def check_dc8ed44634e3_13 : Rule :=
  ⟨"政府投资工程建设项目", "政府投资工程建设项目", "", "采用全过程造价咨询，鼓励其他投资的建设工程项目采用全过程造价咨询", .choice⟩
theorem rule_dc8ed44634e3_13 (e : Evidence) :
    review check_dc8ed44634e3_13 e = outcome check_dc8ed44634e3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc8ed44634e3_13.context = .yes ∧ e.party check_dc8ed44634e3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc8ed44634e3_13.action = .yes ∧ qualification check_dc8ed44634e3_13 e = .yes :=
  review_iff check_dc8ed44634e3_13 e
example : tests check_dc8ed44634e3_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十五条（节选）　建设工程造价成果文件应当委托具备工程造价专业咨询服务能力的企业编制。
适用语境与履行义务
-/
def check_dc8ed44634e3_15 : Rule :=
  ⟨"建设工程造价成果文件", "建设工程造价成果文件", "", "委托具备工程造价专业咨询服务能力的企业编制", .duty⟩
theorem rule_dc8ed44634e3_15 (e : Evidence) :
    review check_dc8ed44634e3_15 e = outcome check_dc8ed44634e3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc8ed44634e3_15.context = .yes ∧ e.party check_dc8ed44634e3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc8ed44634e3_15.action = .yes ∧ qualification check_dc8ed44634e3_15 e = .yes :=
  review_iff check_dc8ed44634e3_15 e
example : tests check_dc8ed44634e3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十二条（节选）　实行工程量清单计价的建设工程项目，招标人应当提供工程量清单。
适用语境与履行义务
-/
def check_dc8ed44634e3_22 : Rule :=
  ⟨"实行工程量清单计价的建设工程项目", "招标人", "", "提供工程量清单", .duty⟩
theorem rule_dc8ed44634e3_22 (e : Evidence) :
    review check_dc8ed44634e3_22 e = outcome check_dc8ed44634e3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc8ed44634e3_22.context = .yes ∧ e.party check_dc8ed44634e3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc8ed44634e3_22.action = .yes ∧ qualification check_dc8ed44634e3_22 e = .yes :=
  review_iff check_dc8ed44634e3_22 e
example : tests check_dc8ed44634e3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十四条（节选）　自治区人民政府应当建立健全开发区高质量发展评价体系，分级分类设置考核指标，重点评价增量增幅和质量效益。
适用语境与履行义务
-/
def check_85dc92405fb4_14 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立健全开发区高质量发展评价体系，分级分类设置考核指标，重点评价增量增幅和质量效益", .duty⟩
theorem rule_85dc92405fb4_14 (e : Evidence) :
    review check_85dc92405fb4_14 e = outcome check_85dc92405fb4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_85dc92405fb4_14.context = .yes ∧ e.party check_85dc92405fb4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85dc92405fb4_14.action = .yes ∧ qualification check_85dc92405fb4_14 e = .yes :=
  review_iff check_85dc92405fb4_14 e
example : tests check_85dc92405fb4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十一条（节选）　县级以上人民政府和开发区管理机构应当建立数字化服务平台，实现数据共享，推动开发区安全生产、生态环保、节能降碳等管理和服务数字化、智能化，提高办事效率和服务水平。
适用语境与履行义务
-/
def check_85dc92405fb4_31 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "县级以上人民政府和开发区管理机构", "", "建立数字化服务平台，实现数据共享，推动开发区安全生产、生态环保、节能降碳等管理和服务数字化、智能化，提高办事效率和服务水平", .duty⟩
theorem rule_85dc92405fb4_31 (e : Evidence) :
    review check_85dc92405fb4_31 e = outcome check_85dc92405fb4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_85dc92405fb4_31.context = .yes ∧ e.party check_85dc92405fb4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85dc92405fb4_31.action = .yes ∧ qualification check_85dc92405fb4_31 e = .yes :=
  review_iff check_85dc92405fb4_31 e
example : tests check_85dc92405fb4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十三条（节选）　自治区人民政府水行政主管部门及其所属的水工程管理机构和引黄古灌区遗产所在地设区的市、县（市、区）人民政府水行政主管部门应当建立引黄古灌区遗产监测网络和信息平台，对引黄古灌区遗产保护规划实施情况和引黄古灌区遗产安全状况等进行监测，定期编制监测评估报告。
适用语境与履行义务
-/
def check_12ea20c4d814_13 : Rule :=
  ⟨"自治区人民政府水行政主管部门及其所属的水工程管理机构和引黄古灌区遗产所在地设区的市、县（市、区）人民政府水行政主管部门", "自治区人民政府水行政主管部门及其所属的水工程管理机构和引黄古灌区遗产所在地设区的市、县（市、区）人民政府水行政主管部门", "", "建立引黄古灌区遗产监测网络和信息平台，对引黄古灌区遗产保护规划实施情况和引黄古灌区遗产安全状况等进行监测，定期编制监测评估报告", .duty⟩
theorem rule_12ea20c4d814_13 (e : Evidence) :
    review check_12ea20c4d814_13 e = outcome check_12ea20c4d814_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ea20c4d814_13.context = .yes ∧ e.party check_12ea20c4d814_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ea20c4d814_13.action = .yes ∧ qualification check_12ea20c4d814_13 e = .yes :=
  review_iff check_12ea20c4d814_13 e
example : tests check_12ea20c4d814_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十条（节选）　在古灌溉工程及其伴生的历史文化遗存的管理范围和保护范围内从事交通、通信、电力、供水、供热、供气等基本建设活动的，建设单位应当遵守引黄古灌区遗产保护规划要求，制定保护方案，采取保护措施，依法履行报批程序。
适用语境与履行义务
-/
def check_12ea20c4d814_20 : Rule :=
  ⟨"在古灌溉工程及其伴生的历史文化遗存的管理范围和保护范围内从事交通、通信、电力、供水、供热、供气等基本建设活动的", "建设单位", "", "遵守引黄古灌区遗产保护规划要求，制定保护方案，采取保护措施，依法履行报批程序", .duty⟩
theorem rule_12ea20c4d814_20 (e : Evidence) :
    review check_12ea20c4d814_20 e = outcome check_12ea20c4d814_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ea20c4d814_20.context = .yes ∧ e.party check_12ea20c4d814_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ea20c4d814_20.action = .yes ∧ qualification check_12ea20c4d814_20 e = .yes :=
  review_iff check_12ea20c4d814_20 e
example : tests check_12ea20c4d814_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十二条（节选）　对在用类古灌溉工程进行维护修缮、更新改造的，应当按照引黄古灌区遗产保护规划的要求，保障在用类古灌溉工程的灌溉功能持续稳定发挥，保持其原有建筑特点和历史风貌，并按照程序报请批准后实施。
适用语境与履行义务
-/
def check_12ea20c4d814_22 : Rule :=
  ⟨"对在用类古灌溉工程进行维护修缮、更新改造的", "对在用类古灌溉工程进行维护修缮、更新改造的", "", "按照引黄古灌区遗产保护规划的要求，保障在用类古灌溉工程的灌溉功能持续稳定发挥，保持其原有建筑特点和历史风貌，并按照程序报请批准后实施", .duty⟩
theorem rule_12ea20c4d814_22 (e : Evidence) :
    review check_12ea20c4d814_22 e = outcome check_12ea20c4d814_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ea20c4d814_22.context = .yes ∧ e.party check_12ea20c4d814_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ea20c4d814_22.action = .yes ∧ qualification check_12ea20c4d814_22 e = .yes :=
  review_iff check_12ea20c4d814_22 e
example : tests check_12ea20c4d814_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体和通信运营商应当发挥行业优势，开展公益性征兵宣传。
适用语境与履行义务
-/
def check_2e6d9f9fe35d_10 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体和通信运营商", "广播、电视、报刊、网络等媒体和通信运营商", "", "发挥行业优势，开展公益性征兵宣传", .duty⟩
theorem rule_2e6d9f9fe35d_10 (e : Evidence) :
    review check_2e6d9f9fe35d_10 e = outcome check_2e6d9f9fe35d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_10.context = .yes ∧ e.party check_2e6d9f9fe35d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_10.action = .yes ∧ qualification check_2e6d9f9fe35d_10 e = .yes :=
  review_iff check_2e6d9f9fe35d_10 e
example : tests check_2e6d9f9fe35d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十一条（节选）　征兵体格检查和政治考核开始前，县级以上人民政府征兵办公室应当组织相关业务培训和考核。
适用语境与履行义务
-/
def check_2e6d9f9fe35d_21 : Rule :=
  ⟨"征兵体格检查和政治考核开始前", "县级以上人民政府征兵办公室", "", "组织相关业务培训和考核", .duty⟩
theorem rule_2e6d9f9fe35d_21 (e : Evidence) :
    review check_2e6d9f9fe35d_21 e = outcome check_2e6d9f9fe35d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_21.context = .yes ∧ e.party check_2e6d9f9fe35d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_21.action = .yes ∧ qualification check_2e6d9f9fe35d_21 e = .yes :=
  review_iff check_2e6d9f9fe35d_21 e
example : tests check_2e6d9f9fe35d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十五条（节选）　公示期满，县级人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具应征公民入伍批准书，发给入伍通知书，建立新兵入伍档案，并及时通知其户籍所在地的户口登记机关。
适用语境与履行义务
-/
def check_2e6d9f9fe35d_25 : Rule :=
  ⟨"公示期满", "县级人民政府征兵办公室", "", "为批准服现役的应征公民办理入伍手续，开具应征公民入伍批准书，发给入伍通知书，建立新兵入伍档案，并及时通知其户籍所在地的户口登记机关", .duty⟩
theorem rule_2e6d9f9fe35d_25 (e : Evidence) :
    review check_2e6d9f9fe35d_25 e = outcome check_2e6d9f9fe35d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_25.context = .yes ∧ e.party check_2e6d9f9fe35d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_25.action = .yes ∧ qualification check_2e6d9f9fe35d_25 e = .yes :=
  review_iff check_2e6d9f9fe35d_25 e
example : tests check_2e6d9f9fe35d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十七条（节选）　新兵起运时，征集地人民政府应当组织欢送，新兵所在单位根据需要开展相关活动。
适用语境与履行义务
-/
def check_2e6d9f9fe35d_27 : Rule :=
  ⟨"新兵起运时", "征集地人民政府", "", "组织欢送，新兵所在单位根据需要开展相关活动", .duty⟩
theorem rule_2e6d9f9fe35d_27 (e : Evidence) :
    review check_2e6d9f9fe35d_27 e = outcome check_2e6d9f9fe35d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_27.context = .yes ∧ e.party check_2e6d9f9fe35d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_27.action = .yes ∧ qualification check_2e6d9f9fe35d_27 e = .yes :=
  review_iff check_2e6d9f9fe35d_27 e
example : tests check_2e6d9f9fe35d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第八条（节选）　志愿者应当具备民事行为能力。
适用语境与履行义务
-/
def check_2ee503995010_8 : Rule :=
  ⟨"志愿者", "志愿者", "", "具备民事行为能力", .duty⟩
theorem rule_2ee503995010_8 (e : Evidence) :
    review check_2ee503995010_8 e = outcome check_2ee503995010_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ee503995010_8.context = .yes ∧ e.party check_2ee503995010_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ee503995010_8.action = .yes ∧ qualification check_2ee503995010_8 e = .yes :=
  review_iff check_2ee503995010_8 e
example : tests check_2ee503995010_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十三条（节选）　任何组织和个人发现志愿者、志愿服务组织在志愿服务活动中有违法行为，可以向民政部门、其他有关部门或者志愿服务行业组织投诉、举报。
适用语境与选择办理
-/
def check_2ee503995010_23 : Rule :=
  ⟨"任何组织和个人发现志愿者、志愿服务组织在志愿服务活动中有违法行为", "任何组织和个人发现志愿者、志愿服务组织在志愿服务活动中有违法行为", "", "向民政部门、其他有关部门或者志愿服务行业组织投诉、举报", .choice⟩
theorem rule_2ee503995010_23 (e : Evidence) :
    review check_2ee503995010_23 e = outcome check_2ee503995010_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ee503995010_23.context = .yes ∧ e.party check_2ee503995010_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ee503995010_23.action = .yes ∧ qualification check_2ee503995010_23 e = .yes :=
  review_iff check_2ee503995010_23 e
example : tests check_2ee503995010_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
