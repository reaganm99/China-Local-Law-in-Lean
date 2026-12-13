import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十五条（节选）　保护区所在地的公安机关可以根据需要设立公安派出机构，维护保护区的治案秩序，依法查处破坏保护区的案件。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_812a4f9f750c_15 : Rule :=
  ⟨"保护区所在地的公安机关", "保护区所在地的公安机关", "", "根据需要设立公安派出机构，维护保护区的治案秩序，依法查处破坏保护区的案件", .choice⟩
theorem rule_812a4f9f750c_15 (e : Evidence) :
    review check_812a4f9f750c_15 e = outcome check_812a4f9f750c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_812a4f9f750c_15.context = .yes ∧ e.party check_812a4f9f750c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_812a4f9f750c_15.action = .yes ∧ qualification check_812a4f9f750c_15 e = .yes :=
  review_iff check_812a4f9f750c_15 e
example : tests check_812a4f9f750c_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第六条（节选）　县级以上人民政府有关部门应当将专利重要指标纳入科技计划实施评价体系、国有企业绩效考核体系和政府设立的研究开发机构、高等院校等单位科研绩效考核体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ba98cc32898_6 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "将专利重要指标纳入科技计划实施评价体系、国有企业绩效考核体系和政府设立的研究开发机构、高等院校等单位科研绩效考核体系", .duty⟩
theorem rule_8ba98cc32898_6 (e : Evidence) :
    review check_8ba98cc32898_6 e = outcome check_8ba98cc32898_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ba98cc32898_6.context = .yes ∧ e.party check_8ba98cc32898_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ba98cc32898_6.action = .yes ∧ qualification check_8ba98cc32898_6 e = .yes :=
  review_iff check_8ba98cc32898_6 e
example : tests check_8ba98cc32898_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第十三条（节选）　对职务发明人（设计人）和为职务发明的实施和运用做出重要贡献的人员给予奖励和报酬的比例不得低于国家或者省的规定。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ba98cc32898_13 : Rule :=
  ⟨"对职务发明人（设计人）和为职务发明的实施和运用做出重要贡献的人员给予奖励和报酬的比例", "本分句依上下文确定的适用主体", "", "低于国家或者省的规定", .ban⟩
theorem rule_8ba98cc32898_13 (e : Evidence) :
    review check_8ba98cc32898_13 e = outcome check_8ba98cc32898_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ba98cc32898_13.context = .yes ∧ e.party check_8ba98cc32898_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ba98cc32898_13.action = .yes ∧ qualification check_8ba98cc32898_13 e = .yes :=
  review_iff check_8ba98cc32898_13 e
example : tests check_8ba98cc32898_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第三条（节选）　发展中医药事业应当遵循中医药发展规律，坚持中西医并重的方针，传承精华、守正创新，充分发挥吉林省中医药资源优势，促进中医药产业成为国民经济重要支柱，建设中医药强省。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e13ee705a9d1_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，坚持中西医并重的方针，传承精华、守正创新，充分发挥吉林省中医药资源优势，促进中医药产业成为国民经济重要支柱，建设中医药强省", .duty⟩
theorem rule_e13ee705a9d1_3 (e : Evidence) :
    review check_e13ee705a9d1_3 e = outcome check_e13ee705a9d1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e13ee705a9d1_3.context = .yes ∧ e.party check_e13ee705a9d1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e13ee705a9d1_3.action = .yes ∧ qualification check_e13ee705a9d1_3 e = .yes :=
  review_iff check_e13ee705a9d1_3 e
example : tests check_e13ee705a9d1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第二十五条（节选）　药品生产企业应当建立中药材、中药饮片进货查验记录制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e13ee705a9d1_25 : Rule :=
  ⟨"药品生产企业", "药品生产企业", "", "建立中药材、中药饮片进货查验记录制度", .duty⟩
theorem rule_e13ee705a9d1_25 (e : Evidence) :
    review check_e13ee705a9d1_25 e = outcome check_e13ee705a9d1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e13ee705a9d1_25.context = .yes ∧ e.party check_e13ee705a9d1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e13ee705a9d1_25.action = .yes ∧ qualification check_e13ee705a9d1_25 e = .yes :=
  review_iff check_e13ee705a9d1_25 e
example : tests check_e13ee705a9d1_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第二十七条（节选）　医疗机构提供以上规定的药事服务的，应当符合安全、有效、方便等基本要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e13ee705a9d1_27 : Rule :=
  ⟨"医疗机构提供以上规定的药事服务的，", "本分句依上下文确定的适用主体", "", "符合安全、有效、方便等基本要求", .duty⟩
theorem rule_e13ee705a9d1_27 (e : Evidence) :
    review check_e13ee705a9d1_27 e = outcome check_e13ee705a9d1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e13ee705a9d1_27.context = .yes ∧ e.party check_e13ee705a9d1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e13ee705a9d1_27.action = .yes ∧ qualification check_e13ee705a9d1_27 e = .yes :=
  review_iff check_e13ee705a9d1_27 e
example : tests check_e13ee705a9d1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第四十五条（节选）　省、设区的市人民政府医疗保障主管部门应当按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e13ee705a9d1_45 : Rule :=
  ⟨"省、设区的市人民政府医疗保障主管部门", "省、设区的市人民政府医疗保障主管部门", "", "按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围", .duty⟩
theorem rule_e13ee705a9d1_45 (e : Evidence) :
    review check_e13ee705a9d1_45 e = outcome check_e13ee705a9d1_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_e13ee705a9d1_45.context = .yes ∧ e.party check_e13ee705a9d1_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e13ee705a9d1_45.action = .yes ∧ qualification check_e13ee705a9d1_45 e = .yes :=
  review_iff check_e13ee705a9d1_45 e
example : tests check_e13ee705a9d1_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第三十九条（节选）　各级人民政府应当大力培养高素质农民队伍，重点面向从事适度规模经营的农民，分层分类开展全产业链培训，加强训后技术指导和跟踪服务，支持创办领办新型农业经营主体；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_445e192f3103_39 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "大力培养高素质农民队伍，重点面向从事适度规模经营的农民，分层分类开展全产业链培训，加强训后技术指导和跟踪服务，支持创办领办新型农业经营主体", .duty⟩
theorem rule_445e192f3103_39 (e : Evidence) :
    review check_445e192f3103_39 e = outcome check_445e192f3103_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_445e192f3103_39.context = .yes ∧ e.party check_445e192f3103_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_445e192f3103_39.action = .yes ∧ qualification check_445e192f3103_39 e = .yes :=
  review_iff check_445e192f3103_39 e
example : tests check_445e192f3103_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第四十二条（节选）　各级人民政府应当鼓励乡村本土人才组建专业协会，强化政策扶持，健全激励机制，调动乡村本土人才积极性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_445e192f3103_42 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "鼓励乡村本土人才组建专业协会，强化政策扶持，健全激励机制，调动乡村本土人才积极性", .duty⟩
theorem rule_445e192f3103_42 (e : Evidence) :
    review check_445e192f3103_42 e = outcome check_445e192f3103_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_445e192f3103_42.context = .yes ∧ e.party check_445e192f3103_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_445e192f3103_42.action = .yes ∧ qualification check_445e192f3103_42 e = .yes :=
  review_iff check_445e192f3103_42 e
example : tests check_445e192f3103_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第十八条（节选）　常委会组成人员要严格落实中央八项规定及其实施细则精神和省委实施办法，纠正和反对形式主义、官僚主义、享乐主义、奢靡之风，严格遵守廉洁自律规定，不得利用职务之便牟取私利。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9c75906eda6_18 : Rule :=
  ⟨"常委会组成人员要严格落实中央八项规定及其实施细则精神和省委实施办法，纠正和反对形式主义、官僚主义、享乐主义、奢靡之风，严格遵守廉洁自律规定，", "本分句依上下文确定的适用主体", "", "利用职务之便牟取私利", .ban⟩
theorem rule_f9c75906eda6_18 (e : Evidence) :
    review check_f9c75906eda6_18 e = outcome check_f9c75906eda6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c75906eda6_18.context = .yes ∧ e.party check_f9c75906eda6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c75906eda6_18.action = .yes ∧ qualification check_f9c75906eda6_18 e = .yes :=
  review_iff check_f9c75906eda6_18 e
example : tests check_f9c75906eda6_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第三条（节选）　人才发展工作应当坚持中国共产党的全面领导，坚持人才是第一资源，坚持人才引领发展的战略地位，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，围绕本省经济社会发展战略，深化人才发展体制机制改革，全方位培养、引进、服务、用好、留住人才，弘扬科学家精神和工匠精神，营造识才爱才敬才用才的环境，坚持聚天下英才而用之，为吉林高质量发展提供人才支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50c38a60dc92_3 : Rule :=
  ⟨"人才发展工作", "人才发展工作", "", "坚持中国共产党的全面领导，坚持人才是第一资源，坚持人才引领发展的战略地位，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，围绕本省经济社会发展战略，深化人才发展体制机制改革，全方位培养、引进、服务、用好、留住人才，弘扬科学家精神和工匠精神，营造识才爱才敬才用才的环境，坚持聚天下英才而用之，为吉林高质量发展提供人才支撑", .duty⟩
theorem rule_50c38a60dc92_3 (e : Evidence) :
    review check_50c38a60dc92_3 e = outcome check_50c38a60dc92_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_50c38a60dc92_3.context = .yes ∧ e.party check_50c38a60dc92_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50c38a60dc92_3.action = .yes ∧ qualification check_50c38a60dc92_3 e = .yes :=
  review_iff check_50c38a60dc92_3 e
example : tests check_50c38a60dc92_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第十三条（节选）　省人民政府应当推动省内高等学校、科研机构、重点企业遴选培养科技领军人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50c38a60dc92_13 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "推动省内高等学校、科研机构、重点企业遴选培养科技领军人才", .duty⟩
theorem rule_50c38a60dc92_13 (e : Evidence) :
    review check_50c38a60dc92_13 e = outcome check_50c38a60dc92_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_50c38a60dc92_13.context = .yes ∧ e.party check_50c38a60dc92_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50c38a60dc92_13.action = .yes ∧ qualification check_50c38a60dc92_13 e = .yes :=
  review_iff check_50c38a60dc92_13 e
example : tests check_50c38a60dc92_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第二十六条（节选）　县级以上人民政府应当围绕本区域经济社会发展需要，结合项目建设的人才需求，以项目汇聚人才、培养人才，促进项目与人才良性互动和有机结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50c38a60dc92_26 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "围绕本区域经济社会发展需要，结合项目建设的人才需求，以项目汇聚人才、培养人才，促进项目与人才良性互动和有机结合", .duty⟩
theorem rule_50c38a60dc92_26 (e : Evidence) :
    review check_50c38a60dc92_26 e = outcome check_50c38a60dc92_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_50c38a60dc92_26.context = .yes ∧ e.party check_50c38a60dc92_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50c38a60dc92_26.action = .yes ∧ qualification check_50c38a60dc92_26 e = .yes :=
  review_iff check_50c38a60dc92_26 e
example : tests check_50c38a60dc92_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第二十条（节选）　企业方和职工方协商确定的劳动定额标准，应当是百分之九十以上的职工在正常条件下和法定工作时间或者劳动合同约定的时间内能够完成的工作量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_044effc70ce4_20 : Rule :=
  ⟨"企业方和职工方协商确定的劳动定额标准，", "本分句依上下文确定的适用主体", "", "是百分之九十以上的职工在正常条件下和法定工作时间或者劳动合同约定的时间内能够完成的工作量", .duty⟩
theorem rule_044effc70ce4_20 (e : Evidence) :
    review check_044effc70ce4_20 e = outcome check_044effc70ce4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_044effc70ce4_20.context = .yes ∧ e.party check_044effc70ce4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_044effc70ce4_20.action = .yes ∧ qualification check_044effc70ce4_20 e = .yes :=
  review_iff check_044effc70ce4_20 e
example : tests check_044effc70ce4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第十条（节选）　科技成果转化各方主体在科技成果转化活动中应当弘扬科学精神，遵守科研诚信规范和科技伦理规范，恪守职业道德。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4624ad00a18e_10 : Rule :=
  ⟨"科技成果转化各方主体在科技成果转化活动中", "本分句依上下文确定的适用主体", "", "弘扬科学精神，遵守科研诚信规范和科技伦理规范，恪守职业道德", .duty⟩
theorem rule_4624ad00a18e_10 (e : Evidence) :
    review check_4624ad00a18e_10 e = outcome check_4624ad00a18e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4624ad00a18e_10.context = .yes ∧ e.party check_4624ad00a18e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4624ad00a18e_10.action = .yes ∧ qualification check_4624ad00a18e_10 e = .yes :=
  review_iff check_4624ad00a18e_10 e
example : tests check_4624ad00a18e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第十八条（节选）　无检验能力的保健用品生产企业，可以委托经过资质认定的检验机构进行产品的出厂检验。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab354f853351_18 : Rule :=
  ⟨"无检验能力的保健用品生产企业，", "本分句依上下文确定的适用主体", "", "委托经过资质认定的检验机构进行产品的出厂检验", .choice⟩
theorem rule_ab354f853351_18 (e : Evidence) :
    review check_ab354f853351_18 e = outcome check_ab354f853351_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab354f853351_18.context = .yes ∧ e.party check_ab354f853351_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab354f853351_18.action = .yes ∧ qualification check_ab354f853351_18 e = .yes :=
  review_iff check_ab354f853351_18 e
example : tests check_ab354f853351_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第十九条（节选）　公证员应当遵纪守法，恪守职业道德和执业纪律，依法履行公证职责，保守执业秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_250f28f7f8c9_19 : Rule :=
  ⟨"公证员", "本分句依上下文确定的适用主体", "", "遵纪守法，恪守职业道德和执业纪律，依法履行公证职责，保守执业秘密", .duty⟩
theorem rule_250f28f7f8c9_19 (e : Evidence) :
    review check_250f28f7f8c9_19 e = outcome check_250f28f7f8c9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_250f28f7f8c9_19.context = .yes ∧ e.party check_250f28f7f8c9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_250f28f7f8c9_19.action = .yes ∧ qualification check_250f28f7f8c9_19 e = .yes :=
  review_iff check_250f28f7f8c9_19 e
example : tests check_250f28f7f8c9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第二十七条（节选）　公证机构及其公证员在办理继承、有无违法犯罪记录、婚姻状况、学历学位、职务职称等涉及证明当事人身份、确定财产关系等公证时，按照办证规则需要核实有关情况的，公安、民政、教育、人力资源和社会保障、工商行政管理、不动产登记等部门以及金融机构应当依法予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_250f28f7f8c9_27 : Rule :=
  ⟨"公证机构及其公证员在办理继承、有无违法犯罪记录、婚姻状况、学历学位、职务职称等涉及证明当事人身份、确定财产关系等公证时，按照办证规则需要核实有关情况的", "公安、民政、教育、人力资源和社会保障、工商行政管理、不动产登记等部门以及金融机构", "依法", "予以协助", .duty⟩
theorem rule_250f28f7f8c9_27 (e : Evidence) :
    review check_250f28f7f8c9_27 e = outcome check_250f28f7f8c9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_250f28f7f8c9_27.context = .yes ∧ e.party check_250f28f7f8c9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_250f28f7f8c9_27.action = .yes ∧ qualification check_250f28f7f8c9_27 e = .yes :=
  review_iff check_250f28f7f8c9_27 e
example : tests check_250f28f7f8c9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三十一条（节选）　在省或者设区的市交界区域进行公路养护作业，可能造成交通堵塞的，有关公路管理机构、公安机关交通管理部门应当事先书面通报相邻的省或者设区的市公路管理机构、公安机关交通管理部门，共同制定疏导预案，确定分流线路。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a7bb120f123_31 : Rule :=
  ⟨"在省或者设区的市交界区域进行公路养护作业，可能造成交通堵塞的", "有关公路管理机构、公安机关交通管理部门", "事先", "书面通报相邻的省或者设区的市公路管理机构、公安机关交通管理部门，共同制定疏导预案，确定分流线路", .duty⟩
theorem rule_7a7bb120f123_31 (e : Evidence) :
    review check_7a7bb120f123_31 e = outcome check_7a7bb120f123_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a7bb120f123_31.context = .yes ∧ e.party check_7a7bb120f123_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a7bb120f123_31.action = .yes ∧ qualification check_7a7bb120f123_31 e = .yes :=
  review_iff check_7a7bb120f123_31 e
example : tests check_7a7bb120f123_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第二十七条（节选）　卫生健康、医疗保障等部门应当完善居家社区养老医保报销政策，支持有条件的地区扩大家庭养老病床、对老年人上门巡诊、“互联网+护理”等医疗服务范围，按照有关规定报销相关医疗费用，逐步提高居家社区养老保障水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b8e5a0b6768_27 : Rule :=
  ⟨"卫生健康、医疗保障等部门", "卫生健康、医疗保障等部门", "", "完善居家社区养老医保报销政策，支持有条件的地区扩大家庭养老病床、对老年人上门巡诊、“互联网+护理”等医疗服务范围，按照有关规定报销相关医疗费用，逐步提高居家社区养老保障水平", .duty⟩
theorem rule_7b8e5a0b6768_27 (e : Evidence) :
    review check_7b8e5a0b6768_27 e = outcome check_7b8e5a0b6768_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8e5a0b6768_27.context = .yes ∧ e.party check_7b8e5a0b6768_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8e5a0b6768_27.action = .yes ∧ qualification check_7b8e5a0b6768_27 e = .yes :=
  review_iff check_7b8e5a0b6768_27 e
example : tests check_7b8e5a0b6768_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第六十九条（节选）　县级以上人民政府民政、公安、住房城乡建设、卫生健康、市场监督管理等部门应当按照各自职责，依法查处虐待、伤害老年人及其他侵害老年人合法权益的行为，受理有关养老服务投诉、举报，并及时核实、处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b8e5a0b6768_69 : Rule :=
  ⟨"县级以上人民政府民政、公安、住房城乡建设、卫生健康、市场监督管理等部门", "县级以上人民政府民政、公安、住房城乡建设、卫生健康、市场监督管理等部门", "", "按照各自职责，依法查处虐待、伤害老年人及其他侵害老年人合法权益的行为，受理有关养老服务投诉、举报，并及时核实、处理", .duty⟩
theorem rule_7b8e5a0b6768_69 (e : Evidence) :
    review check_7b8e5a0b6768_69 e = outcome check_7b8e5a0b6768_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b8e5a0b6768_69.context = .yes ∧ e.party check_7b8e5a0b6768_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b8e5a0b6768_69.action = .yes ∧ qualification check_7b8e5a0b6768_69 e = .yes :=
  review_iff check_7b8e5a0b6768_69 e
example : tests check_7b8e5a0b6768_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第三十六条（节选）　农业机械生产作业安全事故，应当由当地农业机械行政主管部门及其他相关行政管理部门依照有关法律、法规确定的职责处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5659c0141131_36 : Rule :=
  ⟨"农业机械生产作业安全事故，", "本分句依上下文确定的适用主体", "", "由当地农业机械行政主管部门及其他相关行政管理部门依照有关法律、法规确定的职责处理", .duty⟩
theorem rule_5659c0141131_36 (e : Evidence) :
    review check_5659c0141131_36 e = outcome check_5659c0141131_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5659c0141131_36.context = .yes ∧ e.party check_5659c0141131_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5659c0141131_36.action = .yes ∧ qualification check_5659c0141131_36 e = .yes :=
  review_iff check_5659c0141131_36 e
example : tests check_5659c0141131_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第七条（节选）　农村审计机构和审计人员办理审计事项，应当客观公正，实事求是，廉洁奉公，保守秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_533c0384460f_7 : Rule :=
  ⟨"农村审计机构和审计人员办理审计事项，", "本分句依上下文确定的适用主体", "", "客观公正，实事求是，廉洁奉公，保守秘密", .duty⟩
theorem rule_533c0384460f_7 (e : Evidence) :
    review check_533c0384460f_7 e = outcome check_533c0384460f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_533c0384460f_7.context = .yes ∧ e.party check_533c0384460f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_533c0384460f_7.action = .yes ∧ qualification check_533c0384460f_7 e = .yes :=
  review_iff check_533c0384460f_7 e
example : tests check_533c0384460f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三十条（节选）　变更或者解除承包合同的协议，须采用书面形式，由双方负责人签字或者盖章，发包方还应当加盖公章。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d9ebb1a4ac5_30 : Rule :=
  ⟨"变更或者解除承包合同的协议，须采用书面形式，由双方负责人签字或者盖章，发包方还", "本分句依上下文确定的适用主体", "", "加盖公章", .duty⟩
theorem rule_4d9ebb1a4ac5_30 (e : Evidence) :
    review check_4d9ebb1a4ac5_30 e = outcome check_4d9ebb1a4ac5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d9ebb1a4ac5_30.context = .yes ∧ e.party check_4d9ebb1a4ac5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d9ebb1a4ac5_30.action = .yes ∧ qualification check_4d9ebb1a4ac5_30 e = .yes :=
  review_iff check_4d9ebb1a4ac5_30 e
example : tests check_4d9ebb1a4ac5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三十二条（节选）　因变更或者解除承包合同使一方遭受损失的，责任方应当赔偿对方的经济损失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d9ebb1a4ac5_32 : Rule :=
  ⟨"因变更或者解除承包合同使一方遭受损失的，责任方", "本分句依上下文确定的适用主体", "", "赔偿对方的经济损失", .duty⟩
theorem rule_4d9ebb1a4ac5_32 (e : Evidence) :
    review check_4d9ebb1a4ac5_32 e = outcome check_4d9ebb1a4ac5_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d9ebb1a4ac5_32.context = .yes ∧ e.party check_4d9ebb1a4ac5_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d9ebb1a4ac5_32.action = .yes ∧ qualification check_4d9ebb1a4ac5_32 e = .yes :=
  review_iff check_4d9ebb1a4ac5_32 e
example : tests check_4d9ebb1a4ac5_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十六条（节选）　集体经济组织生产经营的农工副产品、半成品、种子、化肥、农药、燃料、原材料、机械零配件和未列入固定资产的低值易耗品等，应当明确专人保管，建立健全产品物资入库、出库、保管、领用制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4837add5bd72_26 : Rule :=
  ⟨"集体经济组织生产经营的农工副产品、半成品、种子、化肥、农药、燃料、原材料、机械零配件和未列入固定资产的低值易耗品等，", "本分句依上下文确定的适用主体", "", "明确专人保管，建立健全产品物资入库、出库、保管、领用制度", .duty⟩
theorem rule_4837add5bd72_26 (e : Evidence) :
    review check_4837add5bd72_26 e = outcome check_4837add5bd72_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4837add5bd72_26.context = .yes ∧ e.party check_4837add5bd72_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4837add5bd72_26.action = .yes ∧ qualification check_4837add5bd72_26 e = .yes :=
  review_iff check_4837add5bd72_26 e
example : tests check_4837add5bd72_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第三十九条（节选）　从事非全日制用工的劳动者，可以与一个或者一个以上用人单位订立劳动合同；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d8c3a79e706_39 : Rule :=
  ⟨"从事非全日制用工的劳动者，", "本分句依上下文确定的适用主体", "", "与一个或者一个以上用人单位订立劳动合同", .choice⟩
theorem rule_3d8c3a79e706_39 (e : Evidence) :
    review check_3d8c3a79e706_39 e = outcome check_3d8c3a79e706_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d8c3a79e706_39.context = .yes ∧ e.party check_3d8c3a79e706_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d8c3a79e706_39.action = .yes ∧ qualification check_3d8c3a79e706_39 e = .yes :=
  review_iff check_3d8c3a79e706_39 e
example : tests check_3d8c3a79e706_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十八条（节选）　博物馆应当提高藏品研究阐释、展示传播水平，挖掘藏品蕴含的历史价值、文化价值、艺术价值、科学价值、教育价值和时代价值，为历史学、考古学、文化遗产保护等相关学科发展提供科学支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c585ace03d55_38 : Rule :=
  ⟨"博物馆", "本分句依上下文确定的适用主体", "", "提高藏品研究阐释、展示传播水平，挖掘藏品蕴含的历史价值、文化价值、艺术价值、科学价值、教育价值和时代价值，为历史学、考古学、文化遗产保护等相关学科发展提供科学支撑", .duty⟩
theorem rule_c585ace03d55_38 (e : Evidence) :
    review check_c585ace03d55_38 e = outcome check_c585ace03d55_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_c585ace03d55_38.context = .yes ∧ e.party check_c585ace03d55_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c585ace03d55_38.action = .yes ∧ qualification check_c585ace03d55_38 e = .yes :=
  review_iff check_c585ace03d55_38 e
example : tests check_c585ace03d55_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第十一条（节选）　建设产生、贮存、利用、处置危险废物的项目，应当依法进行环境影响评价，并遵守国家有关建设项目环境保护管理的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d09ea93f6dae_11 : Rule :=
  ⟨"建设产生、贮存、利用、处置危险废物的项目，", "本分句依上下文确定的适用主体", "依法", "进行环境影响评价，并遵守国家有关建设项目环境保护管理的规定", .duty⟩
theorem rule_d09ea93f6dae_11 (e : Evidence) :
    review check_d09ea93f6dae_11 e = outcome check_d09ea93f6dae_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09ea93f6dae_11.context = .yes ∧ e.party check_d09ea93f6dae_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09ea93f6dae_11.action = .yes ∧ qualification check_d09ea93f6dae_11 e = .yes :=
  review_iff check_d09ea93f6dae_11 e
example : tests check_d09ea93f6dae_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第十五条（节选）　危险废物的容器和包装物以及收集、贮存、运输、利用、处置危险废物的设施、场所，应当按照规定设置危险废物识别标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d09ea93f6dae_15 : Rule :=
  ⟨"危险废物的容器和包装物以及收集、贮存、运输、利用、处置危险废物的设施、场所，", "本分句依上下文确定的适用主体", "", "按照规定设置危险废物识别标志", .duty⟩
theorem rule_d09ea93f6dae_15 (e : Evidence) :
    review check_d09ea93f6dae_15 e = outcome check_d09ea93f6dae_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09ea93f6dae_15.context = .yes ∧ e.party check_d09ea93f6dae_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09ea93f6dae_15.action = .yes ∧ qualification check_d09ea93f6dae_15 e = .yes :=
  review_iff check_d09ea93f6dae_15 e
example : tests check_d09ea93f6dae_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第十八条（节选）　选区的划分，应当便于选民参加选举活动和选举的组织工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b609e7393bec_18 : Rule :=
  ⟨"选区的划分，", "本分句依上下文确定的适用主体", "", "便于选民参加选举活动和选举的组织工作", .duty⟩
theorem rule_b609e7393bec_18 (e : Evidence) :
    review check_b609e7393bec_18 e = outcome check_b609e7393bec_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b609e7393bec_18.context = .yes ∧ e.party check_b609e7393bec_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b609e7393bec_18.action = .yes ∧ qualification check_b609e7393bec_18 e = .yes :=
  review_iff check_b609e7393bec_18 e
example : tests check_b609e7393bec_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十条（节选）　选举不设区的市、市辖区、县、自治县人民代表大会代表，农村可以将临近的几个村划分为一个选区；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b609e7393bec_20 : Rule :=
  ⟨"选举不设区的市、市辖区、县、自治县人民代表大会代表，农村", "本分句依上下文确定的适用主体", "", "将临近的几个村划分为一个选区", .choice⟩
theorem rule_b609e7393bec_20 (e : Evidence) :
    review check_b609e7393bec_20 e = outcome check_b609e7393bec_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b609e7393bec_20.context = .yes ∧ e.party check_b609e7393bec_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b609e7393bec_20.action = .yes ∧ qualification check_b609e7393bec_20 e = .yes :=
  review_iff check_b609e7393bec_20 e
example : tests check_b609e7393bec_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第三十条（节选）　正式代表候选人名额，应当多于应选代表名额三分之一至一倍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b609e7393bec_30 : Rule :=
  ⟨"正式代表候选人名额，", "本分句依上下文确定的适用主体", "", "多于应选代表名额三分之一至一倍", .duty⟩
theorem rule_b609e7393bec_30 (e : Evidence) :
    review check_b609e7393bec_30 e = outcome check_b609e7393bec_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b609e7393bec_30.context = .yes ∧ e.party check_b609e7393bec_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b609e7393bec_30.action = .yes ∧ qualification check_b609e7393bec_30 e = .yes :=
  review_iff check_b609e7393bec_30 e
example : tests check_b609e7393bec_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第十条（节选）　经营者以及其他自然人、法人、非法人组织不得实施法律、行政法规规定的侵犯商业秘密的行为。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_308f8be9c30e_10 : Rule :=
  ⟨"经营者以及其他自然人、法人、非法人组织", "经营者以及其他自然人、法人、非法人组织", "", "实施法律、行政法规规定的侵犯商业秘密的行为", .ban⟩
theorem rule_308f8be9c30e_10 (e : Evidence) :
    review check_308f8be9c30e_10 e = outcome check_308f8be9c30e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_308f8be9c30e_10.context = .yes ∧ e.party check_308f8be9c30e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_308f8be9c30e_10.action = .yes ∧ qualification check_308f8be9c30e_10 e = .yes :=
  review_iff check_308f8be9c30e_10 e
example : tests check_308f8be9c30e_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第十九条（节选）　因窃电造成供电企业财产损失和他人人身伤害、财产损失的，窃电者应当依法赔偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43d2f3050348_19 : Rule :=
  ⟨"因窃电造成供电企业财产损失和他人人身伤害、财产损失的，窃电者", "本分句依上下文确定的适用主体", "", "依法赔偿", .duty⟩
theorem rule_43d2f3050348_19 (e : Evidence) :
    review check_43d2f3050348_19 e = outcome check_43d2f3050348_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_43d2f3050348_19.context = .yes ∧ e.party check_43d2f3050348_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43d2f3050348_19.action = .yes ∧ qualification check_43d2f3050348_19 e = .yes :=
  review_iff check_43d2f3050348_19 e
example : tests check_43d2f3050348_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第二条（节选）　人大常委会讨论、决定重大事项，应当坚持以习近平新时代中国特色社会主义思想为指导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f34db8474072_2 : Rule :=
  ⟨"人大常委会讨论、决定重大事项，", "本分句依上下文确定的适用主体", "", "坚持以习近平新时代中国特色社会主义思想为指导", .duty⟩
theorem rule_f34db8474072_2 (e : Evidence) :
    review check_f34db8474072_2 e = outcome check_f34db8474072_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_f34db8474072_2.context = .yes ∧ e.party check_f34db8474072_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f34db8474072_2.action = .yes ∧ qualification check_f34db8474072_2 e = .yes :=
  review_iff check_f34db8474072_2 e
example : tests check_f34db8474072_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十八条（节选）　出现地质灾害前兆或者发生地质灾害时，县级人民政府应当将可能造成人员伤亡或者重大财产损失的区域和地段，划定为地质灾害危险区，并及时公告，设置明显警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d8205710ad5_18 : Rule :=
  ⟨"出现地质灾害前兆或者发生地质灾害时", "县级人民政府", "", "将可能造成人员伤亡或者重大财产损失的区域和地段，划定为地质灾害危险区，并及时公告，设置明显警示标志", .duty⟩
theorem rule_2d8205710ad5_18 (e : Evidence) :
    review check_2d8205710ad5_18 e = outcome check_2d8205710ad5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d8205710ad5_18.context = .yes ∧ e.party check_2d8205710ad5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d8205710ad5_18.action = .yes ∧ qualification check_2d8205710ad5_18 e = .yes :=
  review_iff check_2d8205710ad5_18 e
example : tests check_2d8205710ad5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第二十六条（节选）　地质灾害危险性评估工作，应当由具备相应地质灾害危险性评估资质的单位承担。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d8205710ad5_26 : Rule :=
  ⟨"地质灾害危险性评估工作，", "本分句依上下文确定的适用主体", "", "由具备相应地质灾害危险性评估资质的单位承担", .duty⟩
theorem rule_2d8205710ad5_26 (e : Evidence) :
    review check_2d8205710ad5_26 e = outcome check_2d8205710ad5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d8205710ad5_26.context = .yes ∧ e.party check_2d8205710ad5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d8205710ad5_26.action = .yes ∧ qualification check_2d8205710ad5_26 e = .yes :=
  review_iff check_2d8205710ad5_26 e
example : tests check_2d8205710ad5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第四条（节选）　编制城市总体规划、镇总体规划以及乡规划和村庄规划，应当依据国民经济和社会发展规划，与土地利用总体规划相衔接，符合上位规划的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65f2c8c814b3_4 : Rule :=
  ⟨"编制城市总体规划、镇总体规划以及乡规划和村庄规划，", "本分句依上下文确定的适用主体", "", "依据国民经济和社会发展规划，与土地利用总体规划相衔接，符合上位规划的要求", .duty⟩
theorem rule_65f2c8c814b3_4 (e : Evidence) :
    review check_65f2c8c814b3_4 e = outcome check_65f2c8c814b3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f2c8c814b3_4.context = .yes ∧ e.party check_65f2c8c814b3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f2c8c814b3_4.action = .yes ∧ qualification check_65f2c8c814b3_4 e = .yes :=
  review_iff check_65f2c8c814b3_4 e
example : tests check_65f2c8c814b3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第三十八条（节选）　城市人民政府为了公共利益需要，可以变更或者撤回已经生效的出租汽车运营许可，并依法给予补偿。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f7b9d5e80c3_38 : Rule :=
  ⟨"城市人民政府为了公共利益需要，", "本分句依上下文确定的适用主体", "", "变更或者撤回已经生效的出租汽车运营许可，并依法给予补偿", .choice⟩
theorem rule_4f7b9d5e80c3_38 (e : Evidence) :
    review check_4f7b9d5e80c3_38 e = outcome check_4f7b9d5e80c3_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f7b9d5e80c3_38.context = .yes ∧ e.party check_4f7b9d5e80c3_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f7b9d5e80c3_38.action = .yes ∧ qualification check_4f7b9d5e80c3_38 e = .yes :=
  review_iff check_4f7b9d5e80c3_38 e
example : tests check_4f7b9d5e80c3_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第七条（节选）　各级人民政府、各级统筹协调社会治安综合治理的部门、人民法院、人民检察院、人民团体、基层群众性自治组织、企事业单位和其他社会组织，应当按照各自职责建立纠纷排查调处和风险防范机制，共同促进多元化解纠纷工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e9aa5386f95_7 : Rule :=
  ⟨"各级人民政府、各级统筹协调社会治安综合治理的部门、人民法院、人民检察院、人民团体、基层群众性自治组织、企事业单位和其他社会组织，", "本分句依上下文确定的适用主体", "", "按照各自职责建立纠纷排查调处和风险防范机制，共同促进多元化解纠纷工作", .duty⟩
theorem rule_7e9aa5386f95_7 (e : Evidence) :
    review check_7e9aa5386f95_7 e = outcome check_7e9aa5386f95_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e9aa5386f95_7.context = .yes ∧ e.party check_7e9aa5386f95_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e9aa5386f95_7.action = .yes ∧ qualification check_7e9aa5386f95_7 e = .yes :=
  review_iff check_7e9aa5386f95_7 e
example : tests check_7e9aa5386f95_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第十二条（节选）　县级以上人民政府应当围绕大农业、大装备、大旅游、大数据等产业集群，保障新能源、新材料、新医药、新康养、新服务、新电商等产业发展和新基建、新环境、新生活、新消费等设施建设需求，合理布局，加快推进物联网、卫星互联网等网络基础设施建设，统筹优化算力基础设施建设，完善政务、金融、交通、能源、电力等重点行业应用基础设施建设，推进传统基础设施的数字化改造，加快农村地区数字基础设施建设进程，促进数字基础设施互联互通、共建共享和集约利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d64efb7df639_12 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "围绕大农业、大装备、大旅游、大数据等产业集群，保障新能源、新材料、新医药、新康养、新服务、新电商等产业发展和新基建、新环境、新生活、新消费等设施建设需求，合理布局，加快推进物联网、卫星互联网等网络基础设施建设，统筹优化算力基础设施建设，完善政务、金融、交通、能源、电力等重点行业应用基础设施建设，推进传统基础设施的数字化改造，加快农村地区数字基础设施建设进程，促进数字基础设施互联互通、共建共享和集约利用", .duty⟩
theorem rule_d64efb7df639_12 (e : Evidence) :
    review check_d64efb7df639_12 e = outcome check_d64efb7df639_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d64efb7df639_12.context = .yes ∧ e.party check_d64efb7df639_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d64efb7df639_12.action = .yes ∧ qualification check_d64efb7df639_12 e = .yes :=
  review_iff check_d64efb7df639_12 e
example : tests check_d64efb7df639_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三十三条（节选）　行政机关、公共企事业单位通过省公共数据平台获取的文书类、证照类、合同类、票据类公共数据，与纸质原件具有同等效力，可以作为行政管理、服务的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d64efb7df639_33 : Rule :=
  ⟨"行政机关、公共企事业单位通过省公共数据平台获取的文书类、证照类、合同类、票据类公共数据，与纸质原件具有同等效力，", "本分句依上下文确定的适用主体", "", "作为行政管理、服务的依据", .choice⟩
theorem rule_d64efb7df639_33 (e : Evidence) :
    review check_d64efb7df639_33 e = outcome check_d64efb7df639_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d64efb7df639_33.context = .yes ∧ e.party check_d64efb7df639_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d64efb7df639_33.action = .yes ∧ qualification check_d64efb7df639_33 e = .yes :=
  review_iff check_d64efb7df639_33 e
example : tests check_d64efb7df639_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第二十七条（节选）　民政、交通运输、人力资源和社会保障、工商、食品药品监督管理、妇联、共青团等部门和团体应当按照各自职责做好发展学前教育的有关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa9cb7ce2361_27 : Rule :=
  ⟨"民政、交通运输、人力资源和社会保障、工商、食品药品监督管理、妇联、共青团等部门和团体", "本分句依上下文确定的适用主体", "", "按照各自职责做好发展学前教育的有关工作", .duty⟩
theorem rule_fa9cb7ce2361_27 (e : Evidence) :
    review check_fa9cb7ce2361_27 e = outcome check_fa9cb7ce2361_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa9cb7ce2361_27.context = .yes ∧ e.party check_fa9cb7ce2361_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa9cb7ce2361_27.action = .yes ∧ qualification check_fa9cb7ce2361_27 e = .yes :=
  review_iff check_fa9cb7ce2361_27 e
example : tests check_fa9cb7ce2361_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十八条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ff4c66268bc_18 : Rule :=
  ⟨"代表", "代表", "", "向本级人民代表大会提出对各方面工作的建议、批评和意见", .right⟩
theorem rule_1ff4c66268bc_18 (e : Evidence) :
    review check_1ff4c66268bc_18 e = outcome check_1ff4c66268bc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff4c66268bc_18.context = .yes ∧ e.party check_1ff4c66268bc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff4c66268bc_18.action = .yes ∧ qualification check_1ff4c66268bc_18 e = .yes :=
  review_iff check_1ff4c66268bc_18 e
example : tests check_1ff4c66268bc_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第七条（节选）　居民委员会由主任、副主任和委员共五至九人组成，多民族居住地区的居民委员会中应当有人数较少的民族的成员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c539404dc9a_7 : Rule :=
  ⟨"居民委员会由主任、副主任和委员共五至九人组成，多民族居住地区的居民委员会中", "本分句依上下文确定的适用主体", "", "有人数较少的民族的成员", .duty⟩
theorem rule_7c539404dc9a_7 (e : Evidence) :
    review check_7c539404dc9a_7 e = outcome check_7c539404dc9a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c539404dc9a_7.context = .yes ∧ e.party check_7c539404dc9a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c539404dc9a_7.action = .yes ∧ qualification check_7c539404dc9a_7 e = .yes :=
  review_iff check_7c539404dc9a_7 e
example : tests check_7c539404dc9a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第三十一条（节选）　档案馆和机关、团体、企业事业单位以及其他组织委托开展档案服务的，受托方应当符合法律法规规定的条件，遵守有关安全保密规定，接受委托方的指导和监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_beb67fa0e75a_31 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织委托开展档案服务的，受托方", "本分句依上下文确定的适用主体", "", "符合法律法规规定的条件，遵守有关安全保密规定，接受委托方的指导和监督", .duty⟩
theorem rule_beb67fa0e75a_31 (e : Evidence) :
    review check_beb67fa0e75a_31 e = outcome check_beb67fa0e75a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_beb67fa0e75a_31.context = .yes ∧ e.party check_beb67fa0e75a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beb67fa0e75a_31.action = .yes ∧ qualification check_beb67fa0e75a_31 e = .yes :=
  review_iff check_beb67fa0e75a_31 e
example : tests check_beb67fa0e75a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第十条（节选）　省人民政府安排在民族自治地方的基础设施建设项目，应当减少或者免除需由民族自治地方承担的配套资金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a412bed22c86_10 : Rule :=
  ⟨"省人民政府安排在民族自治地方的基础设施建设项目，", "本分句依上下文确定的适用主体", "", "减少或者免除需由民族自治地方承担的配套资金", .duty⟩
theorem rule_a412bed22c86_10 (e : Evidence) :
    review check_a412bed22c86_10 e = outcome check_a412bed22c86_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a412bed22c86_10.context = .yes ∧ e.party check_a412bed22c86_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a412bed22c86_10.action = .yes ∧ qualification check_a412bed22c86_10 e = .yes :=
  review_iff check_a412bed22c86_10 e
example : tests check_a412bed22c86_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第四十条（节选）　矿山事故处理结束后，发生事故的矿山企业和个体采矿者及其主管部门，应当将事故情况及对事故责任人员的处理决定，向职工公开。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6661b50fcd3a_40 : Rule :=
  ⟨"矿山事故处理结束后，发生事故的矿山企业和个体采矿者及其主管部门，", "本分句依上下文确定的适用主体", "", "将事故情况及对事故责任人员的处理决定，向职工公开", .duty⟩
theorem rule_6661b50fcd3a_40 (e : Evidence) :
    review check_6661b50fcd3a_40 e = outcome check_6661b50fcd3a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_6661b50fcd3a_40.context = .yes ∧ e.party check_6661b50fcd3a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6661b50fcd3a_40.action = .yes ∧ qualification check_6661b50fcd3a_40 e = .yes :=
  review_iff check_6661b50fcd3a_40 e
example : tests check_6661b50fcd3a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第七条（节选）　公安机关交通管理部门及其交通警察应当依法履行职责，模范遵守和执行道路交通安全法律、法规，严格、公正、文明执法，自觉接受社会和公民的监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf489207f45e_7 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "依法", "履行职责，模范遵守和执行道路交通安全法律、法规，严格、公正、文明执法，自觉接受社会和公民的监督", .duty⟩
theorem rule_cf489207f45e_7 (e : Evidence) :
    review check_cf489207f45e_7 e = outcome check_cf489207f45e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf489207f45e_7.context = .yes ∧ e.party check_cf489207f45e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf489207f45e_7.action = .yes ∧ qualification check_cf489207f45e_7 e = .yes :=
  review_iff check_cf489207f45e_7 e
example : tests check_cf489207f45e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十三条（节选）　载货汽车、挂车应当按照国家标准安装侧面及后下部防护装置、粘贴车身反光标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf489207f45e_23 : Rule :=
  ⟨"载货汽车、挂车", "本分句依上下文确定的适用主体", "", "按照国家标准安装侧面及后下部防护装置、粘贴车身反光标识", .duty⟩
theorem rule_cf489207f45e_23 (e : Evidence) :
    review check_cf489207f45e_23 e = outcome check_cf489207f45e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf489207f45e_23.context = .yes ∧ e.party check_cf489207f45e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf489207f45e_23.action = .yes ∧ qualification check_cf489207f45e_23 e = .yes :=
  review_iff check_cf489207f45e_23 e
example : tests check_cf489207f45e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十八条（节选）　机动车驾驶人应当遵守道路交通安全法律、法规的规定，按照操作规范安全驾驶、文明驾驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf489207f45e_28 : Rule :=
  ⟨"机动车驾驶人", "本分句依上下文确定的适用主体", "", "遵守道路交通安全法律、法规的规定，按照操作规范安全驾驶、文明驾驶", .duty⟩
theorem rule_cf489207f45e_28 (e : Evidence) :
    review check_cf489207f45e_28 e = outcome check_cf489207f45e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf489207f45e_28.context = .yes ∧ e.party check_cf489207f45e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf489207f45e_28.action = .yes ∧ qualification check_cf489207f45e_28 e = .yes :=
  review_iff check_cf489207f45e_28 e
example : tests check_cf489207f45e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十四条（节选）　公安机关交通管理部门根据县级以上人民政府批准的道路交通安全管理规划和通行需要，可以对道路交通采取均衡交通流量、分隔车辆通行时间、划定限制车辆行驶区域等交通管理措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf489207f45e_34 : Rule :=
  ⟨"公安机关交通管理部门根据县级以上人民政府批准的道路交通安全管理规划和通行需要，", "本分句依上下文确定的适用主体", "", "对道路交通采取均衡交通流量、分隔车辆通行时间、划定限制车辆行驶区域等交通管理措施", .choice⟩
theorem rule_cf489207f45e_34 (e : Evidence) :
    review check_cf489207f45e_34 e = outcome check_cf489207f45e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf489207f45e_34.context = .yes ∧ e.party check_cf489207f45e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf489207f45e_34.action = .yes ∧ qualification check_cf489207f45e_34 e = .yes :=
  review_iff check_cf489207f45e_34 e
example : tests check_cf489207f45e_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第四十条（节选）　遇有紧急情况或者在举办大型活动期间，公安机关交通管理部门可以采取确定临时停车区、暂停使用道路停车泊位等道路交通管制措施，并负责维护停车秩序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf489207f45e_40 : Rule :=
  ⟨"遇有紧急情况或者在举办大型活动期间", "公安机关交通管理部门", "", "采取确定临时停车区、暂停使用道路停车泊位等道路交通管制措施，并负责维护停车秩序", .choice⟩
theorem rule_cf489207f45e_40 (e : Evidence) :
    review check_cf489207f45e_40 e = outcome check_cf489207f45e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf489207f45e_40.context = .yes ∧ e.party check_cf489207f45e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf489207f45e_40.action = .yes ∧ qualification check_cf489207f45e_40 e = .yes :=
  review_iff check_cf489207f45e_40 e
example : tests check_cf489207f45e_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十五条（节选）　机动车运载超限的不可解体的物品，影响交通安全的，应当按照公安机关交通管理部门指定的时间、路线、速度行驶，悬挂明显标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf489207f45e_55 : Rule :=
  ⟨"机动车运载超限的不可解体的物品，影响交通安全的，", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门指定的时间、路线、速度行驶，悬挂明显标志", .duty⟩
theorem rule_cf489207f45e_55 (e : Evidence) :
    review check_cf489207f45e_55 e = outcome check_cf489207f45e_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf489207f45e_55.context = .yes ∧ e.party check_cf489207f45e_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf489207f45e_55.action = .yes ∧ qualification check_cf489207f45e_55 e = .yes :=
  review_iff check_cf489207f45e_55 e
example : tests check_cf489207f45e_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第七十条（节选）　交通事故现场勘查完毕后，当事人应当在公安机关交通管理部门的组织下，按照要求及时将车辆移至不妨碍交通的地点，并清理现场，所需费用由当事人承担。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf489207f45e_70 : Rule :=
  ⟨"交通事故现场勘查完毕后", "当事人", "", "在公安机关交通管理部门的组织下，按照要求及时将车辆移至不妨碍交通的地点，并清理现场，所需费用由当事人承担", .duty⟩
theorem rule_cf489207f45e_70 (e : Evidence) :
    review check_cf489207f45e_70 e = outcome check_cf489207f45e_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf489207f45e_70.context = .yes ∧ e.party check_cf489207f45e_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf489207f45e_70.action = .yes ∧ qualification check_cf489207f45e_70 e = .yes :=
  review_iff check_cf489207f45e_70 e
example : tests check_cf489207f45e_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第十六条（节选）　主管机关对依法举行的集会、游行、示威，应当派出人民警察维持交通秩序和社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a25dc7ad2b1_16 : Rule :=
  ⟨"主管机关对依法举行的集会、游行、示威，", "本分句依上下文确定的适用主体", "", "派出人民警察维持交通秩序和社会秩序", .duty⟩
theorem rule_2a25dc7ad2b1_16 (e : Evidence) :
    review check_2a25dc7ad2b1_16 e = outcome check_2a25dc7ad2b1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a25dc7ad2b1_16.context = .yes ∧ e.party check_2a25dc7ad2b1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a25dc7ad2b1_16.action = .yes ∧ qualification check_2a25dc7ad2b1_16 e = .yes :=
  review_iff check_2a25dc7ad2b1_16 e
example : tests check_2a25dc7ad2b1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第十七条（节选）　负责维持交通秩序和社会秩序的人民警察可以临时变通执行交通规则的有关规定，以保障依法举行的游行队伍的进行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a25dc7ad2b1_17 : Rule :=
  ⟨"负责维持交通秩序和社会秩序的人民警察", "本分句依上下文确定的适用主体", "", "临时变通执行交通规则的有关规定，以保障依法举行的游行队伍的进行", .choice⟩
theorem rule_2a25dc7ad2b1_17 (e : Evidence) :
    review check_2a25dc7ad2b1_17 e = outcome check_2a25dc7ad2b1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a25dc7ad2b1_17.context = .yes ∧ e.party check_2a25dc7ad2b1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a25dc7ad2b1_17.action = .yes ∧ qualification check_2a25dc7ad2b1_17 e = .yes :=
  review_iff check_2a25dc7ad2b1_17 e
example : tests check_2a25dc7ad2b1_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第三十条（节选）　学校应当关注未成年人思想动态和心理状况，按照有关规定配备心理健康教育教师，适时开展有针对性的心理健康教育和辅导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c2c9f7ed72f_30 : Rule :=
  ⟨"学校", "学校", "", "关注未成年人思想动态和心理状况，按照有关规定配备心理健康教育教师，适时开展有针对性的心理健康教育和辅导", .duty⟩
theorem rule_2c2c9f7ed72f_30 (e : Evidence) :
    review check_2c2c9f7ed72f_30 e = outcome check_2c2c9f7ed72f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c2c9f7ed72f_30.context = .yes ∧ e.party check_2c2c9f7ed72f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c2c9f7ed72f_30.action = .yes ∧ qualification check_2c2c9f7ed72f_30 e = .yes :=
  review_iff check_2c2c9f7ed72f_30 e
example : tests check_2c2c9f7ed72f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第五十三条（节选）　从事个人求助网络服务的平台应当经国务院民政部门指定，对通过其发布的求助信息真实性进行查验，并及时、全面向社会公开相关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fa4f7e55716_53 : Rule :=
  ⟨"从事个人求助网络服务的平台", "本分句依上下文确定的适用主体", "", "经国务院民政部门指定，对通过其发布的求助信息真实性进行查验，并及时、全面向社会公开相关信息", .duty⟩
theorem rule_5fa4f7e55716_53 (e : Evidence) :
    review check_5fa4f7e55716_53 e = outcome check_5fa4f7e55716_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fa4f7e55716_53.context = .yes ∧ e.party check_5fa4f7e55716_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fa4f7e55716_53.action = .yes ∧ qualification check_5fa4f7e55716_53 e = .yes :=
  review_iff check_5fa4f7e55716_53 e
example : tests check_5fa4f7e55716_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第二十二条（节选）　技术合同登记机构及其工作人员对涉及国家秘密及当事人约定保密的技术合同，应当保守秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa89eb196cb2_22 : Rule :=
  ⟨"技术合同登记机构及其工作人员对涉及国家秘密及当事人约定保密的技术合同，", "本分句依上下文确定的适用主体", "", "保守秘密", .duty⟩
theorem rule_aa89eb196cb2_22 (e : Evidence) :
    review check_aa89eb196cb2_22 e = outcome check_aa89eb196cb2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa89eb196cb2_22.context = .yes ∧ e.party check_aa89eb196cb2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa89eb196cb2_22.action = .yes ∧ qualification check_aa89eb196cb2_22 e = .yes :=
  review_iff check_aa89eb196cb2_22 e
example : tests check_aa89eb196cb2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十三条（节选）　散居少数民族人口较多的乡（镇）人民政府组成人员和工作人员中应当有散居少数民族公民。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_510bd08061f5_23 : Rule :=
  ⟨"散居少数民族人口较多的乡（镇）人民政府组成人员和工作人员中", "本分句依上下文确定的适用主体", "", "有散居少数民族公民", .duty⟩
theorem rule_510bd08061f5_23 (e : Evidence) :
    review check_510bd08061f5_23 e = outcome check_510bd08061f5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_510bd08061f5_23.context = .yes ∧ e.party check_510bd08061f5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510bd08061f5_23.action = .yes ∧ qualification check_510bd08061f5_23 e = .yes :=
  review_iff check_510bd08061f5_23 e
example : tests check_510bd08061f5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十四条（节选）　散居少数民族人口达到30％的村，由村民委员会申请，经乡（镇）人民政府审核，县（市、区）人民政府批准，可以确认为少数民族聚居村。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_510bd08061f5_24 : Rule :=
  ⟨"散居少数民族人口达到30％的村，由村民委员会申请，经乡（镇）人民政府审核，县（市、区）人民政府批准，", "本分句依上下文确定的适用主体", "", "确认为少数民族聚居村", .choice⟩
theorem rule_510bd08061f5_24 (e : Evidence) :
    review check_510bd08061f5_24 e = outcome check_510bd08061f5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_510bd08061f5_24.context = .yes ∧ e.party check_510bd08061f5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510bd08061f5_24.action = .yes ∧ qualification check_510bd08061f5_24 e = .yes :=
  review_iff check_510bd08061f5_24 e
example : tests check_510bd08061f5_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第三十条（节选）　散居少数民族人口较多的城市街道办事处，领导成员中应当有散居少数民族公民。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_510bd08061f5_30 : Rule :=
  ⟨"散居少数民族人口较多的城市街道办事处，领导成员中", "本分句依上下文确定的适用主体", "", "有散居少数民族公民", .duty⟩
theorem rule_510bd08061f5_30 (e : Evidence) :
    review check_510bd08061f5_30 e = outcome check_510bd08061f5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_510bd08061f5_30.context = .yes ∧ e.party check_510bd08061f5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510bd08061f5_30.action = .yes ∧ qualification check_510bd08061f5_30 e = .yes :=
  review_iff check_510bd08061f5_30 e
example : tests check_510bd08061f5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第十三条（节选）　尚未开放的不可移动文物，不得允许国内专业研究人员以外的人员参观、考察。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79b0a8d5c013_13 : Rule :=
  ⟨"尚未开放的不可移动文物，", "本分句依上下文确定的适用主体", "", "允许国内专业研究人员以外的人员参观、考察", .ban⟩
theorem rule_79b0a8d5c013_13 (e : Evidence) :
    review check_79b0a8d5c013_13 e = outcome check_79b0a8d5c013_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_79b0a8d5c013_13.context = .yes ∧ e.party check_79b0a8d5c013_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79b0a8d5c013_13.action = .yes ∧ qualification check_79b0a8d5c013_13 e = .yes :=
  review_iff check_79b0a8d5c013_13 e
example : tests check_79b0a8d5c013_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第四十条（节选）　通过公路从省外输入动物、动物产品的，货主或者承运人应当向输入地省人民政府设置在指定通道的公路动物卫生监督检查站报验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_788e56ce49a4_40 : Rule :=
  ⟨"通过公路从省外输入动物、动物产品的，货主或者承运人", "本分句依上下文确定的适用主体", "", "向输入地省人民政府设置在指定通道的公路动物卫生监督检查站报验", .duty⟩
theorem rule_788e56ce49a4_40 (e : Evidence) :
    review check_788e56ce49a4_40 e = outcome check_788e56ce49a4_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_788e56ce49a4_40.context = .yes ∧ e.party check_788e56ce49a4_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_788e56ce49a4_40.action = .yes ∧ qualification check_788e56ce49a4_40 e = .yes :=
  review_iff check_788e56ce49a4_40 e
example : tests check_788e56ce49a4_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五十七条（节选）　乡村兽医可以在乡村从事动物诊疗服务活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_788e56ce49a4_57 : Rule :=
  ⟨"乡村兽医", "本分句依上下文确定的适用主体", "", "在乡村从事动物诊疗服务活动", .choice⟩
theorem rule_788e56ce49a4_57 (e : Evidence) :
    review check_788e56ce49a4_57 e = outcome check_788e56ce49a4_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_788e56ce49a4_57.context = .yes ∧ e.party check_788e56ce49a4_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_788e56ce49a4_57.action = .yes ∧ qualification check_788e56ce49a4_57 e = .yes :=
  review_iff check_788e56ce49a4_57 e
example : tests check_788e56ce49a4_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六十一条（节选）　对检查中发现应当进行无害化处理的动物、动物产品进行无害化处理，所需费用由货主承担；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_788e56ce49a4_61 : Rule :=
  ⟨"对检查中发现", "本分句依上下文确定的适用主体", "", "进行无害化处理的动物、动物产品进行无害化处理，所需费用由货主承担", .duty⟩
theorem rule_788e56ce49a4_61 (e : Evidence) :
    review check_788e56ce49a4_61 e = outcome check_788e56ce49a4_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_788e56ce49a4_61.context = .yes ∧ e.party check_788e56ce49a4_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_788e56ce49a4_61.action = .yes ∧ qualification check_788e56ce49a4_61 e = .yes :=
  review_iff check_788e56ce49a4_61 e
example : tests check_788e56ce49a4_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二十一条（节选）　学校、幼儿园应当广泛普及未成年人健康知识，提供必要的卫生保健条件，协助卫生健康部门做好在校、在园未成年人的卫生保健工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b606c4ec4455_21 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "广泛普及未成年人健康知识，提供必要的卫生保健条件，协助卫生健康部门做好在校、在园未成年人的卫生保健工作", .duty⟩
theorem rule_b606c4ec4455_21 (e : Evidence) :
    review check_b606c4ec4455_21 e = outcome check_b606c4ec4455_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b606c4ec4455_21.context = .yes ∧ e.party check_b606c4ec4455_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b606c4ec4455_21.action = .yes ∧ qualification check_b606c4ec4455_21 e = .yes :=
  review_iff check_b606c4ec4455_21 e
example : tests check_b606c4ec4455_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二十九条（节选）　旅馆、宾馆、酒店、民宿、洗浴中心等住宿经营者接待未成年人入住，或者接待未成年人和成年人共同入住时，应当询问父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并按照规定做好信息登记；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b606c4ec4455_29 : Rule :=
  ⟨"旅馆、宾馆、酒店、民宿、洗浴中心等住宿经营者接待未成年人入住，或者接待未成年人和成年人共同入住时，", "本分句依上下文确定的适用主体", "", "询问父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并按照规定做好信息登记", .duty⟩
theorem rule_b606c4ec4455_29 (e : Evidence) :
    review check_b606c4ec4455_29 e = outcome check_b606c4ec4455_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b606c4ec4455_29.context = .yes ∧ e.party check_b606c4ec4455_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b606c4ec4455_29.action = .yes ∧ qualification check_b606c4ec4455_29 e = .yes :=
  review_iff check_b606c4ec4455_29 e
example : tests check_b606c4ec4455_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二十三条（节选）　在村镇规划区内建设二层（含二层）以上住宅，跨度、跨径超过9米或者高度超过3.5米的乡（镇）村企业、乡（镇）村公共设施和公益事业等建筑工程，必须由取得相应设计资质证书的单位设计，或者选用标准设计、通用设计。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19385eb33238_23 : Rule :=
  ⟨"在村镇规划区内建设二层（含二层）以上住宅，跨度、跨径超过9米或者高度超过3.5米的乡（镇）村企业、乡（镇）村公共设施和公益事业等建筑工程，", "本分句依上下文确定的适用主体", "", "由取得相应设计资质证书的单位设计，或者选用标准设计、通用设计", .duty⟩
theorem rule_19385eb33238_23 (e : Evidence) :
    review check_19385eb33238_23 e = outcome check_19385eb33238_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_19385eb33238_23.context = .yes ∧ e.party check_19385eb33238_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19385eb33238_23.action = .yes ∧ qualification check_19385eb33238_23 e = .yes :=
  review_iff check_19385eb33238_23 e
example : tests check_19385eb33238_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第三十四条（节选）　松花江流域农业生产经营者应当科学合理使用农药、化肥等农业投入品，科学处理、处置农业投入品包装废弃物、农用薄膜等农业废弃物，综合利用农作物秸秆。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d30df981da4e_34 : Rule :=
  ⟨"松花江流域农业生产经营者", "松花江流域农业生产经营者", "", "科学合理使用农药、化肥等农业投入品，科学处理、处置农业投入品包装废弃物、农用薄膜等农业废弃物，综合利用农作物秸秆", .duty⟩
theorem rule_d30df981da4e_34 (e : Evidence) :
    review check_d30df981da4e_34 e = outcome check_d30df981da4e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d30df981da4e_34.context = .yes ∧ e.party check_d30df981da4e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d30df981da4e_34.action = .yes ∧ qualification check_d30df981da4e_34 e = .yes :=
  review_iff check_d30df981da4e_34 e
example : tests check_d30df981da4e_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第四十八条（节选）　松花江流域县级以上人民政府应当采取合理配置水生生物等综合措施，对重要水生生物产卵场、索饵场、越冬场和洄游通道等进行重点保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d30df981da4e_48 : Rule :=
  ⟨"松花江流域县级以上人民政府", "松花江流域县级以上人民政府", "", "采取合理配置水生生物等综合措施，对重要水生生物产卵场、索饵场、越冬场和洄游通道等进行重点保护", .duty⟩
theorem rule_d30df981da4e_48 (e : Evidence) :
    review check_d30df981da4e_48 e = outcome check_d30df981da4e_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d30df981da4e_48.context = .yes ∧ e.party check_d30df981da4e_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d30df981da4e_48.action = .yes ∧ qualification check_d30df981da4e_48 e = .yes :=
  review_iff check_d30df981da4e_48 e
example : tests check_d30df981da4e_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第五条（节选）　发改、财政、公安、交通运输、住建、水利、农业农村等各有关部门应当按照各自职责，做好相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49e360636412_5 : Rule :=
  ⟨"发改、财政、公安、交通运输、住建、水利、农业农村等各有关部门", "发改、财政、公安、交通运输、住建、水利、农业农村等各有关部门", "", "按照各自职责，做好相关工作", .duty⟩
theorem rule_49e360636412_5 (e : Evidence) :
    review check_49e360636412_5 e = outcome check_49e360636412_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e360636412_5.context = .yes ∧ e.party check_49e360636412_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e360636412_5.action = .yes ∧ qualification check_49e360636412_5 e = .yes :=
  review_iff check_49e360636412_5 e
example : tests check_49e360636412_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第二十一条（节选）　勘查、开采矿藏和各项建设工程，应当不占或者少占林地；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab302f4a14e9_21 : Rule :=
  ⟨"勘查、开采矿藏和各项建设工程，", "本分句依上下文确定的适用主体", "", "不占或者少占林地", .duty⟩
theorem rule_ab302f4a14e9_21 (e : Evidence) :
    review check_ab302f4a14e9_21 e = outcome check_ab302f4a14e9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab302f4a14e9_21.context = .yes ∧ e.party check_ab302f4a14e9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab302f4a14e9_21.action = .yes ∧ qualification check_ab302f4a14e9_21 e = .yes :=
  review_iff check_ab302f4a14e9_21 e
example : tests check_ab302f4a14e9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第三十一条（节选）　占用或者征收林地的单位和个人，应当按照有关规定缴纳森林植被恢复费，并向被占用或者被征收林地的单位和个人支付林地补偿费、林木补偿费和安置补助费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab302f4a14e9_31 : Rule :=
  ⟨"占用或者征收林地的单位和个人，", "本分句依上下文确定的适用主体", "", "按照有关规定缴纳森林植被恢复费，并向被占用或者被征收林地的单位和个人支付林地补偿费、林木补偿费和安置补助费", .duty⟩
theorem rule_ab302f4a14e9_31 (e : Evidence) :
    review check_ab302f4a14e9_31 e = outcome check_ab302f4a14e9_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab302f4a14e9_31.context = .yes ∧ e.party check_ab302f4a14e9_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab302f4a14e9_31.action = .yes ∧ qualification check_ab302f4a14e9_31 e = .yes :=
  review_iff check_ab302f4a14e9_31 e
example : tests check_ab302f4a14e9_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第二十六条（节选）　申请领取具有植物新品种权的林木种子生产经营许可证的单位或者个人，应当征得植物新品种权所有人的书面同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ef15016643f_26 : Rule :=
  ⟨"申请领取具有植物新品种权的林木种子生产经营许可证的单位或者个人，", "本分句依上下文确定的适用主体", "", "征得植物新品种权所有人的书面同意", .duty⟩
theorem rule_5ef15016643f_26 (e : Evidence) :
    review check_5ef15016643f_26 e = outcome check_5ef15016643f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ef15016643f_26.context = .yes ∧ e.party check_5ef15016643f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ef15016643f_26.action = .yes ∧ qualification check_5ef15016643f_26 e = .yes :=
  review_iff check_5ef15016643f_26 e
example : tests check_5ef15016643f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第四十条（节选）　县级以上人民政府应当加快发展标准化服务业，培育标准化服务机构，引导企业、社会团体、教育机构、科研机构等参与标准化服务，推进标准化服务业与相关产业融合发展，提升标准化工作的社会化、市场化服务水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba6f621dd53e_40 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加快发展标准化服务业，培育标准化服务机构，引导企业、社会团体、教育机构、科研机构等参与标准化服务，推进标准化服务业与相关产业融合发展，提升标准化工作的社会化、市场化服务水平", .duty⟩
theorem rule_ba6f621dd53e_40 (e : Evidence) :
    review check_ba6f621dd53e_40 e = outcome check_ba6f621dd53e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba6f621dd53e_40.context = .yes ∧ e.party check_ba6f621dd53e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba6f621dd53e_40.action = .yes ∧ qualification check_ba6f621dd53e_40 e = .yes :=
  review_iff check_ba6f621dd53e_40 e
example : tests check_ba6f621dd53e_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十五条（节选）　国营的林业局、森林经营局、林场、苗圃和由省批准划定的防护林、特种用途林经营单位的林业用地面积及界线，除经原批准机关同意外，其他任何单位或个人不得变更或侵犯。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_686679d1da66_15 : Rule :=
  ⟨"国营的林业局、森林经营局、林场、苗圃和由省批准划定的防护林、特种用途林经营单位的林业用地面积及界线，除经原批准机关同意外", "其他任何单位或个人", "", "变更或侵犯", .ban⟩
theorem rule_686679d1da66_15 (e : Evidence) :
    review check_686679d1da66_15 e = outcome check_686679d1da66_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_686679d1da66_15.context = .yes ∧ e.party check_686679d1da66_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_686679d1da66_15.action = .yes ∧ qualification check_686679d1da66_15 e = .yes :=
  review_iff check_686679d1da66_15 e
example : tests check_686679d1da66_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四条（节选）　各级人民政府应当组织建立森林防火责任制，落实相关部门、单位森林防火责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_016e878c4211_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "组织建立森林防火责任制，落实相关部门、单位森林防火责任", .duty⟩
theorem rule_016e878c4211_4 (e : Evidence) :
    review check_016e878c4211_4 e = outcome check_016e878c4211_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_016e878c4211_4.context = .yes ∧ e.party check_016e878c4211_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016e878c4211_4.action = .yes ∧ qualification check_016e878c4211_4 e = .yes :=
  review_iff check_016e878c4211_4 e
example : tests check_016e878c4211_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十五条（节选）　对检查中发现存在森林火灾隐患的单位，县级以上人民政府林业主管部门应当下达森林火灾隐患整改通知书，责令限期整改，消除隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_016e878c4211_25 : Rule :=
  ⟨"对检查中发现存在森林火灾隐患的单位", "县级以上人民政府林业主管部门", "", "下达森林火灾隐患整改通知书，责令限期整改，消除隐患", .duty⟩
theorem rule_016e878c4211_25 (e : Evidence) :
    review check_016e878c4211_25 e = outcome check_016e878c4211_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_016e878c4211_25.context = .yes ∧ e.party check_016e878c4211_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016e878c4211_25.action = .yes ∧ qualification check_016e878c4211_25 e = .yes :=
  review_iff check_016e878c4211_25 e
example : tests check_016e878c4211_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第五十条（节选）　森林火灾发生后，火灾肇事者应当于当年或者次年采取更新造林措施，恢复火烧迹地森林植被；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_016e878c4211_50 : Rule :=
  ⟨"森林火灾发生后，火灾肇事者", "本分句依上下文确定的适用主体", "", "于当年或者次年采取更新造林措施，恢复火烧迹地森林植被", .duty⟩
theorem rule_016e878c4211_50 (e : Evidence) :
    review check_016e878c4211_50 e = outcome check_016e878c4211_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_016e878c4211_50.context = .yes ∧ e.party check_016e878c4211_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016e878c4211_50.action = .yes ∧ qualification check_016e878c4211_50 e = .yes :=
  review_iff check_016e878c4211_50 e
example : tests check_016e878c4211_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第七条（节选）　婚前医学检查的项目，按照国家规定执行，任何单位和个人不得增加或者减少。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef929c25537b_7 : Rule :=
  ⟨"婚前医学检查的项目，按照国家规定执行", "任何单位和个人", "", "增加或者减少", .ban⟩
theorem rule_ef929c25537b_7 (e : Evidence) :
    review check_ef929c25537b_7 e = outcome check_ef929c25537b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef929c25537b_7.context = .yes ∧ e.party check_ef929c25537b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef929c25537b_7.action = .yes ∧ qualification check_ef929c25537b_7 e = .yes :=
  review_iff check_ef929c25537b_7 e
example : tests check_ef929c25537b_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第十条（节选）　婚前医学检查证明、医学技术鉴定证明，婚姻登记机关应当保存２年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef929c25537b_10 : Rule :=
  ⟨"婚前医学检查证明、医学技术鉴定证明", "婚姻登记机关", "", "保存２年", .duty⟩
theorem rule_ef929c25537b_10 (e : Evidence) :
    review check_ef929c25537b_10 e = outcome check_ef929c25537b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef929c25537b_10.context = .yes ∧ e.party check_ef929c25537b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef929c25537b_10.action = .yes ∧ qualification check_ef929c25537b_10 e = .yes :=
  review_iff check_ef929c25537b_10 e
example : tests check_ef929c25537b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第十五条（节选）　提倡孕妇住院分娩，高危孕妇应当住院分娩；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef929c25537b_15 : Rule :=
  ⟨"提倡孕妇住院分娩，高危孕妇", "本分句依上下文确定的适用主体", "", "住院分娩", .duty⟩
theorem rule_ef929c25537b_15 (e : Evidence) :
    review check_ef929c25537b_15 e = outcome check_ef929c25537b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef929c25537b_15.context = .yes ∧ e.party check_ef929c25537b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef929c25537b_15.action = .yes ∧ qualification check_ef929c25537b_15 e = .yes :=
  review_iff check_ef929c25537b_15 e
example : tests check_ef929c25537b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第十七条（节选）　新生儿出生１５日内，其父母或者其他法定监护人应当持有接生人员签署的《出生医学记录卡》，到县级人民政府卫生行政部门指定的医疗保健机构为其领取《出生医学证明》；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef929c25537b_17 : Rule :=
  ⟨"新生儿出生１５日内，其父母或者其他法定监护人", "本分句依上下文确定的适用主体", "", "持有接生人员签署的《出生医学记录卡》，到县级人民政府卫生行政部门指定的医疗保健机构为其领取《出生医学证明》", .duty⟩
theorem rule_ef929c25537b_17 (e : Evidence) :
    review check_ef929c25537b_17 e = outcome check_ef929c25537b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef929c25537b_17.context = .yes ∧ e.party check_ef929c25537b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef929c25537b_17.action = .yes ∧ qualification check_ef929c25537b_17 e = .yes :=
  review_iff check_ef929c25537b_17 e
example : tests check_ef929c25537b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十三条（节选）　母婴保健医学技术鉴定组织应当在收到鉴定申请之日起３０日内作出鉴定结论；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef929c25537b_33 : Rule :=
  ⟨"母婴保健医学技术鉴定组织", "母婴保健医学技术鉴定组织", "", "在收到鉴定申请之日起３０日内作出鉴定结论", .duty⟩
theorem rule_ef929c25537b_33 (e : Evidence) :
    review check_ef929c25537b_33 e = outcome check_ef929c25537b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef929c25537b_33.context = .yes ∧ e.party check_ef929c25537b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef929c25537b_33.action = .yes ∧ qualification check_ef929c25537b_33 e = .yes :=
  review_iff check_ef929c25537b_33 e
example : tests check_ef929c25537b_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二十二条（节选）　各级气象主管机构应当在当地政府的领导下，加强对人工影响天气工作的组织实施和指导协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f629c603d43_22 : Rule :=
  ⟨"各级气象主管机构", "各级气象主管机构", "", "在当地政府的领导下，加强对人工影响天气工作的组织实施和指导协调", .duty⟩
theorem rule_9f629c603d43_22 (e : Evidence) :
    review check_9f629c603d43_22 e = outcome check_9f629c603d43_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f629c603d43_22.context = .yes ∧ e.party check_9f629c603d43_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f629c603d43_22.action = .yes ∧ qualification check_9f629c603d43_22 e = .yes :=
  review_iff check_9f629c603d43_22 e
example : tests check_9f629c603d43_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第三十三条（节选）　从事雷电防护装置检测的单位，应当依法取得国家规定的资质，并在核准的资质范围内从事雷电防护装置的检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa80754e2ce7_33 : Rule :=
  ⟨"从事雷电防护装置检测的单位，", "本分句依上下文确定的适用主体", "依法", "取得国家规定的资质，并在核准的资质范围内从事雷电防护装置的检测", .duty⟩
theorem rule_fa80754e2ce7_33 (e : Evidence) :
    review check_fa80754e2ce7_33 e = outcome check_fa80754e2ce7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa80754e2ce7_33.context = .yes ∧ e.party check_fa80754e2ce7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa80754e2ce7_33.action = .yes ∧ qualification check_fa80754e2ce7_33 e = .yes :=
  review_iff check_fa80754e2ce7_33 e
example : tests check_fa80754e2ce7_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第三十八条（节选）　县级以上气象主管机构及其所属的气象台站应当做好灾害性天气预报和气象灾害预警，提高预报、预警的准确率和时效性，发挥好气象防灾减灾的第一道防线作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa80754e2ce7_38 : Rule :=
  ⟨"县级以上气象主管机构及其所属的气象台站", "本分句依上下文确定的适用主体", "", "做好灾害性天气预报和气象灾害预警，提高预报、预警的准确率和时效性，发挥好气象防灾减灾的第一道防线作用", .duty⟩
theorem rule_fa80754e2ce7_38 (e : Evidence) :
    review check_fa80754e2ce7_38 e = outcome check_fa80754e2ce7_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa80754e2ce7_38.context = .yes ∧ e.party check_fa80754e2ce7_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa80754e2ce7_38.action = .yes ∧ qualification check_fa80754e2ce7_38 e = .yes :=
  review_iff check_fa80754e2ce7_38 e
example : tests check_fa80754e2ce7_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十九条（节选）　区域气象观测站、太阳辐射观测站、农业气象观测站、生态气象观测站、气象卫星地面接收站、大气本底站、酸雨监测站、沙尘暴监测站、大气成分观测站、雷电监测站、全球定位系统气象观测站、自动土壤水分观测站、交通气象观测站等气象探测设施探测环境的保护，应当严格执行国家规定的标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0821c50c221d_19 : Rule :=
  ⟨"区域气象观测站、太阳辐射观测站、农业气象观测站、生态气象观测站、气象卫星地面接收站、大气本底站、酸雨监测站、沙尘暴监测站、大气成分观测站、雷电监测站、全球定位系统气象观测站、自动土壤水分观测站、交通气象观测站等气象探测设施探测环境的保护，", "本分句依上下文确定的适用主体", "", "严格执行国家规定的标准", .duty⟩
theorem rule_0821c50c221d_19 (e : Evidence) :
    review check_0821c50c221d_19 e = outcome check_0821c50c221d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0821c50c221d_19.context = .yes ∧ e.party check_0821c50c221d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0821c50c221d_19.action = .yes ∧ qualification check_0821c50c221d_19 e = .yes :=
  review_iff check_0821c50c221d_19 e
example : tests check_0821c50c221d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第十四条（节选）　水网建设规划应当坚持工程建设与数字化一体推进，推进水网数字化、调度智能化、监测预警自动化，加强实体水网与数字水网融合，提升水网工程科技和智能化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c24229e3dc52_14 : Rule :=
  ⟨"水网建设规划", "水网建设规划", "", "坚持工程建设与数字化一体推进，推进水网数字化、调度智能化、监测预警自动化，加强实体水网与数字水网融合，提升水网工程科技和智能化水平", .duty⟩
theorem rule_c24229e3dc52_14 (e : Evidence) :
    review check_c24229e3dc52_14 e = outcome check_c24229e3dc52_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c24229e3dc52_14.context = .yes ∧ e.party check_c24229e3dc52_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c24229e3dc52_14.action = .yes ∧ qualification check_c24229e3dc52_14 e = .yes :=
  review_iff check_c24229e3dc52_14 e
example : tests check_c24229e3dc52_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十四条（节选）　已经开发利用水能资源的单位和个人，应当自本条例实施之日起缴纳水能资源开发利用权有偿出让金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a85a2dc4d327_14 : Rule :=
  ⟨"已经开发利用水能资源的单位和个人，", "本分句依上下文确定的适用主体", "", "自本条例实施之日起缴纳水能资源开发利用权有偿出让金", .duty⟩
theorem rule_a85a2dc4d327_14 (e : Evidence) :
    review check_a85a2dc4d327_14 e = outcome check_a85a2dc4d327_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a85a2dc4d327_14.context = .yes ∧ e.party check_a85a2dc4d327_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a85a2dc4d327_14.action = .yes ∧ qualification check_a85a2dc4d327_14 e = .yes :=
  review_iff check_a85a2dc4d327_14 e
example : tests check_a85a2dc4d327_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第五条（节选）　发展水路交通事业，应当统筹兼顾水生生物资源和水生态环境的保护，重点保护饮用水水源地、水生生物保护区和鸟类栖息地等重要、敏感生态功能区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b768892dad70_5 : Rule :=
  ⟨"发展水路交通事业，", "本分句依上下文确定的适用主体", "", "统筹兼顾水生生物资源和水生态环境的保护，重点保护饮用水水源地、水生生物保护区和鸟类栖息地等重要、敏感生态功能区", .duty⟩
theorem rule_b768892dad70_5 (e : Evidence) :
    review check_b768892dad70_5 e = outcome check_b768892dad70_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b768892dad70_5.context = .yes ∧ e.party check_b768892dad70_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b768892dad70_5.action = .yes ∧ qualification check_b768892dad70_5 e = .yes :=
  review_iff check_b768892dad70_5 e
example : tests check_b768892dad70_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第二十五条（节选）　实施测绘的单位使用的测绘仪器和设备，应当由具有合法资质的检验检测机构依法进行检定合格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d08c8f9923f_25 : Rule :=
  ⟨"实施测绘的单位使用的测绘仪器和设备，", "本分句依上下文确定的适用主体", "", "由具有合法资质的检验检测机构依法进行检定合格", .duty⟩
theorem rule_6d08c8f9923f_25 (e : Evidence) :
    review check_6d08c8f9923f_25 e = outcome check_6d08c8f9923f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d08c8f9923f_25.context = .yes ∧ e.party check_6d08c8f9923f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d08c8f9923f_25.action = .yes ∧ qualification check_6d08c8f9923f_25 e = .yes :=
  review_iff check_6d08c8f9923f_25 e
example : tests check_6d08c8f9923f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第二十七条（节选）　因施工等特殊情况需要使用明火作业的，应当经所在单位安全保卫部门和消防安全责任人审批，采取相应的消防安全措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25a3e998ed82_27 : Rule :=
  ⟨"因施工等特殊情况需要使用明火作业的，", "本分句依上下文确定的适用主体", "", "经所在单位安全保卫部门和消防安全责任人审批，采取相应的消防安全措施", .duty⟩
theorem rule_25a3e998ed82_27 (e : Evidence) :
    review check_25a3e998ed82_27 e = outcome check_25a3e998ed82_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_27.context = .yes ∧ e.party check_25a3e998ed82_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_27.action = .yes ∧ qualification check_25a3e998ed82_27 e = .yes :=
  review_iff check_25a3e998ed82_27 e
example : tests check_25a3e998ed82_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五十三条（节选）　公众聚集场所存在重大火灾隐患，经公安机关消防机构采取临时查封措施后，仍不消除火灾隐患的，公安机关消防机构可以撤销其消防安全合格证件，并将情况通报有关部门依法处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25a3e998ed82_53 : Rule :=
  ⟨"公众聚集场所存在重大火灾隐患，经公安机关消防机构采取临时查封措施后，仍不消除火灾隐患的", "公安机关消防机构", "", "撤销其消防安全合格证件，并将情况通报有关部门依法处理", .choice⟩
theorem rule_25a3e998ed82_53 (e : Evidence) :
    review check_25a3e998ed82_53 e = outcome check_25a3e998ed82_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_53.context = .yes ∧ e.party check_25a3e998ed82_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_53.action = .yes ∧ qualification check_25a3e998ed82_53 e = .yes :=
  review_iff check_25a3e998ed82_53 e
example : tests check_25a3e998ed82_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第十九条（节选）　渔业船舶和船用产品应当经渔业船舶检验机构检验，取得相应的检验证书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd30c5ab4628_19 : Rule :=
  ⟨"渔业船舶和船用产品", "渔业船舶和船用产品", "", "经渔业船舶检验机构检验，取得相应的检验证书", .duty⟩
theorem rule_cd30c5ab4628_19 (e : Evidence) :
    review check_cd30c5ab4628_19 e = outcome check_cd30c5ab4628_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd30c5ab4628_19.context = .yes ∧ e.party check_cd30c5ab4628_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd30c5ab4628_19.action = .yes ∧ qualification check_cd30c5ab4628_19 e = .yes :=
  review_iff check_cd30c5ab4628_19 e
example : tests check_cd30c5ab4628_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第二条（节选）　江河、湖泊等的湿地保护、利用及相关管理活动还应当适用有关法律、法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_09d8848d4898_2 : Rule :=
  ⟨"江河、湖泊等的湿地保护、利用及相关管理活动还", "本分句依上下文确定的适用主体", "", "适用有关法律、法规的规定", .duty⟩
theorem rule_09d8848d4898_2 (e : Evidence) :
    review check_09d8848d4898_2 e = outcome check_09d8848d4898_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_09d8848d4898_2.context = .yes ∧ e.party check_09d8848d4898_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09d8848d4898_2.action = .yes ∧ qualification check_09d8848d4898_2 e = .yes :=
  review_iff check_09d8848d4898_2 e
example : tests check_09d8848d4898_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八十八条（节选）　业主、物业使用人对侵害自身合法权益的行为，可以依法向人民法院提起诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98bb4f2a7df6_88 : Rule :=
  ⟨"业主、物业使用人对侵害自身合法权益的行为，", "本分句依上下文确定的适用主体", "依法", "向人民法院提起诉讼", .choice⟩
theorem rule_98bb4f2a7df6_88 (e : Evidence) :
    review check_98bb4f2a7df6_88 e = outcome check_98bb4f2a7df6_88.mode true ↔ e.sameEvent = true ∧
    e.applies check_98bb4f2a7df6_88.context = .yes ∧ e.party check_98bb4f2a7df6_88.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98bb4f2a7df6_88.action = .yes ∧ qualification check_98bb4f2a7df6_88 e = .yes :=
  review_iff check_98bb4f2a7df6_88 e
example : tests check_98bb4f2a7df6_88 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
