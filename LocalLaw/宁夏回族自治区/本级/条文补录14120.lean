import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第六十三条（节选）　县级以上人民政府及其有关部门应当完善现代农村金融服务体系，综合运用风险补偿、贷款贴息、融资担保等方式引导金融机构拓展多元化金融服务，加大粮食和重要农产品生产、农业科技攻关、富民产业发展壮大、农村公共基础设施建设等领域的金融支持力度。
适用语境与履行义务
-/
def check_c19e42ea53c4_63 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "完善现代农村金融服务体系，综合运用风险补偿、贷款贴息、融资担保等方式引导金融机构拓展多元化金融服务，加大粮食和重要农产品生产、农业科技攻关、富民产业发展壮大、农村公共基础设施建设等领域的金融支持力度", .duty⟩
theorem rule_c19e42ea53c4_63 (e : Evidence) :
    review check_c19e42ea53c4_63 e = outcome check_c19e42ea53c4_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_63.context = .yes ∧ e.party check_c19e42ea53c4_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_63.action = .yes ∧ qualification check_c19e42ea53c4_63 e = .yes :=
  review_iff check_c19e42ea53c4_63 e
example : tests check_c19e42ea53c4_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十二条（节选）　被扣押的车辆、船舶、工具等设施或者财物依法解除行政强制措施后，交通运输综合行政执法机构应当立即退还。
限定方式与履行义务
-/
def check_8c9d85b768dd_22 : Rule :=
  ⟨"被扣押的车辆、船舶、工具等设施或者财物依法解除行政强制措施后", "交通运输综合行政执法机构", "立即", "退还", .duty⟩
theorem rule_8c9d85b768dd_22 (e : Evidence) :
    review check_8c9d85b768dd_22 e = outcome check_8c9d85b768dd_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9d85b768dd_22.context = .yes ∧ e.party check_8c9d85b768dd_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9d85b768dd_22.action = .yes ∧ qualification check_8c9d85b768dd_22 e = .yes :=
  review_iff check_8c9d85b768dd_22 e
example : tests check_8c9d85b768dd_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二条（节选）　自治区行政区域内的公民、法人和其他组织应当遵守本条例。
适用语境与履行义务
-/
def check_d5e54530b5b8_2 : Rule :=
  ⟨"自治区行政区域内的公民、法人和其他组织", "自治区行政区域内的公民、法人和其他组织", "", "遵守本条例", .duty⟩
theorem rule_d5e54530b5b8_2 (e : Evidence) :
    review check_d5e54530b5b8_2 e = outcome check_d5e54530b5b8_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_2.context = .yes ∧ e.party check_d5e54530b5b8_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_2.action = .yes ∧ qualification check_d5e54530b5b8_2 e = .yes :=
  review_iff check_d5e54530b5b8_2 e
example : tests check_d5e54530b5b8_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五条（节选）　工会、共青团、妇联和计划生育协会、私营企业协会等社会团体、企业事业单位，应当协助人民政府开展人口与计划生育工作。
适用语境与履行义务
-/
def check_d5e54530b5b8_5 : Rule :=
  ⟨"工会、共青团、妇联和计划生育协会、私营企业协会等社会团体、企业事业单位", "工会、共青团、妇联和计划生育协会、私营企业协会等社会团体、企业事业单位", "", "协助人民政府开展人口与计划生育工作", .duty⟩
theorem rule_d5e54530b5b8_5 (e : Evidence) :
    review check_d5e54530b5b8_5 e = outcome check_d5e54530b5b8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_5.context = .yes ∧ e.party check_d5e54530b5b8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_5.action = .yes ∧ qualification check_d5e54530b5b8_5 e = .yes :=
  review_iff check_d5e54530b5b8_5 e
example : tests check_d5e54530b5b8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十三条（节选）　一对夫妻可以生育三个子女。
适用语境与选择办理
-/
def check_d5e54530b5b8_23 : Rule :=
  ⟨"一对夫妻", "一对夫妻", "", "生育三个子女", .choice⟩
theorem rule_d5e54530b5b8_23 (e : Evidence) :
    review check_d5e54530b5b8_23 e = outcome check_d5e54530b5b8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_23.context = .yes ∧ e.party check_d5e54530b5b8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_23.action = .yes ∧ qualification check_d5e54530b5b8_23 e = .yes :=
  review_iff check_d5e54530b5b8_23 e
example : tests check_d5e54530b5b8_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十三条（节选）　对在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的计划生育家庭，县级以上人民政府应当按照规定给予老年补贴。
适用语境与履行义务
-/
def check_d5e54530b5b8_43 : Rule :=
  ⟨"对在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的计划生育家庭", "县级以上人民政府", "", "按照规定给予老年补贴", .duty⟩
theorem rule_d5e54530b5b8_43 (e : Evidence) :
    review check_d5e54530b5b8_43 e = outcome check_d5e54530b5b8_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_43.context = .yes ∧ e.party check_d5e54530b5b8_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_43.action = .yes ∧ qualification check_d5e54530b5b8_43 e = .yes :=
  review_iff check_d5e54530b5b8_43 e
example : tests check_d5e54530b5b8_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三条（节选）　人才市场活动应当遵守法律、法规和国家有关政策，坚持双向选择、公平竞争、诚实信用的原则。
适用语境与履行义务
-/
def check_16809ba9a83b_3 : Rule :=
  ⟨"人才市场活动", "人才市场活动", "", "遵守法律、法规和国家有关政策，坚持双向选择、公平竞争、诚实信用的原则", .duty⟩
theorem rule_16809ba9a83b_3 (e : Evidence) :
    review check_16809ba9a83b_3 e = outcome check_16809ba9a83b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_16809ba9a83b_3.context = .yes ∧ e.party check_16809ba9a83b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16809ba9a83b_3.action = .yes ∧ qualification check_16809ba9a83b_3 e = .yes :=
  review_iff check_16809ba9a83b_3 e
example : tests check_16809ba9a83b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第三条（节选）　人才资源开发应当尊重用人单位和人才个人的合理、真实意愿。
适用语境与履行义务
-/
def check_6375452b8989_3 : Rule :=
  ⟨"人才资源开发", "人才资源开发", "", "尊重用人单位和人才个人的合理、真实意愿", .duty⟩
theorem rule_6375452b8989_3 (e : Evidence) :
    review check_6375452b8989_3 e = outcome check_6375452b8989_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6375452b8989_3.context = .yes ∧ e.party check_6375452b8989_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6375452b8989_3.action = .yes ∧ qualification check_6375452b8989_3 e = .yes :=
  review_iff check_6375452b8989_3 e
example : tests check_6375452b8989_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第十四条（节选）　人才工作主管部门和政府有关部门，应当为海外高层次人才的引进做好相关服务工作。
适用语境与履行义务
-/
def check_6375452b8989_14 : Rule :=
  ⟨"人才工作主管部门和政府有关部门", "人才工作主管部门和政府有关部门", "", "为海外高层次人才的引进做好相关服务工作", .duty⟩
theorem rule_6375452b8989_14 (e : Evidence) :
    review check_6375452b8989_14 e = outcome check_6375452b8989_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6375452b8989_14.context = .yes ∧ e.party check_6375452b8989_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6375452b8989_14.action = .yes ∧ qualification check_6375452b8989_14 e = .yes :=
  review_iff check_6375452b8989_14 e
example : tests check_6375452b8989_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十五条（节选）　国家机关、社会团体、企业事业单位和其他组织应当保障本单位人才资源开发资金。
适用语境与履行义务
-/
def check_6375452b8989_25 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", "国家机关、社会团体、企业事业单位和其他组织", "", "保障本单位人才资源开发资金", .duty⟩
theorem rule_6375452b8989_25 (e : Evidence) :
    review check_6375452b8989_25 e = outcome check_6375452b8989_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6375452b8989_25.context = .yes ∧ e.party check_6375452b8989_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6375452b8989_25.action = .yes ∧ qualification check_6375452b8989_25 e = .yes :=
  review_iff check_6375452b8989_25 e
example : tests check_6375452b8989_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第七条（节选）　代表应当加强与原选举单位和群众的联系，通过走访、接待群众，参加视察、专题调研、执法检查、代表小组活动、列席常委会会议和原选举单位的人民代表大会会议等方式，了解本行政区域内的重要情况，听取原选举单位和群众的意见和要求，为提出建议、批评和意见做好准备。
适用语境与履行义务
-/
def check_8ced354526ef_7 : Rule :=
  ⟨"代表", "代表", "", "加强与原选举单位和群众的联系，通过走访、接待群众，参加视察、专题调研、执法检查、代表小组活动、列席常委会会议和原选举单位的人民代表大会会议等方式，了解本行政区域内的重要情况，听取原选举单位和群众的意见和要求，为提出建议、批评和意见做好准备", .duty⟩
theorem rule_8ced354526ef_7 (e : Evidence) :
    review check_8ced354526ef_7 e = outcome check_8ced354526ef_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_7.context = .yes ∧ e.party check_8ced354526ef_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_7.action = .yes ∧ qualification check_8ced354526ef_7 e = .yes :=
  review_iff check_8ced354526ef_7 e
example : tests check_8ced354526ef_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第九条（节选）　代表建议、批评和意见应当事由明确，内容详实，一事一议。
适用语境与履行义务
-/
def check_8ced354526ef_9 : Rule :=
  ⟨"代表建议、批评和意见", "代表建议、批评和意见", "", "事由明确，内容详实，一事一议", .duty⟩
theorem rule_8ced354526ef_9 (e : Evidence) :
    review check_8ced354526ef_9 e = outcome check_8ced354526ef_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_9.context = .yes ∧ e.party check_8ced354526ef_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_9.action = .yes ∧ qualification check_8ced354526ef_9 e = .yes :=
  review_iff check_8ced354526ef_9 e
example : tests check_8ced354526ef_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十四条（节选）　代表可以书面要求撤回本人提出的建议、批评和意见。
适用语境与选择办理
-/
def check_8ced354526ef_14 : Rule :=
  ⟨"代表", "代表", "", "书面要求撤回本人提出的建议、批评和意见", .choice⟩
theorem rule_8ced354526ef_14 (e : Evidence) :
    review check_8ced354526ef_14 e = outcome check_8ced354526ef_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_14.context = .yes ∧ e.party check_8ced354526ef_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_14.action = .yes ∧ qualification check_8ced354526ef_14 e = .yes :=
  review_iff check_8ced354526ef_14 e
example : tests check_8ced354526ef_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第十八条（节选）　未经协调同意，承办单位不得自行退回或者转办。
适用语境与禁止行为
-/
def check_8ced354526ef_18 : Rule :=
  ⟨"未经协调同意", "承办单位", "", "自行退回或者转办", .ban⟩
theorem rule_8ced354526ef_18 (e : Evidence) :
    review check_8ced354526ef_18 e = outcome check_8ced354526ef_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_18.context = .yes ∧ e.party check_8ced354526ef_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_18.action = .yes ∧ qualification check_8ced354526ef_18 e = .yes :=
  review_iff check_8ced354526ef_18 e
example : tests check_8ced354526ef_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十二条（节选）　重点督办建议、批评和意见办理答复后，承办单位应当及时向负责督办的自治区人民代表大会专门委员会和常委会工作机构报告重点督办建议、批评和意见的办理情况。
适用语境与履行义务
-/
def check_8ced354526ef_32 : Rule :=
  ⟨"重点督办建议、批评和意见办理答复后", "承办单位", "", "及时向负责督办的自治区人民代表大会专门委员会和常委会工作机构报告重点督办建议、批评和意见的办理情况", .duty⟩
theorem rule_8ced354526ef_32 (e : Evidence) :
    review check_8ced354526ef_32 e = outcome check_8ced354526ef_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_32.context = .yes ∧ e.party check_8ced354526ef_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_32.action = .yes ∧ qualification check_8ced354526ef_32 e = .yes :=
  review_iff check_8ced354526ef_32 e
example : tests check_8ced354526ef_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十三条（节选）　对办理工作中的重要情况和重大问题，应当及时向常委会主任会议报告。
限定方式与履行义务
-/
def check_8ced354526ef_33 : Rule :=
  ⟨"对办理工作中的重要情况和重大问题", "对办理工作中的重要情况和重大问题", "及时", "向常委会主任会议报告", .duty⟩
theorem rule_8ced354526ef_33 (e : Evidence) :
    review check_8ced354526ef_33 e = outcome check_8ced354526ef_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_33.context = .yes ∧ e.party check_8ced354526ef_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_33.action = .yes ∧ qualification check_8ced354526ef_33 e = .yes :=
  review_iff check_8ced354526ef_33 e
example : tests check_8ced354526ef_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十五条（节选）　自治区人大常委会可以组织代表对承办单位办理代表建议、批评和意见的工作情况开展专项检查。
适用语境与选择办理
-/
def check_8ced354526ef_35 : Rule :=
  ⟨"自治区人大常委会", "自治区人大常委会", "", "组织代表对承办单位办理代表建议、批评和意见的工作情况开展专项检查", .choice⟩
theorem rule_8ced354526ef_35 (e : Evidence) :
    review check_8ced354526ef_35 e = outcome check_8ced354526ef_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_35.context = .yes ∧ e.party check_8ced354526ef_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_35.action = .yes ∧ qualification check_8ced354526ef_35 e = .yes :=
  review_iff check_8ced354526ef_35 e
example : tests check_8ced354526ef_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十七条（节选）　主任会议认为必要时，可以决定将相关议题提请常委会会议审议。
适用语境与选择办理
-/
def check_8ced354526ef_37 : Rule :=
  ⟨"主任会议认为必要时", "主任会议认为必要时", "", "决定将相关议题提请常委会会议审议", .choice⟩
theorem rule_8ced354526ef_37 (e : Evidence) :
    review check_8ced354526ef_37 e = outcome check_8ced354526ef_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_37.context = .yes ∧ e.party check_8ced354526ef_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_37.action = .yes ∧ qualification check_8ced354526ef_37 e = .yes :=
  review_iff check_8ced354526ef_37 e
example : tests check_8ced354526ef_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第四十一条（节选）　承办单位办理代表建议、批评和意见工作情况应当纳入自治区机关和设区的市、县（市、区）效能目标管理考核范围。
适用语境与履行义务
-/
def check_8ced354526ef_41 : Rule :=
  ⟨"承办单位办理代表建议、批评和意见工作情况", "承办单位办理代表建议、批评和意见工作情况", "", "纳入自治区机关和设区的市、县（市、区）效能目标管理考核范围", .duty⟩
theorem rule_8ced354526ef_41 (e : Evidence) :
    review check_8ced354526ef_41 e = outcome check_8ced354526ef_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ced354526ef_41.context = .yes ∧ e.party check_8ced354526ef_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ced354526ef_41.action = .yes ∧ qualification check_8ced354526ef_41 e = .yes :=
  review_iff check_8ced354526ef_41 e
example : tests check_8ced354526ef_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二条（节选）　常务委员会任命的国家机关工作人员，在任期内应当保持相对稳定。
适用语境与履行义务
-/
def check_68a99bfa92ab_2 : Rule :=
  ⟨"常务委员会任命的国家机关工作人员", "在任期内", "", "保持相对稳定", .duty⟩
theorem rule_68a99bfa92ab_2 (e : Evidence) :
    review check_68a99bfa92ab_2 e = outcome check_68a99bfa92ab_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a99bfa92ab_2.context = .yes ∧ e.party check_68a99bfa92ab_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a99bfa92ab_2.action = .yes ∧ qualification check_68a99bfa92ab_2 e = .yes :=
  review_iff check_68a99bfa92ab_2 e
example : tests check_68a99bfa92ab_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十六条（节选）　常务委员会会议审议任免议案时，提名人或受委托人应当到会介绍情况，听取意见。
适用语境与履行义务
-/
def check_68a99bfa92ab_26 : Rule :=
  ⟨"常务委员会会议审议任免议案时", "提名人或受委托人", "", "到会介绍情况，听取意见", .duty⟩
theorem rule_68a99bfa92ab_26 (e : Evidence) :
    review check_68a99bfa92ab_26 e = outcome check_68a99bfa92ab_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a99bfa92ab_26.context = .yes ∧ e.party check_68a99bfa92ab_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a99bfa92ab_26.action = .yes ∧ qualification check_68a99bfa92ab_26 e = .yes :=
  review_iff check_68a99bfa92ab_26 e
example : tests check_68a99bfa92ab_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十八条（节选）　常务委员会会议在审议任命议案时，对常务委员会组成人员提出的或人民群众反映的被提名人的有关问题，经主任会议决定，提名人应当向当常务委员会作出书面或口头说明。
适用语境与履行义务
-/
def check_68a99bfa92ab_28 : Rule :=
  ⟨"常务委员会会议在审议任命议案时，对常务委员会组成人员提出的或人民群众反映的被提名人的有关问题，经主任会议决定", "提名人", "", "向当常务委员会作出书面或口头说明", .duty⟩
theorem rule_68a99bfa92ab_28 (e : Evidence) :
    review check_68a99bfa92ab_28 e = outcome check_68a99bfa92ab_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a99bfa92ab_28.context = .yes ∧ e.party check_68a99bfa92ab_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a99bfa92ab_28.action = .yes ∧ qualification check_68a99bfa92ab_28 e = .yes :=
  review_iff check_68a99bfa92ab_28 e
example : tests check_68a99bfa92ab_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十一条（节选）　提请常务委员会审议的撤销职务、批准罢免的议案，应当附有撤销和罢免其职务的理由和主要问题的材料。
适用语境与履行义务
-/
def check_68a99bfa92ab_31 : Rule :=
  ⟨"提请常务委员会审议的撤销职务、批准罢免的议案", "提请常务委员会审议的撤销职务、批准罢免的议案", "", "附有撤销和罢免其职务的理由和主要问题的材料", .duty⟩
theorem rule_68a99bfa92ab_31 (e : Evidence) :
    review check_68a99bfa92ab_31 e = outcome check_68a99bfa92ab_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a99bfa92ab_31.context = .yes ∧ e.party check_68a99bfa92ab_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a99bfa92ab_31.action = .yes ∧ qualification check_68a99bfa92ab_31 e = .yes :=
  review_iff check_68a99bfa92ab_31 e
example : tests check_68a99bfa92ab_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第三条（节选）　立法听证应当遵循公平、公正、公开和有序的原则。
适用语境与履行义务
-/
def check_56df9d197ce4_3 : Rule :=
  ⟨"立法听证", "立法听证", "", "遵循公平、公正、公开和有序的原则", .duty⟩
theorem rule_56df9d197ce4_3 (e : Evidence) :
    review check_56df9d197ce4_3 e = outcome check_56df9d197ce4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_56df9d197ce4_3.context = .yes ∧ e.party check_56df9d197ce4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56df9d197ce4_3.action = .yes ∧ qualification check_56df9d197ce4_3 e = .yes :=
  review_iff check_56df9d197ce4_3 e
example : tests check_56df9d197ce4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十条（节选）　立法听证会应当公开举行，并允许新闻媒体报道。
适用语境与履行义务
-/
def check_56df9d197ce4_10 : Rule :=
  ⟨"立法听证会", "立法听证会", "", "公开举行，并允许新闻媒体报道", .duty⟩
theorem rule_56df9d197ce4_10 (e : Evidence) :
    review check_56df9d197ce4_10 e = outcome check_56df9d197ce4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_56df9d197ce4_10.context = .yes ∧ e.party check_56df9d197ce4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56df9d197ce4_10.action = .yes ∧ qualification check_56df9d197ce4_10 e = .yes :=
  review_iff check_56df9d197ce4_10 e
example : tests check_56df9d197ce4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第五条（节选）　常务委员会组成人员应当坚持以人民为中心，践行全过程人民民主，维护人民根本利益和共同意志，全心全意为人民服务，维护社会公平正义，自觉接受人民监督。
适用语境与履行义务
-/
def check_f1655069e720_5 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "坚持以人民为中心，践行全过程人民民主，维护人民根本利益和共同意志，全心全意为人民服务，维护社会公平正义，自觉接受人民监督", .duty⟩
theorem rule_f1655069e720_5 (e : Evidence) :
    review check_f1655069e720_5 e = outcome check_f1655069e720_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_5.context = .yes ∧ e.party check_f1655069e720_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_5.action = .yes ∧ qualification check_f1655069e720_5 e = .yes :=
  review_iff check_f1655069e720_5 e
example : tests check_f1655069e720_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第六条（节选）　常务委员会组成人员应当忠于宪法，模范遵守宪法和法律，维护宪法权威，维护社会主义法治的统一、尊严和权威，实施依法治区战略，加快法治宁夏建设。
适用语境与履行义务
-/
def check_f1655069e720_6 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "忠于宪法，模范遵守宪法和法律，维护宪法权威，维护社会主义法治的统一、尊严和权威，实施依法治区战略，加快法治宁夏建设", .duty⟩
theorem rule_f1655069e720_6 (e : Evidence) :
    review check_f1655069e720_6 e = outcome check_f1655069e720_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_6.context = .yes ∧ e.party check_f1655069e720_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_6.action = .yes ∧ qualification check_f1655069e720_6 e = .yes :=
  review_iff check_f1655069e720_6 e
example : tests check_f1655069e720_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第七条（节选）　常务委员会组成人员应当坚持民主集中制原则，充分发扬民主，集体行使职权，集体决定问题。
适用语境与履行义务
-/
def check_f1655069e720_7 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "坚持民主集中制原则，充分发扬民主，集体行使职权，集体决定问题", .duty⟩
theorem rule_f1655069e720_7 (e : Evidence) :
    review check_f1655069e720_7 e = outcome check_f1655069e720_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_7.context = .yes ∧ e.party check_f1655069e720_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_7.action = .yes ∧ qualification check_f1655069e720_7 e = .yes :=
  review_iff check_f1655069e720_7 e
example : tests check_f1655069e720_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第八条（节选）　常务委员会组成人员应当认真履职，恪尽职守，担当作为，践行初心使命。
适用语境与履行义务
-/
def check_f1655069e720_8 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "认真履职，恪尽职守，担当作为，践行初心使命", .duty⟩
theorem rule_f1655069e720_8 (e : Evidence) :
    review check_f1655069e720_8 e = outcome check_f1655069e720_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_8.context = .yes ∧ e.party check_f1655069e720_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_8.action = .yes ∧ qualification check_f1655069e720_8 e = .yes :=
  review_iff check_f1655069e720_8 e
example : tests check_f1655069e720_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第九条（节选）　常务委员会组成人员应当严格遵守政治纪律和政治规矩，贯彻落实中央八项规定及其实施细则精神，加强作风建设，坚持实事求是，反对形式主义、官僚主义。
适用语境与履行义务
-/
def check_f1655069e720_9 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "严格遵守政治纪律和政治规矩，贯彻落实中央八项规定及其实施细则精神，加强作风建设，坚持实事求是，反对形式主义、官僚主义", .duty⟩
theorem rule_f1655069e720_9 (e : Evidence) :
    review check_f1655069e720_9 e = outcome check_f1655069e720_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_9.context = .yes ∧ e.party check_f1655069e720_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_9.action = .yes ∧ qualification check_f1655069e720_9 e = .yes :=
  review_iff check_f1655069e720_9 e
example : tests check_f1655069e720_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第十九条（节选）　常务委员会组成人员应当加强和改进调查研究，深入实际、深入基层、深入群众，努力掌握实情、找准问题，使各项工作接地气、察民情、聚民智、惠民生。
适用语境与履行义务
-/
def check_f1655069e720_19 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "加强和改进调查研究，深入实际、深入基层、深入群众，努力掌握实情、找准问题，使各项工作接地气、察民情、聚民智、惠民生", .duty⟩
theorem rule_f1655069e720_19 (e : Evidence) :
    review check_f1655069e720_19 e = outcome check_f1655069e720_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_19.context = .yes ∧ e.party check_f1655069e720_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_19.action = .yes ∧ qualification check_f1655069e720_19 e = .yes :=
  review_iff check_f1655069e720_19 e
example : tests check_f1655069e720_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第二十二条（节选）　常务委员会组成人员在外事活动中，应当模范遵守外事纪律，维护国家尊严和利益。
适用语境与履行义务
-/
def check_f1655069e720_22 : Rule :=
  ⟨"常务委员会组成人员在外事活动中", "常务委员会组成人员在外事活动中", "", "模范遵守外事纪律，维护国家尊严和利益", .duty⟩
theorem rule_f1655069e720_22 (e : Evidence) :
    review check_f1655069e720_22 e = outcome check_f1655069e720_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_22.context = .yes ∧ e.party check_f1655069e720_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_22.action = .yes ∧ qualification check_f1655069e720_22 e = .yes :=
  review_iff check_f1655069e720_22 e
example : tests check_f1655069e720_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第二十三条（节选）　常务委员会组成人员应当积极宣传和践行人民代表大会制度，讲好中国民主故事、中国法治故事。
适用语境与履行义务
-/
def check_f1655069e720_23 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "积极宣传和践行人民代表大会制度，讲好中国民主故事、中国法治故事", .duty⟩
theorem rule_f1655069e720_23 (e : Evidence) :
    review check_f1655069e720_23 e = outcome check_f1655069e720_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1655069e720_23.context = .yes ∧ e.party check_f1655069e720_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1655069e720_23.action = .yes ∧ qualification check_f1655069e720_23 e = .yes :=
  review_iff check_f1655069e720_23 e
example : tests check_f1655069e720_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十一条（节选）　常务委员会举行会议时，自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院的负责人应当列席会议。
适用语境与履行义务
-/
def check_aff1184042ef_11 : Rule :=
  ⟨"常务委员会举行会议时", "自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院的负责人", "", "列席会议", .duty⟩
theorem rule_aff1184042ef_11 (e : Evidence) :
    review check_aff1184042ef_11 e = outcome check_aff1184042ef_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_11.context = .yes ∧ e.party check_aff1184042ef_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_11.action = .yes ∧ qualification check_aff1184042ef_11 e = .yes :=
  review_iff check_aff1184042ef_11 e
example : tests check_aff1184042ef_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十二条（节选）　遇有特殊情况，主任会议可以决定调整列席人员的范围。
适用语境与选择办理
-/
def check_aff1184042ef_12 : Rule :=
  ⟨"遇有特殊情况", "主任会议", "", "决定调整列席人员的范围", .choice⟩
theorem rule_aff1184042ef_12 (e : Evidence) :
    review check_aff1184042ef_12 e = outcome check_aff1184042ef_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_12.context = .yes ∧ e.party check_aff1184042ef_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_12.action = .yes ∧ qualification check_aff1184042ef_12 e = .yes :=
  review_iff check_aff1184042ef_12 e
example : tests check_aff1184042ef_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十一条（节选）　有关委员会的审查意见应当印发常务委员会会议。
适用语境与履行义务
-/
def check_aff1184042ef_21 : Rule :=
  ⟨"有关委员会的审查意见", "有关委员会的审查意见", "", "印发常务委员会会议", .duty⟩
theorem rule_aff1184042ef_21 (e : Evidence) :
    review check_aff1184042ef_21 e = outcome check_aff1184042ef_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_21.context = .yes ∧ e.party check_aff1184042ef_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_21.action = .yes ∧ qualification check_aff1184042ef_21 e = .yes :=
  review_iff check_aff1184042ef_21 e
example : tests check_aff1184042ef_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十三条（节选）　对列入常务委员会会议议程的议案，提出议案的机关、自治区人民代表大会有关专门委员会、常务委员会的工作委员会或者办公厅应当提供有关资料。
适用语境与履行义务
-/
def check_aff1184042ef_23 : Rule :=
  ⟨"对列入常务委员会会议议程的议案", "提出议案的机关、自治区人民代表大会有关专门委员会、常务委员会的工作委员会或者办公厅", "", "提供有关资料", .duty⟩
theorem rule_aff1184042ef_23 (e : Evidence) :
    review check_aff1184042ef_23 e = outcome check_aff1184042ef_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_23.context = .yes ∧ e.party check_aff1184042ef_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_23.action = .yes ∧ qualification check_aff1184042ef_23 e = .yes :=
  review_iff check_aff1184042ef_23 e
example : tests check_aff1184042ef_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十四条（节选）　内容相关联的议案可以合并说明。
适用语境与选择办理
-/
def check_aff1184042ef_24 : Rule :=
  ⟨"内容相关联的议案", "内容相关联的议案", "", "合并说明", .choice⟩
theorem rule_aff1184042ef_24 (e : Evidence) :
    review check_aff1184042ef_24 e = outcome check_aff1184042ef_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_24.context = .yes ∧ e.party check_aff1184042ef_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_24.action = .yes ∧ qualification check_aff1184042ef_24 e = .yes :=
  review_iff check_aff1184042ef_24 e
example : tests check_aff1184042ef_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十五条（节选）　提出议案的机关负责人可以在常务委员会全体会议、联组会议上对议案作补充说明。
适用语境与选择办理
-/
def check_aff1184042ef_25 : Rule :=
  ⟨"提出议案的机关负责人", "提出议案的机关负责人", "", "在常务委员会全体会议、联组会议上对议案作补充说明", .choice⟩
theorem rule_aff1184042ef_25 (e : Evidence) :
    review check_aff1184042ef_25 e = outcome check_aff1184042ef_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_25.context = .yes ∧ e.party check_aff1184042ef_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_25.action = .yes ∧ qualification check_aff1184042ef_25 e = .yes :=
  review_iff check_aff1184042ef_25 e
example : tests check_aff1184042ef_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十九条（节选）　常务委员会全体会议听取执法检查报告时，应当由执法检查组组长作报告或者委托副组长作报告。
适用语境与履行义务
-/
def check_aff1184042ef_29 : Rule :=
  ⟨"常务委员会全体会议听取执法检查报告时", "常务委员会全体会议听取执法检查报告时", "", "由执法检查组组长作报告或者委托副组长作报告", .duty⟩
theorem rule_aff1184042ef_29 (e : Evidence) :
    review check_aff1184042ef_29 e = outcome check_aff1184042ef_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_29.context = .yes ∧ e.party check_aff1184042ef_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_29.action = .yes ∧ qualification check_aff1184042ef_29 e = .yes :=
  review_iff check_aff1184042ef_29 e
example : tests check_aff1184042ef_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十三条（节选）　常务委员会分组会议、联组会议对议案或者有关的工作报告进行审议时，自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院应当派有关负责人到会，听取意见，回答询问。
适用语境与履行义务
-/
def check_aff1184042ef_33 : Rule :=
  ⟨"常务委员会分组会议、联组会议对议案或者有关的工作报告进行审议时", "自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院", "", "派有关负责人到会，听取意见，回答询问", .duty⟩
theorem rule_aff1184042ef_33 (e : Evidence) :
    review check_aff1184042ef_33 e = outcome check_aff1184042ef_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_33.context = .yes ∧ e.party check_aff1184042ef_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_33.action = .yes ∧ qualification check_aff1184042ef_33 e = .yes :=
  review_iff check_aff1184042ef_33 e
example : tests check_aff1184042ef_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十五条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就特定问题开展调研询问。
适用语境与选择办理
-/
def check_aff1184042ef_35 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托", "专门委员会", "", "就特定问题开展调研询问", .choice⟩
theorem rule_aff1184042ef_35 (e : Evidence) :
    review check_aff1184042ef_35 e = outcome check_aff1184042ef_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_35.context = .yes ∧ e.party check_aff1184042ef_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_35.action = .yes ∧ qualification check_aff1184042ef_35 e = .yes :=
  review_iff check_aff1184042ef_35 e
example : tests check_aff1184042ef_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第四十二条（节选）　在常务委员会全体会议表决各项决定草案时，应当宣读决定草案。
适用语境与履行义务
-/
def check_aff1184042ef_42 : Rule :=
  ⟨"在常务委员会全体会议表决各项决定草案时", "在常务委员会全体会议表决各项决定草案时", "", "宣读决定草案", .duty⟩
theorem rule_aff1184042ef_42 (e : Evidence) :
    review check_aff1184042ef_42 e = outcome check_aff1184042ef_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_aff1184042ef_42.context = .yes ∧ e.party check_aff1184042ef_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aff1184042ef_42.action = .yes ∧ qualification check_aff1184042ef_42 e = .yes :=
  review_iff check_aff1184042ef_42 e
example : tests check_aff1184042ef_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十七条（节选）　人民调解员开展调解工作应当持证上岗并佩戴全国统一的人民调解员徽章。
适用语境与履行义务
-/
def check_ccf5c4647fde_17 : Rule :=
  ⟨"人民调解员开展调解工作", "人民调解员开展调解工作", "", "持证上岗并佩戴全国统一的人民调解员徽章", .duty⟩
theorem rule_ccf5c4647fde_17 (e : Evidence) :
    review check_ccf5c4647fde_17 e = outcome check_ccf5c4647fde_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf5c4647fde_17.context = .yes ∧ e.party check_ccf5c4647fde_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf5c4647fde_17.action = .yes ∧ qualification check_ccf5c4647fde_17 e = .yes :=
  review_iff check_ccf5c4647fde_17 e
example : tests check_ccf5c4647fde_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十条（节选）　人民法院审理涉及调解协议书的民事案件时，人民调解委员会应当予以配合。
适用语境与履行义务
-/
def check_ccf5c4647fde_30 : Rule :=
  ⟨"人民法院审理涉及调解协议书的民事案件时", "人民调解委员会", "", "予以配合", .duty⟩
theorem rule_ccf5c4647fde_30 (e : Evidence) :
    review check_ccf5c4647fde_30 e = outcome check_ccf5c4647fde_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf5c4647fde_30.context = .yes ∧ e.party check_ccf5c4647fde_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf5c4647fde_30.action = .yes ∧ qualification check_ccf5c4647fde_30 e = .yes :=
  review_iff check_ccf5c4647fde_30 e
example : tests check_ccf5c4647fde_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第五条（节选）　经营者进行价格活动，应当遵循公平、合法、诚信原则。
适用语境与履行义务
-/
def check_3496d91579d0_5 : Rule :=
  ⟨"经营者进行价格活动", "经营者进行价格活动", "", "遵循公平、合法、诚信原则", .duty⟩
theorem rule_3496d91579d0_5 (e : Evidence) :
    review check_3496d91579d0_5 e = outcome check_3496d91579d0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3496d91579d0_5.context = .yes ∧ e.party check_3496d91579d0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3496d91579d0_5.action = .yes ∧ qualification check_3496d91579d0_5 e = .yes :=
  review_iff check_3496d91579d0_5 e
example : tests check_3496d91579d0_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第十二条（节选）　经营者通过网络、广播、电视、电话、邮购等方式销售商品，应当注明或者说明运输费用、配送方式、价款支付方式、优惠方式等有关情况。
适用语境与履行义务
-/
def check_3496d91579d0_12 : Rule :=
  ⟨"经营者通过网络、广播、电视、电话、邮购等方式销售商品", "经营者通过网络、广播、电视、电话、邮购等方式销售商品", "", "注明或者说明运输费用、配送方式、价款支付方式、优惠方式等有关情况", .duty⟩
theorem rule_3496d91579d0_12 (e : Evidence) :
    review check_3496d91579d0_12 e = outcome check_3496d91579d0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3496d91579d0_12.context = .yes ∧ e.party check_3496d91579d0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3496d91579d0_12.action = .yes ∧ qualification check_3496d91579d0_12 e = .yes :=
  review_iff check_3496d91579d0_12 e
example : tests check_3496d91579d0_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第十五条（节选）　自治区定价目录应当根据经济社会发展情况适时调整。
适用语境与履行义务
-/
def check_3496d91579d0_15 : Rule :=
  ⟨"自治区定价目录", "自治区定价目录", "", "根据经济社会发展情况适时调整", .duty⟩
theorem rule_3496d91579d0_15 (e : Evidence) :
    review check_3496d91579d0_15 e = outcome check_3496d91579d0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3496d91579d0_15.context = .yes ∧ e.party check_3496d91579d0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3496d91579d0_15.action = .yes ∧ qualification check_3496d91579d0_15 e = .yes :=
  review_iff check_3496d91579d0_15 e
example : tests check_3496d91579d0_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第十六条（节选）　制定、调整政府指导价或者政府定价，应当以商品和服务的合理成本、市场供求状况、社会承受能力等因素为依据，并有利于节约资源、保护环境和促进技术创新。
适用语境与履行义务
-/
def check_3496d91579d0_16 : Rule :=
  ⟨"制定、调整政府指导价或者政府定价", "制定、调整政府指导价或者政府定价", "", "以商品和服务的合理成本、市场供求状况、社会承受能力等因素为依据，并有利于节约资源、保护环境和促进技术创新", .duty⟩
theorem rule_3496d91579d0_16 (e : Evidence) :
    review check_3496d91579d0_16 e = outcome check_3496d91579d0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3496d91579d0_16.context = .yes ∧ e.party check_3496d91579d0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3496d91579d0_16.action = .yes ∧ qualification check_3496d91579d0_16 e = .yes :=
  review_iff check_3496d91579d0_16 e
example : tests check_3496d91579d0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第十九条（节选）　制定、调整列入价格听证目录范围的商品和服务价格，应当组织听证。
适用语境与履行义务
-/
def check_3496d91579d0_19 : Rule :=
  ⟨"制定、调整列入价格听证目录范围的商品和服务价格", "制定、调整列入价格听证目录范围的商品和服务价格", "", "组织听证", .duty⟩
theorem rule_3496d91579d0_19 (e : Evidence) :
    review check_3496d91579d0_19 e = outcome check_3496d91579d0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3496d91579d0_19.context = .yes ∧ e.party check_3496d91579d0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3496d91579d0_19.action = .yes ∧ qualification check_3496d91579d0_19 e = .yes :=
  review_iff check_3496d91579d0_19 e
example : tests check_3496d91579d0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十五条（节选）　关系国计民生的重要商品和服务价格显著上涨或者有可能显著上涨时，自治区人民政府可以对部分价格采取限定差价率或者利润率、规定限价、实行提价申报制度和调价备案制度等价格干预措施，并报国务院备案。
适用语境与选择办理
-/
def check_3496d91579d0_25 : Rule :=
  ⟨"关系国计民生的重要商品和服务价格显著上涨或者有可能显著上涨时", "自治区人民政府", "", "对部分价格采取限定差价率或者利润率、规定限价、实行提价申报制度和调价备案制度等价格干预措施，并报国务院备案", .choice⟩
theorem rule_3496d91579d0_25 (e : Evidence) :
    review check_3496d91579d0_25 e = outcome check_3496d91579d0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3496d91579d0_25.context = .yes ∧ e.party check_3496d91579d0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3496d91579d0_25.action = .yes ∧ qualification check_3496d91579d0_25 e = .yes :=
  review_iff check_3496d91579d0_25 e
example : tests check_3496d91579d0_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第五条（节选）　企业应当建立职工（代表）大会制度。
适用语境与履行义务
-/
def check_aa984d44aca1_5 : Rule :=
  ⟨"企业", "企业", "", "建立职工（代表）大会制度", .duty⟩
theorem rule_aa984d44aca1_5 (e : Evidence) :
    review check_aa984d44aca1_5 e = outcome check_aa984d44aca1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_5.context = .yes ∧ e.party check_aa984d44aca1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_5.action = .yes ∧ qualification check_aa984d44aca1_5 e = .yes :=
  review_iff check_aa984d44aca1_5 e
example : tests check_aa984d44aca1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十五条（节选）　职工（代表）大会闭会期间需要解决的重要问题，企业工会可以召集职工代表团（组）长和专门委员会（小组）负责人联席会议，协商处理，并向下一次职工代表大会报告予以确认。
适用语境与选择办理
-/
def check_aa984d44aca1_15 : Rule :=
  ⟨"职工（代表）大会闭会期间需要解决的重要问题", "企业工会", "", "召集职工代表团（组）长和专门委员会（小组）负责人联席会议，协商处理，并向下一次职工代表大会报告予以确认", .choice⟩
theorem rule_aa984d44aca1_15 (e : Evidence) :
    review check_aa984d44aca1_15 e = outcome check_aa984d44aca1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_15.context = .yes ∧ e.party check_aa984d44aca1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_15.action = .yes ∧ qualification check_aa984d44aca1_15 e = .yes :=
  review_iff check_aa984d44aca1_15 e
example : tests check_aa984d44aca1_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十六条（节选）　企业应当保证职工（代表）大会及其工作机构日常工作所需经费，所需经费在企业管理费中列支。
适用语境与履行义务
-/
def check_aa984d44aca1_16 : Rule :=
  ⟨"企业", "企业", "", "保证职工（代表）大会及其工作机构日常工作所需经费，所需经费在企业管理费中列支", .duty⟩
theorem rule_aa984d44aca1_16 (e : Evidence) :
    review check_aa984d44aca1_16 e = outcome check_aa984d44aca1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_16.context = .yes ∧ e.party check_aa984d44aca1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_16.action = .yes ∧ qualification check_aa984d44aca1_16 e = .yes :=
  review_iff check_aa984d44aca1_16 e
example : tests check_aa984d44aca1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十九条（节选）　双方首席协商代表可以书面委托本企业以外的律师等专业人士作为本方协商代表。
限定方式与选择办理
-/
def check_aa984d44aca1_19 : Rule :=
  ⟨"双方首席协商代表", "双方首席协商代表", "书面", "委托本企业以外的律师等专业人士作为本方协商代表", .choice⟩
theorem rule_aa984d44aca1_19 (e : Evidence) :
    review check_aa984d44aca1_19 e = outcome check_aa984d44aca1_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_19.context = .yes ∧ e.party check_aa984d44aca1_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_19.action = .yes ∧ qualification check_aa984d44aca1_19 e = .yes :=
  review_iff check_aa984d44aca1_19 e
example : tests check_aa984d44aca1_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十一条（节选）　企业应当保证职工协商代表履行代表职责必要的工作时间。
适用语境与履行义务
-/
def check_aa984d44aca1_21 : Rule :=
  ⟨"企业", "企业", "", "保证职工协商代表履行代表职责必要的工作时间", .duty⟩
theorem rule_aa984d44aca1_21 (e : Evidence) :
    review check_aa984d44aca1_21 e = outcome check_aa984d44aca1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_21.context = .yes ∧ e.party check_aa984d44aca1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_21.action = .yes ∧ qualification check_aa984d44aca1_21 e = .yes :=
  review_iff check_aa984d44aca1_21 e
example : tests check_aa984d44aca1_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十六条（节选）　合同期满前六十日内，双方应当依照本条例的规定重新签订职工工资专项集体合同，并提交人力资源和社会保障行政主管部门审查。
适用语境与履行义务
-/
def check_aa984d44aca1_26 : Rule :=
  ⟨"合同期满前六十日内", "双方", "", "依照本条例的规定重新签订职工工资专项集体合同，并提交人力资源和社会保障行政主管部门审查", .duty⟩
theorem rule_aa984d44aca1_26 (e : Evidence) :
    review check_aa984d44aca1_26 e = outcome check_aa984d44aca1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_26.context = .yes ∧ e.party check_aa984d44aca1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_26.action = .yes ∧ qualification check_aa984d44aca1_26 e = .yes :=
  review_iff check_aa984d44aca1_26 e
example : tests check_aa984d44aca1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十四条（节选）　地方总工会和产业工会依法对企业实行民主管理情况进行监督时，企业应当如实提供相关资料和说明。
适用语境与履行义务
-/
def check_aa984d44aca1_34 : Rule :=
  ⟨"地方总工会和产业工会依法对企业实行民主管理情况进行监督时", "企业", "", "如实提供相关资料和说明", .duty⟩
theorem rule_aa984d44aca1_34 (e : Evidence) :
    review check_aa984d44aca1_34 e = outcome check_aa984d44aca1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa984d44aca1_34.context = .yes ∧ e.party check_aa984d44aca1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa984d44aca1_34.action = .yes ∧ qualification check_aa984d44aca1_34 e = .yes :=
  review_iff check_aa984d44aca1_34 e
example : tests check_aa984d44aca1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四条（节选）　优化营商环境应当坚持市场化、法治化、国际化、便利化，以市场主体需求为导向，优化市场环境、政务环境、法治环境，营造稳定、公平、透明、可预期的良好营商环境。
适用语境与履行义务
-/
def check_5c38f80eb4a8_4 : Rule :=
  ⟨"优化营商环境", "优化营商环境", "", "坚持市场化、法治化、国际化、便利化，以市场主体需求为导向，优化市场环境、政务环境、法治环境，营造稳定、公平、透明、可预期的良好营商环境", .duty⟩
theorem rule_5c38f80eb4a8_4 (e : Evidence) :
    review check_5c38f80eb4a8_4 e = outcome check_5c38f80eb4a8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_4.context = .yes ∧ e.party check_5c38f80eb4a8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_4.action = .yes ∧ qualification check_5c38f80eb4a8_4 e = .yes :=
  review_iff check_5c38f80eb4a8_4 e
example : tests check_5c38f80eb4a8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第八条（节选）　各级人民政府和有关部门、新闻媒体应当做好优化营商环境的法律、法规、政策措施和经验成果的宣传，营造良好的营商舆论氛围。
适用语境与履行义务
-/
def check_5c38f80eb4a8_8 : Rule :=
  ⟨"各级人民政府和有关部门、新闻媒体", "各级人民政府和有关部门、新闻媒体", "", "做好优化营商环境的法律、法规、政策措施和经验成果的宣传，营造良好的营商舆论氛围", .duty⟩
theorem rule_5c38f80eb4a8_8 (e : Evidence) :
    review check_5c38f80eb4a8_8 e = outcome check_5c38f80eb4a8_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_8.context = .yes ∧ e.party check_5c38f80eb4a8_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_8.action = .yes ∧ qualification check_5c38f80eb4a8_8 e = .yes :=
  review_iff check_5c38f80eb4a8_8 e
example : tests check_5c38f80eb4a8_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十八条（节选）　各级人民政府和有关部门应当依托国家和自治区建立的在线监管系统，加强监管信息的整合共享，提升监管规范化、精准化、智能化水平。
适用语境与履行义务
-/
def check_5c38f80eb4a8_58 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "", "依托国家和自治区建立的在线监管系统，加强监管信息的整合共享，提升监管规范化、精准化、智能化水平", .duty⟩
theorem rule_5c38f80eb4a8_58 (e : Evidence) :
    review check_5c38f80eb4a8_58 e = outcome check_5c38f80eb4a8_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_58.context = .yes ∧ e.party check_5c38f80eb4a8_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_58.action = .yes ∧ qualification check_5c38f80eb4a8_58 e = .yes :=
  review_iff check_5c38f80eb4a8_58 e
example : tests check_5c38f80eb4a8_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十三条（节选）　地方性法规、政府规章、行政规范性文件的制定主体应当公布文件目录及文本，方便市场主体查阅。
适用语境与履行义务
-/
def check_5c38f80eb4a8_63 : Rule :=
  ⟨"地方性法规、政府规章、行政规范性文件的制定主体", "地方性法规、政府规章、行政规范性文件的制定主体", "", "公布文件目录及文本，方便市场主体查阅", .duty⟩
theorem rule_5c38f80eb4a8_63 (e : Evidence) :
    review check_5c38f80eb4a8_63 e = outcome check_5c38f80eb4a8_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_63.context = .yes ∧ e.party check_5c38f80eb4a8_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_63.action = .yes ∧ qualification check_5c38f80eb4a8_63 e = .yes :=
  review_iff check_5c38f80eb4a8_63 e
example : tests check_5c38f80eb4a8_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当按照职责做好体育相关工作。
适用语境与履行义务
-/
def check_d998ad322815_5 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "", "按照职责做好体育相关工作", .duty⟩
theorem rule_d998ad322815_5 (e : Evidence) :
    review check_d998ad322815_5 e = outcome check_d998ad322815_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d998ad322815_5.context = .yes ∧ e.party check_d998ad322815_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d998ad322815_5.action = .yes ∧ qualification check_d998ad322815_5 e = .yes :=
  review_iff check_d998ad322815_5 e
example : tests check_d998ad322815_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十三条（节选）　预留的供热设施建设用地，任何单位和个人不得侵占或者擅自改变用途。
适用语境与禁止行为
-/
def check_99fc5d1f9424_13 : Rule :=
  ⟨"预留的供热设施建设用地", "任何单位和个人", "", "侵占或者擅自改变用途", .ban⟩
theorem rule_99fc5d1f9424_13 (e : Evidence) :
    review check_99fc5d1f9424_13 e = outcome check_99fc5d1f9424_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_99fc5d1f9424_13.context = .yes ∧ e.party check_99fc5d1f9424_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99fc5d1f9424_13.action = .yes ∧ qualification check_99fc5d1f9424_13 e = .yes :=
  review_iff check_99fc5d1f9424_13 e
example : tests check_99fc5d1f9424_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十四条（节选）　抢修后，现场人员应当在抢修单上签字。
适用语境与履行义务
-/
def check_99fc5d1f9424_44 : Rule :=
  ⟨"抢修后", "现场人员", "", "在抢修单上签字", .duty⟩
theorem rule_99fc5d1f9424_44 (e : Evidence) :
    review check_99fc5d1f9424_44 e = outcome check_99fc5d1f9424_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_99fc5d1f9424_44.context = .yes ∧ e.party check_99fc5d1f9424_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99fc5d1f9424_44.action = .yes ∧ qualification check_99fc5d1f9424_44 e = .yes :=
  review_iff check_99fc5d1f9424_44 e
example : tests check_99fc5d1f9424_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十九条（节选）　因电力紧缺或者超负荷运行需要限电的，供电企业应当按照电力行政主管部门确定的限电序位进行限电，并通知用户。
适用语境与履行义务
-/
def check_83a6481c4672_19 : Rule :=
  ⟨"因电力紧缺或者超负荷运行需要限电的", "供电企业", "", "按照电力行政主管部门确定的限电序位进行限电，并通知用户", .duty⟩
theorem rule_83a6481c4672_19 (e : Evidence) :
    review check_83a6481c4672_19 e = outcome check_83a6481c4672_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_19.context = .yes ∧ e.party check_83a6481c4672_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_19.action = .yes ∧ qualification check_83a6481c4672_19 e = .yes :=
  review_iff check_83a6481c4672_19 e
example : tests check_83a6481c4672_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第二十四条（节选）　用户应当按照用电计量装置记录的用电量和价格行政主管部门批准的电价交付电费。
适用语境与履行义务
-/
def check_83a6481c4672_24 : Rule :=
  ⟨"用户", "用户", "", "按照用电计量装置记录的用电量和价格行政主管部门批准的电价交付电费", .duty⟩
theorem rule_83a6481c4672_24 (e : Evidence) :
    review check_83a6481c4672_24 e = outcome check_83a6481c4672_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_24.context = .yes ∧ e.party check_83a6481c4672_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_24.action = .yes ∧ qualification check_83a6481c4672_24 e = .yes :=
  review_iff check_83a6481c4672_24 e
example : tests check_83a6481c4672_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十条（节选）　建设项目电力资源配置应当符合自治区能源发展规划。
适用语境与履行义务
-/
def check_83a6481c4672_40 : Rule :=
  ⟨"建设项目电力资源配置", "建设项目电力资源配置", "", "符合自治区能源发展规划", .duty⟩
theorem rule_83a6481c4672_40 (e : Evidence) :
    review check_83a6481c4672_40 e = outcome check_83a6481c4672_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_83a6481c4672_40.context = .yes ∧ e.party check_83a6481c4672_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83a6481c4672_40.action = .yes ∧ qualification check_83a6481c4672_40 e = .yes :=
  review_iff check_83a6481c4672_40 e
example : tests check_83a6481c4672_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第六条（节选）　自治区人民政府应当加强科技协同创新，发挥东西部科技合作机制的引导带动作用，推动自治区内高等院校、研究开发机构、企业与东部地区各类创新主体建立科技成果转化合作关系，拓宽合作领域和渠道，提升自治区科技创新能力和科技成果转化水平。
适用语境与履行义务
-/
def check_5b27dbb86639_6 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "加强科技协同创新，发挥东西部科技合作机制的引导带动作用，推动自治区内高等院校、研究开发机构、企业与东部地区各类创新主体建立科技成果转化合作关系，拓宽合作领域和渠道，提升自治区科技创新能力和科技成果转化水平", .duty⟩
theorem rule_5b27dbb86639_6 (e : Evidence) :
    review check_5b27dbb86639_6 e = outcome check_5b27dbb86639_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b27dbb86639_6.context = .yes ∧ e.party check_5b27dbb86639_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b27dbb86639_6.action = .yes ∧ qualification check_5b27dbb86639_6 e = .yes :=
  review_iff check_5b27dbb86639_6 e
example : tests check_5b27dbb86639_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十七条（节选）　国内外高层次人才及其创新团队带技术、带成果、带项目在自治区内依法进行科技成果转化的，县级以上人民政府及有关部门应当给予项目安排、基金扶持、股权投资、税收减免等支持，并在科技成果奖励、转化收益分配等方面，享受自治区人才政策。
适用语境与履行义务
-/
def check_5b27dbb86639_27 : Rule :=
  ⟨"国内外高层次人才及其创新团队带技术、带成果、带项目在自治区内依法进行科技成果转化的", "县级以上人民政府及有关部门", "", "给予项目安排、基金扶持、股权投资、税收减免等支持，并在科技成果奖励、转化收益分配等方面，享受自治区人才政策", .duty⟩
theorem rule_5b27dbb86639_27 (e : Evidence) :
    review check_5b27dbb86639_27 e = outcome check_5b27dbb86639_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b27dbb86639_27.context = .yes ∧ e.party check_5b27dbb86639_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b27dbb86639_27.action = .yes ∧ qualification check_5b27dbb86639_27 e = .yes :=
  review_iff check_5b27dbb86639_27 e
example : tests check_5b27dbb86639_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十二条（节选）　高等院校、中等职业学校、中小学校、幼儿园应当设置阅读场所和设施，配备阅读指导教师，开设阅读课程，组织阅读教学，开展校园阅读活动。
适用语境与履行义务
-/
def check_3627bc34ca93_22 : Rule :=
  ⟨"高等院校、中等职业学校、中小学校、幼儿园", "高等院校、中等职业学校、中小学校、幼儿园", "", "设置阅读场所和设施，配备阅读指导教师，开设阅读课程，组织阅读教学，开展校园阅读活动", .duty⟩
theorem rule_3627bc34ca93_22 (e : Evidence) :
    review check_3627bc34ca93_22 e = outcome check_3627bc34ca93_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3627bc34ca93_22.context = .yes ∧ e.party check_3627bc34ca93_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3627bc34ca93_22.action = .yes ∧ qualification check_3627bc34ca93_22 e = .yes :=
  review_iff check_3627bc34ca93_22 e
example : tests check_3627bc34ca93_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十七条（节选）　自治区新闻出版管理部门应当制定全民阅读指标评价体系，定期开展全民阅读调查，发布全民阅读报告，评估全民阅读发展水平。
适用语境与履行义务
-/
def check_3627bc34ca93_27 : Rule :=
  ⟨"自治区新闻出版管理部门", "自治区新闻出版管理部门", "", "制定全民阅读指标评价体系，定期开展全民阅读调查，发布全民阅读报告，评估全民阅读发展水平", .duty⟩
theorem rule_3627bc34ca93_27 (e : Evidence) :
    review check_3627bc34ca93_27 e = outcome check_3627bc34ca93_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3627bc34ca93_27.context = .yes ∧ e.party check_3627bc34ca93_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3627bc34ca93_27.action = .yes ∧ qualification check_3627bc34ca93_27 e = .yes :=
  review_iff check_3627bc34ca93_27 e
example : tests check_3627bc34ca93_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第三十四条（节选）　公共图书馆应当设置盲文阅读、盲人有声阅读专区或者专座，配备有声图书，提供无障碍阅读服务。
适用语境与履行义务
-/
def check_c500cf2f13d9_34 : Rule :=
  ⟨"公共图书馆", "公共图书馆", "", "设置盲文阅读、盲人有声阅读专区或者专座，配备有声图书，提供无障碍阅读服务", .duty⟩
theorem rule_c500cf2f13d9_34 (e : Evidence) :
    review check_c500cf2f13d9_34 e = outcome check_c500cf2f13d9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c500cf2f13d9_34.context = .yes ∧ e.party check_c500cf2f13d9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c500cf2f13d9_34.action = .yes ∧ qualification check_c500cf2f13d9_34 e = .yes :=
  review_iff check_c500cf2f13d9_34 e
example : tests check_c500cf2f13d9_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十一条（节选）　举报人及有关人员因举报受到打击报复的，有权向有关国家机关控告。
适用语境与行使权利
-/
def check_f69ec1744fd5_11 : Rule :=
  ⟨"举报人及有关人员因举报受到打击报复的", "举报人及有关人员因举报受到打击报复的", "", "向有关国家机关控告", .right⟩
theorem rule_f69ec1744fd5_11 (e : Evidence) :
    review check_f69ec1744fd5_11 e = outcome check_f69ec1744fd5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f69ec1744fd5_11.context = .yes ∧ e.party check_f69ec1744fd5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f69ec1744fd5_11.action = .yes ∧ qualification check_f69ec1744fd5_11 e = .yes :=
  review_iff check_f69ec1744fd5_11 e
example : tests check_f69ec1744fd5_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第九条（节选）　公证机构冠名、设立、分立、合并或者变更相关事项、负责人任职等应当符合《中华人民共和国公证法》及国家有关规定。
适用语境与履行义务
-/
def check_84a55c1379d8_9 : Rule :=
  ⟨"公证机构冠名、设立、分立、合并或者变更相关事项、负责人任职等", "公证机构冠名、设立、分立、合并或者变更相关事项、负责人任职等", "", "符合《中华人民共和国公证法》及国家有关规定", .duty⟩
theorem rule_84a55c1379d8_9 (e : Evidence) :
    review check_84a55c1379d8_9 e = outcome check_84a55c1379d8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_84a55c1379d8_9.context = .yes ∧ e.party check_84a55c1379d8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84a55c1379d8_9.action = .yes ∧ qualification check_84a55c1379d8_9 e = .yes :=
  review_iff check_84a55c1379d8_9 e
example : tests check_84a55c1379d8_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十九条（节选）　公证员依法执业，受法律保护，任何单位和个人不得非法干预。
适用语境与禁止行为
-/
def check_84a55c1379d8_19 : Rule :=
  ⟨"公证员依法执业，受法律保护", "任何单位和个人", "", "非法干预", .ban⟩
theorem rule_84a55c1379d8_19 (e : Evidence) :
    review check_84a55c1379d8_19 e = outcome check_84a55c1379d8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_84a55c1379d8_19.context = .yes ∧ e.party check_84a55c1379d8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84a55c1379d8_19.action = .yes ∧ qualification check_84a55c1379d8_19 e = .yes :=
  review_iff check_84a55c1379d8_19 e
example : tests check_84a55c1379d8_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十四条（节选）　公证员、公证机构的其他工作人员不得代理当事人在本公证机构申请办理公证事项。
适用语境与禁止行为
-/
def check_84a55c1379d8_24 : Rule :=
  ⟨"公证员、公证机构的其他工作人员", "公证员、公证机构的其他工作人员", "", "代理当事人在本公证机构申请办理公证事项", .ban⟩
theorem rule_84a55c1379d8_24 (e : Evidence) :
    review check_84a55c1379d8_24 e = outcome check_84a55c1379d8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_84a55c1379d8_24.context = .yes ∧ e.party check_84a55c1379d8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84a55c1379d8_24.action = .yes ∧ qualification check_84a55c1379d8_24 e = .yes :=
  review_iff check_84a55c1379d8_24 e
example : tests check_84a55c1379d8_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十五条（节选）　申请办理公证的当事人应当向公证机构如实说明申请公证事项的有关情况，提供真实、合法的证明材料。
适用语境与履行义务
-/
def check_84a55c1379d8_25 : Rule :=
  ⟨"申请办理公证的当事人", "申请办理公证的当事人", "", "向公证机构如实说明申请公证事项的有关情况，提供真实、合法的证明材料", .duty⟩
theorem rule_84a55c1379d8_25 (e : Evidence) :
    review check_84a55c1379d8_25 e = outcome check_84a55c1379d8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_84a55c1379d8_25.context = .yes ∧ e.party check_84a55c1379d8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84a55c1379d8_25.action = .yes ∧ qualification check_84a55c1379d8_25 e = .yes :=
  review_iff check_84a55c1379d8_25 e
example : tests check_84a55c1379d8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十三条（节选）　任何单位或者个人发现公证活动中有违法行为，可以向司法行政部门或者公证协会投诉、举报。
适用语境与选择办理
-/
def check_84a55c1379d8_33 : Rule :=
  ⟨"任何单位或者个人发现公证活动中有违法行为", "任何单位或者个人发现公证活动中有违法行为", "", "向司法行政部门或者公证协会投诉、举报", .choice⟩
theorem rule_84a55c1379d8_33 (e : Evidence) :
    review check_84a55c1379d8_33 e = outcome check_84a55c1379d8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_84a55c1379d8_33.context = .yes ∧ e.party check_84a55c1379d8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84a55c1379d8_33.action = .yes ∧ qualification check_84a55c1379d8_33 e = .yes :=
  review_iff check_84a55c1379d8_33 e
example : tests check_84a55c1379d8_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四条（节选）　公路路政管理应当遵循管养一体，综合治理，预防为主，依法治路的原则。
适用语境与履行义务
-/
def check_1db3dfbe6d54_4 : Rule :=
  ⟨"公路路政管理", "公路路政管理", "", "遵循管养一体，综合治理，预防为主，依法治路的原则", .duty⟩
theorem rule_1db3dfbe6d54_4 (e : Evidence) :
    review check_1db3dfbe6d54_4 e = outcome check_1db3dfbe6d54_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1db3dfbe6d54_4.context = .yes ∧ e.party check_1db3dfbe6d54_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1db3dfbe6d54_4.action = .yes ∧ qualification check_1db3dfbe6d54_4 e = .yes :=
  review_iff check_1db3dfbe6d54_4 e
example : tests check_1db3dfbe6d54_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第五条（节选）　各级人民政府应当加强对公路路政管理工作的领导，采取有力措施，扶持、促进公路建设，加强对公路的保护。
适用语境与履行义务
-/
def check_1db3dfbe6d54_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强对公路路政管理工作的领导，采取有力措施，扶持、促进公路建设，加强对公路的保护", .duty⟩
theorem rule_1db3dfbe6d54_5 (e : Evidence) :
    review check_1db3dfbe6d54_5 e = outcome check_1db3dfbe6d54_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1db3dfbe6d54_5.context = .yes ∧ e.party check_1db3dfbe6d54_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1db3dfbe6d54_5.action = .yes ∧ qualification check_1db3dfbe6d54_5 e = .yes :=
  review_iff check_1db3dfbe6d54_5 e
example : tests check_1db3dfbe6d54_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第六条（节选）　公路、公路用地和公路附属设施（以下统称公路路产）受法律保护，任何单位和个人不得侵占和破坏。
适用语境与禁止行为
-/
def check_1db3dfbe6d54_6 : Rule :=
  ⟨"公路、公路用地和公路附属设施（以下统称公路路产）受法律保护", "任何单位和个人", "", "侵占和破坏", .ban⟩
theorem rule_1db3dfbe6d54_6 (e : Evidence) :
    review check_1db3dfbe6d54_6 e = outcome check_1db3dfbe6d54_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1db3dfbe6d54_6.context = .yes ∧ e.party check_1db3dfbe6d54_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1db3dfbe6d54_6.action = .yes ∧ qualification check_1db3dfbe6d54_6 e = .yes :=
  review_iff check_1db3dfbe6d54_6 e
example : tests check_1db3dfbe6d54_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十一条（节选）　任何单位和个人不得损坏、擅自移动、涂改公路标志、标线、测桩、界碑、护栏等公路附属设施。
适用语境与禁止行为
-/
def check_1db3dfbe6d54_21 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "损坏、擅自移动、涂改公路标志、标线、测桩、界碑、护栏等公路附属设施", .ban⟩
theorem rule_1db3dfbe6d54_21 (e : Evidence) :
    review check_1db3dfbe6d54_21 e = outcome check_1db3dfbe6d54_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1db3dfbe6d54_21.context = .yes ∧ e.party check_1db3dfbe6d54_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1db3dfbe6d54_21.action = .yes ∧ qualification check_1db3dfbe6d54_21 e = .yes :=
  review_iff check_1db3dfbe6d54_21 e
example : tests check_1db3dfbe6d54_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第二十五条（节选）　造成公路损坏的，责任者应当及时报告公路管理机构，并接受公路管理机构的现场调查处理。
适用语境与履行义务
-/
def check_1db3dfbe6d54_25 : Rule :=
  ⟨"造成公路损坏的", "责任者", "", "及时报告公路管理机构，并接受公路管理机构的现场调查处理", .duty⟩
theorem rule_1db3dfbe6d54_25 (e : Evidence) :
    review check_1db3dfbe6d54_25 e = outcome check_1db3dfbe6d54_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1db3dfbe6d54_25.context = .yes ∧ e.party check_1db3dfbe6d54_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1db3dfbe6d54_25.action = .yes ∧ qualification check_1db3dfbe6d54_25 e = .yes :=
  review_iff check_1db3dfbe6d54_25 e
example : tests check_1db3dfbe6d54_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第二条（节选）　在自然保护区内从事与自然保护区建设、保护和管理活动有关的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_e8e069265bd5_2 : Rule :=
  ⟨"在自然保护区内从事与自然保护区建设、保护和管理活动有关的单位和个人", "在自然保护区内从事与自然保护区建设、保护和管理活动有关的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_e8e069265bd5_2 (e : Evidence) :
    review check_e8e069265bd5_2 e = outcome check_e8e069265bd5_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8e069265bd5_2.context = .yes ∧ e.party check_e8e069265bd5_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8e069265bd5_2.action = .yes ∧ qualification check_e8e069265bd5_2 e = .yes :=
  review_iff check_e8e069265bd5_2 e
example : tests check_e8e069265bd5_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第七条（节选）　家庭成员应当尊重、关心、照料老年人。
适用语境与履行义务
-/
def check_89febef5e369_7 : Rule :=
  ⟨"家庭成员", "家庭成员", "", "尊重、关心、照料老年人", .duty⟩
theorem rule_89febef5e369_7 (e : Evidence) :
    review check_89febef5e369_7 e = outcome check_89febef5e369_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_89febef5e369_7.context = .yes ∧ e.party check_89febef5e369_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89febef5e369_7.action = .yes ∧ qualification check_89febef5e369_7 e = .yes :=
  review_iff check_89febef5e369_7 e
example : tests check_89febef5e369_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第九条（节选）　县级以上人民政府在制定城乡总体规划、控制性详细规划时，应当按照规定和标准，分区分级规划安排养老服务设施用地。
适用语境与履行义务
-/
def check_89febef5e369_9 : Rule :=
  ⟨"县级以上人民政府在制定城乡总体规划、控制性详细规划时", "县级以上人民政府在制定城乡总体规划、控制性详细规划时", "", "按照规定和标准，分区分级规划安排养老服务设施用地", .duty⟩
theorem rule_89febef5e369_9 (e : Evidence) :
    review check_89febef5e369_9 e = outcome check_89febef5e369_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_89febef5e369_9.context = .yes ∧ e.party check_89febef5e369_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89febef5e369_9.action = .yes ∧ qualification check_89febef5e369_9 e = .yes :=
  review_iff check_89febef5e369_9 e
example : tests check_89febef5e369_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十四条（节选）　国有公益性用地应当安排部分用地作为养老服务设施建设用地，并纳入国有建设用地供应计划。
适用语境与履行义务
-/
def check_89febef5e369_34 : Rule :=
  ⟨"国有公益性用地", "国有公益性用地", "", "安排部分用地作为养老服务设施建设用地，并纳入国有建设用地供应计划", .duty⟩
theorem rule_89febef5e369_34 (e : Evidence) :
    review check_89febef5e369_34 e = outcome check_89febef5e369_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_89febef5e369_34.context = .yes ∧ e.party check_89febef5e369_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89febef5e369_34.action = .yes ∧ qualification check_89febef5e369_34 e = .yes :=
  review_iff check_89febef5e369_34 e
example : tests check_89febef5e369_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第九条（节选）　推广者应当对推广行为负责。
适用语境与履行义务
-/
def check_7e82613b92be_9 : Rule :=
  ⟨"推广者", "推广者", "", "对推广行为负责", .duty⟩
theorem rule_7e82613b92be_9 (e : Evidence) :
    review check_7e82613b92be_9 e = outcome check_7e82613b92be_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e82613b92be_9.context = .yes ∧ e.party check_7e82613b92be_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e82613b92be_9.action = .yes ∧ qualification check_7e82613b92be_9 e = .yes :=
  review_iff check_7e82613b92be_9 e
example : tests check_7e82613b92be_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十二条（节选）　农业机械生产者、销售者应当对其生产、销售的农业机械产品质量负责。
适用语境与履行义务
-/
def check_7e82613b92be_12 : Rule :=
  ⟨"农业机械生产者、销售者", "农业机械生产者、销售者", "", "对其生产、销售的农业机械产品质量负责", .duty⟩
theorem rule_7e82613b92be_12 (e : Evidence) :
    review check_7e82613b92be_12 e = outcome check_7e82613b92be_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e82613b92be_12.context = .yes ∧ e.party check_7e82613b92be_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e82613b92be_12.action = .yes ∧ qualification check_7e82613b92be_12 e = .yes :=
  review_iff check_7e82613b92be_12 e
example : tests check_7e82613b92be_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二条（节选）　在自治区行政区域内从事农业机械使用操作以及安全监督管理等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_d56eaefacec4_2 : Rule :=
  ⟨"在自治区行政区域内从事农业机械使用操作以及安全监督管理等活动", "在自治区行政区域内从事农业机械使用操作以及安全监督管理等活动", "", "遵守本条例", .duty⟩
theorem rule_d56eaefacec4_2 (e : Evidence) :
    review check_d56eaefacec4_2 e = outcome check_d56eaefacec4_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_d56eaefacec4_2.context = .yes ∧ e.party check_d56eaefacec4_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d56eaefacec4_2.action = .yes ∧ qualification check_d56eaefacec4_2 e = .yes :=
  review_iff check_d56eaefacec4_2 e
example : tests check_d56eaefacec4_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第七条（节选）　拖拉机、联合收割机投入使用前，其所有人应当向县级以上人民政府农业机械化主管部门申请登记。
适用语境与履行义务
-/
def check_d56eaefacec4_7 : Rule :=
  ⟨"拖拉机、联合收割机投入使用前", "其所有人", "", "向县级以上人民政府农业机械化主管部门申请登记", .duty⟩
theorem rule_d56eaefacec4_7 (e : Evidence) :
    review check_d56eaefacec4_7 e = outcome check_d56eaefacec4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d56eaefacec4_7.context = .yes ∧ e.party check_d56eaefacec4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d56eaefacec4_7.action = .yes ∧ qualification check_d56eaefacec4_7 e = .yes :=
  review_iff check_d56eaefacec4_7 e
example : tests check_d56eaefacec4_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二十七条（节选）　县级以上人民政府农业机械化主管部门应当建立健全农业机械安全生产责任制。
适用语境与履行义务
-/
def check_d56eaefacec4_27 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "县级以上人民政府农业机械化主管部门", "", "建立健全农业机械安全生产责任制", .duty⟩
theorem rule_d56eaefacec4_27 (e : Evidence) :
    review check_d56eaefacec4_27 e = outcome check_d56eaefacec4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d56eaefacec4_27.context = .yes ∧ e.party check_d56eaefacec4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d56eaefacec4_27.action = .yes ∧ qualification check_d56eaefacec4_27 e = .yes :=
  review_iff check_d56eaefacec4_27 e
example : tests check_d56eaefacec4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第二十九条（节选）　农业机械安全监督管理执法人员进行安全监督检查时，应当佩戴统一标志，出示行政执法证件。
适用语境与履行义务
-/
def check_d56eaefacec4_29 : Rule :=
  ⟨"农业机械安全监督管理执法人员进行安全监督检查时", "农业机械安全监督管理执法人员进行安全监督检查时", "", "佩戴统一标志，出示行政执法证件", .duty⟩
theorem rule_d56eaefacec4_29 (e : Evidence) :
    review check_d56eaefacec4_29 e = outcome check_d56eaefacec4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d56eaefacec4_29.context = .yes ∧ e.party check_d56eaefacec4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d56eaefacec4_29.action = .yes ∧ qualification check_d56eaefacec4_29 e = .yes :=
  review_iff check_d56eaefacec4_29 e
example : tests check_d56eaefacec4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三条（节选）　农村公路发展应当遵循统筹规划、合理布局、保护环境以及建设与养护并重的原则。
适用语境与履行义务
-/
def check_3fc55f51e8dd_3 : Rule :=
  ⟨"农村公路发展", "农村公路发展", "", "遵循统筹规划、合理布局、保护环境以及建设与养护并重的原则", .duty⟩
theorem rule_3fc55f51e8dd_3 (e : Evidence) :
    review check_3fc55f51e8dd_3 e = outcome check_3fc55f51e8dd_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fc55f51e8dd_3.context = .yes ∧ e.party check_3fc55f51e8dd_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fc55f51e8dd_3.action = .yes ∧ qualification check_3fc55f51e8dd_3 e = .yes :=
  review_iff check_3fc55f51e8dd_3 e
example : tests check_3fc55f51e8dd_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第八条（节选）　农村公路规划的编制应当以空间规划为依据，与国民经济和社会发展规划、土地利用总体规划相协调，与国道、省道规划和乡（镇）规划、村庄规划相衔接，与农村客运发展规划、旅游规划相适应。
适用语境与履行义务
-/
def check_3fc55f51e8dd_8 : Rule :=
  ⟨"农村公路规划的编制", "农村公路规划的编制", "", "以空间规划为依据，与国民经济和社会发展规划、土地利用总体规划相协调，与国道、省道规划和乡（镇）规划、村庄规划相衔接，与农村客运发展规划、旅游规划相适应", .duty⟩
theorem rule_3fc55f51e8dd_8 (e : Evidence) :
    review check_3fc55f51e8dd_8 e = outcome check_3fc55f51e8dd_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fc55f51e8dd_8.context = .yes ∧ e.party check_3fc55f51e8dd_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fc55f51e8dd_8.action = .yes ∧ qualification check_3fc55f51e8dd_8 e = .yes :=
  review_iff check_3fc55f51e8dd_8 e
example : tests check_3fc55f51e8dd_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十五条（节选）　农村公路的运营应当坚持城乡统筹、以城带乡、城乡一体、客货并举、运邮结合的原则。
适用语境与履行义务
-/
def check_3fc55f51e8dd_25 : Rule :=
  ⟨"农村公路的运营", "农村公路的运营", "", "坚持城乡统筹、以城带乡、城乡一体、客货并举、运邮结合的原则", .duty⟩
theorem rule_3fc55f51e8dd_25 (e : Evidence) :
    review check_3fc55f51e8dd_25 e = outcome check_3fc55f51e8dd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fc55f51e8dd_25.context = .yes ∧ e.party check_3fc55f51e8dd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fc55f51e8dd_25.action = .yes ∧ qualification check_3fc55f51e8dd_25 e = .yes :=
  review_iff check_3fc55f51e8dd_25 e
example : tests check_3fc55f51e8dd_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十六条（节选）　农村公路的运营应当执行国家标准、行业标准和地方标准。
适用语境与履行义务
-/
def check_3fc55f51e8dd_26 : Rule :=
  ⟨"农村公路的运营", "农村公路的运营", "", "执行国家标准、行业标准和地方标准", .duty⟩
theorem rule_3fc55f51e8dd_26 (e : Evidence) :
    review check_3fc55f51e8dd_26 e = outcome check_3fc55f51e8dd_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fc55f51e8dd_26.context = .yes ∧ e.party check_3fc55f51e8dd_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fc55f51e8dd_26.action = .yes ∧ qualification check_3fc55f51e8dd_26 e = .yes :=
  review_iff check_3fc55f51e8dd_26 e
example : tests check_3fc55f51e8dd_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十三条（节选）　农村公路建设、养护资金实行统一管理，专款专用，任何单位和个人不得挤占、挪用和截留。
适用语境与禁止行为
-/
def check_3fc55f51e8dd_33 : Rule :=
  ⟨"农村公路建设、养护资金实行统一管理，专款专用", "任何单位和个人", "", "挤占、挪用和截留", .ban⟩
theorem rule_3fc55f51e8dd_33 (e : Evidence) :
    review check_3fc55f51e8dd_33 e = outcome check_3fc55f51e8dd_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fc55f51e8dd_33.context = .yes ∧ e.party check_3fc55f51e8dd_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fc55f51e8dd_33.action = .yes ∧ qualification check_3fc55f51e8dd_33 e = .yes :=
  review_iff check_3fc55f51e8dd_33 e
example : tests check_3fc55f51e8dd_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第十九条（节选）　违约方支付违约金和赔偿金后，对方要求继续履行承包合同的，应当继续履行。
适用语境与履行义务
-/
def check_5a3e4f3f5065_19 : Rule :=
  ⟨"违约方支付违约金和赔偿金后，对方要求继续履行承包合同的", "违约方支付违约金和赔偿金后，对方要求继续履行承包合同的", "", "继续履行", .duty⟩
theorem rule_5a3e4f3f5065_19 (e : Evidence) :
    review check_5a3e4f3f5065_19 e = outcome check_5a3e4f3f5065_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a3e4f3f5065_19.context = .yes ∧ e.party check_5a3e4f3f5065_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a3e4f3f5065_19.action = .yes ∧ qualification check_5a3e4f3f5065_19 e = .yes :=
  review_iff check_5a3e4f3f5065_19 e
example : tests check_5a3e4f3f5065_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
