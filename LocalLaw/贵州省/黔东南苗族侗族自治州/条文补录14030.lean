import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四条（节选）　㵲阳河流域的管理保护应当遵循绿色发展、保护优先、统筹兼顾、合理利用的原则。
适用语境与履行义务
-/
def check_5a1b3fc336a1_4 : Rule :=
  ⟨"㵲阳河流域的管理保护", "㵲阳河流域的管理保护", "", "遵循绿色发展、保护优先、统筹兼顾、合理利用的原则", .duty⟩
theorem rule_5a1b3fc336a1_4 (e : Evidence) :
    review check_5a1b3fc336a1_4 e = outcome check_5a1b3fc336a1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_4.context = .yes ∧ e.party check_5a1b3fc336a1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_4.action = .yes ∧ qualification check_5a1b3fc336a1_4 e = .yes :=
  review_iff check_5a1b3fc336a1_4 e
example : tests check_5a1b3fc336a1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十六条（节选）　㵲阳河流域水资源应当优先满足生活用水，兼顾生产、生态用水以及旅游发展等需要，维持干支流合理水位。
适用语境与履行义务
-/
def check_5a1b3fc336a1_16 : Rule :=
  ⟨"㵲阳河流域水资源", "㵲阳河流域水资源", "", "优先满足生活用水，兼顾生产、生态用水以及旅游发展等需要，维持干支流合理水位", .duty⟩
theorem rule_5a1b3fc336a1_16 (e : Evidence) :
    review check_5a1b3fc336a1_16 e = outcome check_5a1b3fc336a1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_16.context = .yes ∧ e.party check_5a1b3fc336a1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_16.action = .yes ∧ qualification check_5a1b3fc336a1_16 e = .yes :=
  review_iff check_5a1b3fc336a1_16 e
example : tests check_5a1b3fc336a1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十条（节选）　㵲阳河流域内新建、改建、扩建建设项目，建设单位应当组织进行建设项目生态环境影响评价和制定水土保持方案，并报相关行政主管部门审批。
适用语境与履行义务
-/
def check_5a1b3fc336a1_20 : Rule :=
  ⟨"㵲阳河流域内新建、改建、扩建建设项目", "建设单位", "", "组织进行建设项目生态环境影响评价和制定水土保持方案，并报相关行政主管部门审批", .duty⟩
theorem rule_5a1b3fc336a1_20 (e : Evidence) :
    review check_5a1b3fc336a1_20 e = outcome check_5a1b3fc336a1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_20.context = .yes ∧ e.party check_5a1b3fc336a1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_20.action = .yes ∧ qualification check_5a1b3fc336a1_20 e = .yes :=
  review_iff check_5a1b3fc336a1_20 e
example : tests check_5a1b3fc336a1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十九条（节选）　未经依法批准，不得在㵲阳河干流、支流新建、改建、扩建蓄水、取水工程。
适用语境与禁止行为
-/
def check_5a1b3fc336a1_29 : Rule :=
  ⟨"未经依法批准", "未经依法批准", "", "在㵲阳河干流、支流新建、改建、扩建蓄水、取水工程", .ban⟩
theorem rule_5a1b3fc336a1_29 (e : Evidence) :
    review check_5a1b3fc336a1_29 e = outcome check_5a1b3fc336a1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_29.context = .yes ∧ e.party check_5a1b3fc336a1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_29.action = .yes ∧ qualification check_5a1b3fc336a1_29 e = .yes :=
  review_iff check_5a1b3fc336a1_29 e
example : tests check_5a1b3fc336a1_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十四条（节选）　在雨水、污水分流地区，新区建设和老城区改造不得将雨水管网、污水管网相互混接。
适用语境与禁止行为
-/
def check_5a1b3fc336a1_44 : Rule :=
  ⟨"在雨水、污水分流地区", "新区建设和老城区改造", "", "将雨水管网、污水管网相互混接", .ban⟩
theorem rule_5a1b3fc336a1_44 (e : Evidence) :
    review check_5a1b3fc336a1_44 e = outcome check_5a1b3fc336a1_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_44.context = .yes ∧ e.party check_5a1b3fc336a1_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_44.action = .yes ∧ qualification check_5a1b3fc336a1_44 e = .yes :=
  review_iff check_5a1b3fc336a1_44 e
example : tests check_5a1b3fc336a1_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五十条（节选）　州、流域内县级人民政府应当组织对本行政区域内的㵲阳河严重污染河段进行清淤和治理。
适用语境与履行义务
-/
def check_5a1b3fc336a1_50 : Rule :=
  ⟨"州、流域内县级人民政府", "州、流域内县级人民政府", "", "组织对本行政区域内的㵲阳河严重污染河段进行清淤和治理", .duty⟩
theorem rule_5a1b3fc336a1_50 (e : Evidence) :
    review check_5a1b3fc336a1_50 e = outcome check_5a1b3fc336a1_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a1b3fc336a1_50.context = .yes ∧ e.party check_5a1b3fc336a1_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a1b3fc336a1_50.action = .yes ∧ qualification check_5a1b3fc336a1_50 e = .yes :=
  review_iff check_5a1b3fc336a1_50 e
example : tests check_5a1b3fc336a1_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三条（节选）　乡村清洁应当遵循政府主导、村民自主、社会参与、多元投入、注重实效、因地制宜的原则。
适用语境与履行义务
-/
def check_1b92b0c33d88_3 : Rule :=
  ⟨"乡村清洁", "乡村清洁", "", "遵循政府主导、村民自主、社会参与、多元投入、注重实效、因地制宜的原则", .duty⟩
theorem rule_1b92b0c33d88_3 (e : Evidence) :
    review check_1b92b0c33d88_3 e = outcome check_1b92b0c33d88_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b92b0c33d88_3.context = .yes ∧ e.party check_1b92b0c33d88_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b92b0c33d88_3.action = .yes ∧ qualification check_1b92b0c33d88_3 e = .yes :=
  review_iff check_1b92b0c33d88_3 e
example : tests check_1b92b0c33d88_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十二条（节选）　村（居）民在新建、改建住房时，应当配套建设卫生厕所。
适用语境与履行义务
-/
def check_1b92b0c33d88_12 : Rule :=
  ⟨"村（居）民在新建、改建住房时", "村（居）民在新建、改建住房时", "", "配套建设卫生厕所", .duty⟩
theorem rule_1b92b0c33d88_12 (e : Evidence) :
    review check_1b92b0c33d88_12 e = outcome check_1b92b0c33d88_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b92b0c33d88_12.context = .yes ∧ e.party check_1b92b0c33d88_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b92b0c33d88_12.action = .yes ∧ qualification check_1b92b0c33d88_12 e = .yes :=
  review_iff check_1b92b0c33d88_12 e
example : tests check_1b92b0c33d88_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十一条（节选）　自然村寨、社区可以根据村规民约和实际情况划设禽、畜禁养区和放养区。
适用语境与选择办理
-/
def check_1b92b0c33d88_21 : Rule :=
  ⟨"自然村寨、社区", "自然村寨、社区", "", "根据村规民约和实际情况划设禽、畜禁养区和放养区", .choice⟩
theorem rule_1b92b0c33d88_21 (e : Evidence) :
    review check_1b92b0c33d88_21 e = outcome check_1b92b0c33d88_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b92b0c33d88_21.context = .yes ∧ e.party check_1b92b0c33d88_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b92b0c33d88_21.action = .yes ∧ qualification check_1b92b0c33d88_21 e = .yes :=
  review_iff check_1b92b0c33d88_21 e
example : tests check_1b92b0c33d88_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十五条（节选）　经村（居）民会议或者村民代表会议讨论决定，村（居）民委员会可以从村（居）集体经济收益中提取一定比例用于本辖区范围内的日常卫生保洁。
适用语境与选择办理
-/
def check_1b92b0c33d88_25 : Rule :=
  ⟨"经村（居）民会议或者村民代表会议讨论决定", "村（居）民委员会", "", "从村（居）集体经济收益中提取一定比例用于本辖区范围内的日常卫生保洁", .choice⟩
theorem rule_1b92b0c33d88_25 (e : Evidence) :
    review check_1b92b0c33d88_25 e = outcome check_1b92b0c33d88_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b92b0c33d88_25.context = .yes ∧ e.party check_1b92b0c33d88_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b92b0c33d88_25.action = .yes ∧ qualification check_1b92b0c33d88_25 e = .yes :=
  review_iff check_1b92b0c33d88_25 e
example : tests check_1b92b0c33d88_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二条（节选）　在月亮山梯田保护区域内活动的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_97375c274624_2 : Rule :=
  ⟨"在月亮山梯田保护区域内活动的单位和个人", "在月亮山梯田保护区域内活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_97375c274624_2 (e : Evidence) :
    review check_97375c274624_2 e = outcome check_97375c274624_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_97375c274624_2.context = .yes ∧ e.party check_97375c274624_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97375c274624_2.action = .yes ∧ qualification check_97375c274624_2 e = .yes :=
  review_iff check_97375c274624_2 e
example : tests check_97375c274624_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十条（节选）　自治州和从江县、榕江县人民政府可以对在月亮山梯田保护工作中作出突出贡献的单位和个人给予奖励。
适用语境与选择办理
-/
def check_97375c274624_10 : Rule :=
  ⟨"自治州和从江县、榕江县人民政府", "自治州和从江县、榕江县人民政府", "", "对在月亮山梯田保护工作中作出突出贡献的单位和个人给予奖励", .choice⟩
theorem rule_97375c274624_10 (e : Evidence) :
    review check_97375c274624_10 e = outcome check_97375c274624_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_97375c274624_10.context = .yes ∧ e.party check_97375c274624_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97375c274624_10.action = .yes ∧ qualification check_97375c274624_10 e = .yes :=
  review_iff check_97375c274624_10 e
example : tests check_97375c274624_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十六条（节选）　梯田保护区范围内已批准的建设项目，建设、施工单位应当采取有效措施，防止、减少对周围景物、古树名木、水体、植被和地形地貌的损坏。
适用语境与履行义务
-/
def check_97375c274624_16 : Rule :=
  ⟨"梯田保护区范围内已批准的建设项目", "建设、施工单位", "", "采取有效措施，防止、减少对周围景物、古树名木、水体、植被和地形地貌的损坏", .duty⟩
theorem rule_97375c274624_16 (e : Evidence) :
    review check_97375c274624_16 e = outcome check_97375c274624_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_97375c274624_16.context = .yes ∧ e.party check_97375c274624_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97375c274624_16.action = .yes ∧ qualification check_97375c274624_16 e = .yes :=
  review_iff check_97375c274624_16 e
example : tests check_97375c274624_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第十七条（节选）　梯田保护区范围内依法批准建设的建筑物、构筑物，其布局、外观设计和色彩应当与周边景观、环境相协调。
适用语境与履行义务
-/
def check_97375c274624_17 : Rule :=
  ⟨"梯田保护区范围内依法批准建设的建筑物、构筑物", "其布局、外观设计和色彩", "", "与周边景观、环境相协调", .duty⟩
theorem rule_97375c274624_17 (e : Evidence) :
    review check_97375c274624_17 e = outcome check_97375c274624_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_97375c274624_17.context = .yes ∧ e.party check_97375c274624_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97375c274624_17.action = .yes ∧ qualification check_97375c274624_17 e = .yes :=
  review_iff check_97375c274624_17 e
example : tests check_97375c274624_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二十二条（节选）　梯田保护区范围内的林业发展应当遵循月亮山梯田保护与发展总体规划，与月亮山生态体系和自然景观相协调。
适用语境与履行义务
-/
def check_97375c274624_22 : Rule :=
  ⟨"梯田保护区范围内的林业发展", "梯田保护区范围内的林业发展", "", "遵循月亮山梯田保护与发展总体规划，与月亮山生态体系和自然景观相协调", .duty⟩
theorem rule_97375c274624_22 (e : Evidence) :
    review check_97375c274624_22 e = outcome check_97375c274624_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_97375c274624_22.context = .yes ∧ e.party check_97375c274624_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97375c274624_22.action = .yes ∧ qualification check_97375c274624_22 e = .yes :=
  review_iff check_97375c274624_22 e
example : tests check_97375c274624_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第二十四条（节选）　从江县和榕江县人民政府应当组织收集、挖掘、整理、编撰与梯田有关的古迹遗存、民间习俗、地名、名人、民间神话、传说、歌谣、说唱、谚语、歇后语等，保护和传播与梯田有关的优秀民间文化。
适用语境与履行义务
-/
def check_97375c274624_24 : Rule :=
  ⟨"从江县和榕江县人民政府", "从江县和榕江县人民政府", "", "组织收集、挖掘、整理、编撰与梯田有关的古迹遗存、民间习俗、地名、名人、民间神话、传说、歌谣、说唱、谚语、歇后语等，保护和传播与梯田有关的优秀民间文化", .duty⟩
theorem rule_97375c274624_24 (e : Evidence) :
    review check_97375c274624_24 e = outcome check_97375c274624_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_97375c274624_24.context = .yes ∧ e.party check_97375c274624_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97375c274624_24.action = .yes ∧ qualification check_97375c274624_24 e = .yes :=
  review_iff check_97375c274624_24 e
example : tests check_97375c274624_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十七条（节选）　入地埋设确有困难，需要采用架空或者沿墙敷设的，应当与古城风貌相协调。
适用语境与履行义务
-/
def check_7f70057ee054_17 : Rule :=
  ⟨"入地埋设确有困难，需要采用架空或者沿墙敷设的", "入地埋设确有困难，需要采用架空或者沿墙敷设的", "", "与古城风貌相协调", .duty⟩
theorem rule_7f70057ee054_17 (e : Evidence) :
    review check_7f70057ee054_17 e = outcome check_7f70057ee054_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f70057ee054_17.context = .yes ∧ e.party check_7f70057ee054_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f70057ee054_17.action = .yes ∧ qualification check_7f70057ee054_17 e = .yes :=
  review_iff check_7f70057ee054_17 e
example : tests check_7f70057ee054_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第三十三条（节选）　对破坏古城历史风貌、文化遗产、生态环境等，损害国家利益或者社会公共利益的行为，有关机关和组织可以依法提起公益诉讼。
限定方式与选择办理
-/
def check_7f70057ee054_33 : Rule :=
  ⟨"对破坏古城历史风貌、文化遗产、生态环境等，损害国家利益或者社会公共利益的行为", "有关机关和组织", "依法", "提起公益诉讼", .choice⟩
theorem rule_7f70057ee054_33 (e : Evidence) :
    review check_7f70057ee054_33 e = outcome check_7f70057ee054_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f70057ee054_33.context = .yes ∧ e.party check_7f70057ee054_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f70057ee054_33.action = .yes ∧ qualification check_7f70057ee054_33 e = .yes :=
  review_iff check_7f70057ee054_33 e
example : tests check_7f70057ee054_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
