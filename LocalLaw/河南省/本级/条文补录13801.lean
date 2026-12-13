import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第八条（节选）　各片区所在地省辖市人民政府应当在本条例公布施行一年内，完成各片区管委会职责划转等工作。
适用语境与履行义务
-/
def check_47349151b751_8 : Rule :=
  ⟨"各片区所在地省辖市人民政府", "各片区所在地省辖市人民政府", "", "在本条例公布施行一年内，完成各片区管委会职责划转等工作", .duty⟩
theorem rule_47349151b751_8 (e : Evidence) :
    review check_47349151b751_8 e = outcome check_47349151b751_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_47349151b751_8.context = .yes ∧ e.party check_47349151b751_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47349151b751_8.action = .yes ∧ qualification check_47349151b751_8 e = .yes :=
  review_iff check_47349151b751_8 e
example : tests check_47349151b751_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二十一条（节选）　必要时，可以对游行经过的个别路段实行交通管制。
适用语境与选择办理
-/
def check_8fdd60fcc0de_21 : Rule :=
  ⟨"必要时", "必要时", "", "对游行经过的个别路段实行交通管制", .choice⟩
theorem rule_8fdd60fcc0de_21 (e : Evidence) :
    review check_8fdd60fcc0de_21 e = outcome check_8fdd60fcc0de_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fdd60fcc0de_21.context = .yes ∧ e.party check_8fdd60fcc0de_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fdd60fcc0de_21.action = .yes ∧ qualification check_8fdd60fcc0de_21 e = .yes :=
  review_iff check_8fdd60fcc0de_21 e
example : tests check_8fdd60fcc0de_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第十条（节选）　代表提出建议、批评和意见应当一事一议，内容明确具体，注重反映实际情况和问题。
适用语境与履行义务
-/
def check_399f28a2a29b_10 : Rule :=
  ⟨"代表提出建议、批评和意见", "代表提出建议、批评和意见", "", "一事一议，内容明确具体，注重反映实际情况和问题", .duty⟩
theorem rule_399f28a2a29b_10 (e : Evidence) :
    review check_399f28a2a29b_10 e = outcome check_399f28a2a29b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_399f28a2a29b_10.context = .yes ∧ e.party check_399f28a2a29b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_399f28a2a29b_10.action = .yes ∧ qualification check_399f28a2a29b_10 e = .yes :=
  review_iff check_399f28a2a29b_10 e
example : tests check_399f28a2a29b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十八条（节选）　提请省人大常委会会议审议的议案，应当在会议召开十日前提交省人大常委会。
适用语境与履行义务
-/
def check_eeb93629a5ec_18 : Rule :=
  ⟨"提请省人大常委会会议审议的议案", "提请省人大常委会会议审议的议案", "", "在会议召开十日前提交省人大常委会", .duty⟩
theorem rule_eeb93629a5ec_18 (e : Evidence) :
    review check_eeb93629a5ec_18 e = outcome check_eeb93629a5ec_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_eeb93629a5ec_18.context = .yes ∧ e.party check_eeb93629a5ec_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eeb93629a5ec_18.action = .yes ∧ qualification check_eeb93629a5ec_18 e = .yes :=
  review_iff check_eeb93629a5ec_18 e
example : tests check_eeb93629a5ec_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十一条（节选）　提请省人大常委会会议审议的报告，应当在会议召开十日前提交省人大常委会。
适用语境与履行义务
-/
def check_eeb93629a5ec_31 : Rule :=
  ⟨"提请省人大常委会会议审议的报告", "提请省人大常委会会议审议的报告", "", "在会议召开十日前提交省人大常委会", .duty⟩
theorem rule_eeb93629a5ec_31 (e : Evidence) :
    review check_eeb93629a5ec_31 e = outcome check_eeb93629a5ec_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_eeb93629a5ec_31.context = .yes ∧ e.party check_eeb93629a5ec_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eeb93629a5ec_31.action = .yes ∧ qualification check_eeb93629a5ec_31 e = .yes :=
  review_iff check_eeb93629a5ec_31 e
example : tests check_eeb93629a5ec_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第十一条（节选）　协商双方可以书面委托本企业以外的专业人员作为本方协商代表。
限定方式与选择办理
-/
def check_1cd99d1303c2_11 : Rule :=
  ⟨"协商双方", "协商双方", "书面", "委托本企业以外的专业人员作为本方协商代表", .choice⟩
theorem rule_1cd99d1303c2_11 (e : Evidence) :
    review check_1cd99d1303c2_11 e = outcome check_1cd99d1303c2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd99d1303c2_11.context = .yes ∧ e.party check_1cd99d1303c2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd99d1303c2_11.action = .yes ∧ qualification check_1cd99d1303c2_11 e = .yes :=
  review_iff check_1cd99d1303c2_11 e
example : tests check_1cd99d1303c2_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十条（节选）　集体合同期满前六十日内，双方应当进行协商，重新签订集体合同。
适用语境与履行义务
-/
def check_7badb2e6bccf_20 : Rule :=
  ⟨"集体合同期满前六十日内", "双方", "", "进行协商，重新签订集体合同", .duty⟩
theorem rule_7badb2e6bccf_20 (e : Evidence) :
    review check_7badb2e6bccf_20 e = outcome check_7badb2e6bccf_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7badb2e6bccf_20.context = .yes ∧ e.party check_7badb2e6bccf_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7badb2e6bccf_20.action = .yes ∧ qualification check_7badb2e6bccf_20 e = .yes :=
  review_iff check_7badb2e6bccf_20 e
example : tests check_7badb2e6bccf_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第七十条（节选）　依法确需对经营主体的法定代表人、主要管理人员以及实际控制人，采取限制人身自由措施的，应当按照法律规定的权限、条件和程序进行。
适用语境与履行义务
-/
def check_691b26ad3739_70 : Rule :=
  ⟨"依法确需对经营主体的法定代表人、主要管理人员以及实际控制人，采取限制人身自由措施的", "依法确需对经营主体的法定代表人、主要管理人员以及实际控制人，采取限制人身自由措施的", "", "按照法律规定的权限、条件和程序进行", .duty⟩
theorem rule_691b26ad3739_70 (e : Evidence) :
    review check_691b26ad3739_70 e = outcome check_691b26ad3739_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_691b26ad3739_70.context = .yes ∧ e.party check_691b26ad3739_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_691b26ad3739_70.action = .yes ∧ qualification check_691b26ad3739_70 e = .yes :=
  review_iff check_691b26ad3739_70 e
example : tests check_691b26ad3739_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第七条（节选）　编制信息化发展规划，应当从实际出发，科学预测本行政区域经济和社会发展的需要，统筹协调，使信息化建设规模、建设水平同经济和社会发展水平相适应，与相关规划相衔接。
适用语境与履行义务
-/
def check_87e005b3f4a7_7 : Rule :=
  ⟨"编制信息化发展规划", "编制信息化发展规划", "", "从实际出发，科学预测本行政区域经济和社会发展的需要，统筹协调，使信息化建设规模、建设水平同经济和社会发展水平相适应，与相关规划相衔接", .duty⟩
theorem rule_87e005b3f4a7_7 (e : Evidence) :
    review check_87e005b3f4a7_7 e = outcome check_87e005b3f4a7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_87e005b3f4a7_7.context = .yes ∧ e.party check_87e005b3f4a7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87e005b3f4a7_7.action = .yes ∧ qualification check_87e005b3f4a7_7 e = .yes :=
  review_iff check_87e005b3f4a7_7 e
example : tests check_87e005b3f4a7_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十一条（节选）　经营者不得捏造、散布虚伪事实，损害竞争对手的商业信誉、商品声誉。
适用语境与禁止行为
-/
def check_3f887d66067d_21 : Rule :=
  ⟨"经营者", "经营者", "", "捏造、散布虚伪事实，损害竞争对手的商业信誉、商品声誉", .ban⟩
theorem rule_3f887d66067d_21 (e : Evidence) :
    review check_3f887d66067d_21 e = outcome check_3f887d66067d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f887d66067d_21.context = .yes ∧ e.party check_3f887d66067d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f887d66067d_21.action = .yes ∧ qualification check_3f887d66067d_21 e = .yes :=
  review_iff check_3f887d66067d_21 e
example : tests check_3f887d66067d_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第十九条（节选）　人大常委会、人民政府、监察委员会、人民法院、人民检察院认为规范性文件存在本条例第十六条、第十七条所列情形之一的，可以向接受备案的人大常委会提出书面审查要求。
适用语境与选择办理
-/
def check_d76a9909748f_19 : Rule :=
  ⟨"人大常委会、人民政府、监察委员会、人民法院、人民检察院认为规范性文件存在本条例第十六条、第十七条所列情形之一的", "人大常委会、人民政府、监察委员会、人民法院、人民检察院认为规范性文件存在本条例第十六条、第十七条所列情形之一的", "", "向接受备案的人大常委会提出书面审查要求", .choice⟩
theorem rule_d76a9909748f_19 (e : Evidence) :
    review check_d76a9909748f_19 e = outcome check_d76a9909748f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d76a9909748f_19.context = .yes ∧ e.party check_d76a9909748f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d76a9909748f_19.action = .yes ∧ qualification check_d76a9909748f_19 e = .yes :=
  review_iff check_d76a9909748f_19 e
example : tests check_d76a9909748f_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十六条（节选）　依法取得土地使用权的个人，其土地使用权可以继承。
适用语境与选择办理
-/
def check_169e13b00238_56 : Rule :=
  ⟨"依法取得土地使用权的个人", "其土地使用权", "", "继承", .choice⟩
theorem rule_169e13b00238_56 (e : Evidence) :
    review check_169e13b00238_56 e = outcome check_169e13b00238_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_169e13b00238_56.context = .yes ∧ e.party check_169e13b00238_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_169e13b00238_56.action = .yes ∧ qualification check_169e13b00238_56 e = .yes :=
  review_iff check_169e13b00238_56 e
example : tests check_169e13b00238_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，统筹发展和安全，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，着力实现本质安全，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_7112b0c8b543_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，统筹发展和安全，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，着力实现本质安全，从源头上防范化解重大安全风险", .duty⟩
theorem rule_7112b0c8b543_3 (e : Evidence) :
    review check_7112b0c8b543_3 e = outcome check_7112b0c8b543_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_3.context = .yes ∧ e.party check_7112b0c8b543_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_3.action = .yes ∧ qualification check_7112b0c8b543_3 e = .yes :=
  review_iff check_7112b0c8b543_3 e
example : tests check_7112b0c8b543_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第十七条（节选）　其他生产经营单位的主要负责人和安全生产管理人员应当具备与本单位所从事的生产经营活动相应的安全生产知识和管理能力。
适用语境与履行义务
-/
def check_7112b0c8b543_17 : Rule :=
  ⟨"其他生产经营单位的主要负责人和安全生产管理人员", "其他生产经营单位的主要负责人和安全生产管理人员", "", "具备与本单位所从事的生产经营活动相应的安全生产知识和管理能力", .duty⟩
theorem rule_7112b0c8b543_17 (e : Evidence) :
    review check_7112b0c8b543_17 e = outcome check_7112b0c8b543_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_17.context = .yes ∧ e.party check_7112b0c8b543_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_17.action = .yes ∧ qualification check_7112b0c8b543_17 e = .yes :=
  review_iff check_7112b0c8b543_17 e
example : tests check_7112b0c8b543_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十五条（节选）　矿山井下作业带班负责人应当与当班作业人员同时下井、同时升井。
适用语境与履行义务
-/
def check_7112b0c8b543_35 : Rule :=
  ⟨"矿山井下作业带班负责人", "矿山井下作业带班负责人", "", "与当班作业人员同时下井、同时升井", .duty⟩
theorem rule_7112b0c8b543_35 (e : Evidence) :
    review check_7112b0c8b543_35 e = outcome check_7112b0c8b543_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7112b0c8b543_35.context = .yes ∧ e.party check_7112b0c8b543_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7112b0c8b543_35.action = .yes ∧ qualification check_7112b0c8b543_35 e = .yes :=
  review_iff check_7112b0c8b543_35 e
example : tests check_7112b0c8b543_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_f1c7849e8b92_3 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_f1c7849e8b92_3 (e : Evidence) :
    review check_f1c7849e8b92_3 e = outcome check_f1c7849e8b92_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1c7849e8b92_3.context = .yes ∧ e.party check_f1c7849e8b92_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1c7849e8b92_3.action = .yes ∧ qualification check_f1c7849e8b92_3 e = .yes :=
  review_iff check_f1c7849e8b92_3 e
example : tests check_f1c7849e8b92_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第九条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_d2dd28b37cc8_9 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_d2dd28b37cc8_9 (e : Evidence) :
    review check_d2dd28b37cc8_9 e = outcome check_d2dd28b37cc8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2dd28b37cc8_9.context = .yes ∧ e.party check_d2dd28b37cc8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2dd28b37cc8_9.action = .yes ∧ qualification check_d2dd28b37cc8_9 e = .yes :=
  review_iff check_d2dd28b37cc8_9 e
example : tests check_d2dd28b37cc8_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第四十一条（节选）　专家应当由招标人从国务院有关部门专家名册、省人民政府有关部门专家名册或招标代理机构专家库内的相关专业的专家名单中采取随机抽取方式确定。
适用语境与履行义务
-/
def check_25a91bd07b24_41 : Rule :=
  ⟨"专家", "专家", "", "由招标人从国务院有关部门专家名册、省人民政府有关部门专家名册或招标代理机构专家库内的相关专业的专家名单中采取随机抽取方式确定", .duty⟩
theorem rule_25a91bd07b24_41 (e : Evidence) :
    review check_25a91bd07b24_41 e = outcome check_25a91bd07b24_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a91bd07b24_41.context = .yes ∧ e.party check_25a91bd07b24_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a91bd07b24_41.action = .yes ∧ qualification check_25a91bd07b24_41 e = .yes :=
  review_iff check_25a91bd07b24_41 e
example : tests check_25a91bd07b24_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第九条（节选）　村民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_d0c5150030bb_9 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_d0c5150030bb_9 (e : Evidence) :
    review check_d0c5150030bb_9 e = outcome check_d0c5150030bb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0c5150030bb_9.context = .yes ∧ e.party check_d0c5150030bb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0c5150030bb_9.action = .yes ∧ qualification check_d0c5150030bb_9 e = .yes :=
  review_iff check_d0c5150030bb_9 e
example : tests check_d0c5150030bb_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第六条（节选）　新闻媒体应当大力宣传促进就业的法律、法规和政策，宣传各地、各有关部门和单位促进就业的好做法，宣传劳动者转变就业观念、自主创业、自谋职业和用人单位承担社会责任、促进就业的典型经验，为就业工作营造良好的舆论环境和社会氛围。
适用语境与履行义务
-/
def check_c4e74e50d9c5_6 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "大力宣传促进就业的法律、法规和政策，宣传各地、各有关部门和单位促进就业的好做法，宣传劳动者转变就业观念、自主创业、自谋职业和用人单位承担社会责任、促进就业的典型经验，为就业工作营造良好的舆论环境和社会氛围", .duty⟩
theorem rule_c4e74e50d9c5_6 (e : Evidence) :
    review check_c4e74e50d9c5_6 e = outcome check_c4e74e50d9c5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4e74e50d9c5_6.context = .yes ∧ e.party check_c4e74e50d9c5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4e74e50d9c5_6.action = .yes ∧ qualification check_c4e74e50d9c5_6 e = .yes :=
  review_iff check_c4e74e50d9c5_6 e
example : tests check_c4e74e50d9c5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第四十一条（节选）　任何单位和个人都有保护广播电视设施的义务，对危害广播电视设施的行为，有权制止并向有关部门报告。
适用语境与行使权利
-/
def check_ea0cb3dc4372_41 : Rule :=
  ⟨"任何单位和个人都有保护广播电视设施的义务，对危害广播电视设施的行为", "任何单位和个人都有保护广播电视设施的义务，对危害广播电视设施的行为", "", "制止并向有关部门报告", .right⟩
theorem rule_ea0cb3dc4372_41 (e : Evidence) :
    review check_ea0cb3dc4372_41 e = outcome check_ea0cb3dc4372_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0cb3dc4372_41.context = .yes ∧ e.party check_ea0cb3dc4372_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0cb3dc4372_41.action = .yes ∧ qualification check_ea0cb3dc4372_41 e = .yes :=
  review_iff check_ea0cb3dc4372_41 e
example : tests check_ea0cb3dc4372_41 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三十八条（节选）　建设工程在设计寿命年限内因设计、地基基础和主体结构等存在质量缺陷造成人身或者财产损害的，责任方应当向受损害方依法给予赔偿。
适用语境与履行义务
-/
def check_904001405ac8_38 : Rule :=
  ⟨"建设工程在设计寿命年限内因设计、地基基础和主体结构等存在质量缺陷造成人身或者财产损害的", "责任方", "", "向受损害方依法给予赔偿", .duty⟩
theorem rule_904001405ac8_38 (e : Evidence) :
    review check_904001405ac8_38 e = outcome check_904001405ac8_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_904001405ac8_38.context = .yes ∧ e.party check_904001405ac8_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_904001405ac8_38.action = .yes ∧ qualification check_904001405ac8_38 e = .yes :=
  review_iff check_904001405ac8_38 e
example : tests check_904001405ac8_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第二十三条（节选）　省、设区的市人民政府征兵办公室应当对本行政区域的征兵体检站设置情况进行检查。
适用语境与履行义务
-/
def check_84b20201eed3_23 : Rule :=
  ⟨"省、设区的市人民政府征兵办公室", "省、设区的市人民政府征兵办公室", "", "对本行政区域的征兵体检站设置情况进行检查", .duty⟩
theorem rule_84b20201eed3_23 (e : Evidence) :
    review check_84b20201eed3_23 e = outcome check_84b20201eed3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b20201eed3_23.context = .yes ∧ e.party check_84b20201eed3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b20201eed3_23.action = .yes ∧ qualification check_84b20201eed3_23 e = .yes :=
  review_iff check_84b20201eed3_23 e
example : tests check_84b20201eed3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第三十三条（节选）　设施管理维护单位应当加强日常检查，保证设施完好和正常使用。
适用语境与履行义务
-/
def check_ac54bbdeaf28_33 : Rule :=
  ⟨"设施管理维护单位", "设施管理维护单位", "", "加强日常检查，保证设施完好和正常使用", .duty⟩
theorem rule_ac54bbdeaf28_33 (e : Evidence) :
    review check_ac54bbdeaf28_33 e = outcome check_ac54bbdeaf28_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac54bbdeaf28_33.context = .yes ∧ e.party check_ac54bbdeaf28_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac54bbdeaf28_33.action = .yes ∧ qualification check_ac54bbdeaf28_33 e = .yes :=
  review_iff check_ac54bbdeaf28_33 e
example : tests check_ac54bbdeaf28_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第五条（节选）　暂住人口的劳务及经营活动、人身财产等合法权益受法律保护，任何单位和个人不得侵犯。
适用语境与禁止行为
-/
def check_97a24fc89460_5 : Rule :=
  ⟨"暂住人口的劳务及经营活动、人身财产等合法权益受法律保护", "任何单位和个人", "", "侵犯", .ban⟩
theorem rule_97a24fc89460_5 (e : Evidence) :
    review check_97a24fc89460_5 e = outcome check_97a24fc89460_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_97a24fc89460_5.context = .yes ∧ e.party check_97a24fc89460_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97a24fc89460_5.action = .yes ∧ qualification check_97a24fc89460_5 e = .yes :=
  review_iff check_97a24fc89460_5 e
example : tests check_97a24fc89460_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第二十四条（节选）　进行勘查、开采矿藏和各项工程建设，应当不占或者少占林地。
适用语境与履行义务
-/
def check_d27e3fa95473_24 : Rule :=
  ⟨"进行勘查、开采矿藏和各项工程建设", "进行勘查、开采矿藏和各项工程建设", "", "不占或者少占林地", .duty⟩
theorem rule_d27e3fa95473_24 (e : Evidence) :
    review check_d27e3fa95473_24 e = outcome check_d27e3fa95473_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d27e3fa95473_24.context = .yes ∧ e.party check_d27e3fa95473_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d27e3fa95473_24.action = .yes ∧ qualification check_d27e3fa95473_24 e = .yes :=
  review_iff check_d27e3fa95473_24 e
example : tests check_d27e3fa95473_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第五十九条（节选）　加油站、采油厂、储油库等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染。
适用语境与履行义务
-/
def check_59572cad7cb7_59 : Rule :=
  ⟨"加油站、采油厂、储油库等的地下油罐", "加油站、采油厂、储油库等的地下油罐", "", "使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染", .duty⟩
theorem rule_59572cad7cb7_59 (e : Evidence) :
    review check_59572cad7cb7_59 e = outcome check_59572cad7cb7_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_59572cad7cb7_59.context = .yes ∧ e.party check_59572cad7cb7_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59572cad7cb7_59.action = .yes ∧ qualification check_59572cad7cb7_59 e = .yes :=
  review_iff check_59572cad7cb7_59 e
example : tests check_59572cad7cb7_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六十二条（节选）　依法划定的保护区应当向社会公布。
适用语境与履行义务
-/
def check_59572cad7cb7_62 : Rule :=
  ⟨"依法划定的保护区", "依法划定的保护区", "", "向社会公布", .duty⟩
theorem rule_59572cad7cb7_62 (e : Evidence) :
    review check_59572cad7cb7_62 e = outcome check_59572cad7cb7_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_59572cad7cb7_62.context = .yes ∧ e.party check_59572cad7cb7_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59572cad7cb7_62.action = .yes ∧ qualification check_59572cad7cb7_62 e = .yes :=
  review_iff check_59572cad7cb7_62 e
example : tests check_59572cad7cb7_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第六十六条（节选）　工商、文化等有关部门应当依法处理。
限定方式与履行义务
-/
def check_c61207ddad50_66 : Rule :=
  ⟨"工商、文化等有关部门", "工商、文化等有关部门", "依法", "处理", .duty⟩
theorem rule_c61207ddad50_66 (e : Evidence) :
    review check_c61207ddad50_66 e = outcome check_c61207ddad50_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61207ddad50_66.context = .yes ∧ e.party check_c61207ddad50_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61207ddad50_66.action = .yes ∧ qualification check_c61207ddad50_66 e = .yes :=
  review_iff check_c61207ddad50_66 e
example : tests check_c61207ddad50_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第三十八条（节选）　对错判、错罚的涉案财物，应当在确认后及时退还。
适用语境与履行义务
-/
def check_7a7a9e3bc31f_38 : Rule :=
  ⟨"对错判、错罚的涉案财物", "对错判、错罚的涉案财物", "", "在确认后及时退还", .duty⟩
theorem rule_7a7a9e3bc31f_38 (e : Evidence) :
    review check_7a7a9e3bc31f_38 e = outcome check_7a7a9e3bc31f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a7a9e3bc31f_38.context = .yes ∧ e.party check_7a7a9e3bc31f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a7a9e3bc31f_38.action = .yes ∧ qualification check_7a7a9e3bc31f_38 e = .yes :=
  review_iff check_7a7a9e3bc31f_38 e
example : tests check_7a7a9e3bc31f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第十一条（节选）　交通枢纽站点、广场、公园等公共场所的管理单位，城市公共交通工具的运营单位，应当通过其设置或者管理的宣传栏、公共视听载体等设施开展献血公益宣传。
适用语境与履行义务
-/
def check_0b11df94ac09_11 : Rule :=
  ⟨"交通枢纽站点、广场、公园等公共场所的管理单位，城市公共交通工具的运营单位", "交通枢纽站点、广场、公园等公共场所的管理单位，城市公共交通工具的运营单位", "", "通过其设置或者管理的宣传栏、公共视听载体等设施开展献血公益宣传", .duty⟩
theorem rule_0b11df94ac09_11 (e : Evidence) :
    review check_0b11df94ac09_11 e = outcome check_0b11df94ac09_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b11df94ac09_11.context = .yes ∧ e.party check_0b11df94ac09_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b11df94ac09_11.action = .yes ∧ qualification check_0b11df94ac09_11 e = .yes :=
  review_iff check_0b11df94ac09_11 e
example : tests check_0b11df94ac09_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第八条（节选）　县级以上人民政府有关部门、电信管理机构、电信业务经营者、新闻媒体应当加强电信安全、电信基础设施保护、电磁辐射知识等宣传。
适用语境与履行义务
-/
def check_c2668f00ea28_8 : Rule :=
  ⟨"县级以上人民政府有关部门、电信管理机构、电信业务经营者、新闻媒体", "县级以上人民政府有关部门、电信管理机构、电信业务经营者、新闻媒体", "", "加强电信安全、电信基础设施保护、电磁辐射知识等宣传", .duty⟩
theorem rule_c2668f00ea28_8 (e : Evidence) :
    review check_c2668f00ea28_8 e = outcome check_c2668f00ea28_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2668f00ea28_8.context = .yes ∧ e.party check_c2668f00ea28_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2668f00ea28_8.action = .yes ∧ qualification check_c2668f00ea28_8 e = .yes :=
  review_iff check_c2668f00ea28_8 e
example : tests check_c2668f00ea28_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十六条（节选）　民政部门应当按照规定做好尚未就业的刑满释放人员、解除劳动教养人员的最低生活保障工作。
适用语境与履行义务
-/
def check_e3c15382db1c_16 : Rule :=
  ⟨"民政部门", "民政部门", "", "按照规定做好尚未就业的刑满释放人员、解除劳动教养人员的最低生活保障工作", .duty⟩
theorem rule_e3c15382db1c_16 (e : Evidence) :
    review check_e3c15382db1c_16 e = outcome check_e3c15382db1c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3c15382db1c_16.context = .yes ∧ e.party check_e3c15382db1c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3c15382db1c_16.action = .yes ∧ qualification check_e3c15382db1c_16 e = .yes :=
  review_iff check_e3c15382db1c_16 e
example : tests check_e3c15382db1c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第十七条（节选）　河南省科学院应当聚焦特色优势产业的共性关键技术、助力传统产业转型升级、培育壮大新兴与未来产业，与设区的市、县（市、区）人民政府、高等院校、科研院所、企业合作，共建参建研发机构，充分发挥支撑经济社会高质量发展的作用。
适用语境与履行义务
-/
def check_beedab703199_17 : Rule :=
  ⟨"河南省科学院", "河南省科学院", "", "聚焦特色优势产业的共性关键技术、助力传统产业转型升级、培育壮大新兴与未来产业，与设区的市、县（市、区）人民政府、高等院校、科研院所、企业合作，共建参建研发机构，充分发挥支撑经济社会高质量发展的作用", .duty⟩
theorem rule_beedab703199_17 (e : Evidence) :
    review check_beedab703199_17 e = outcome check_beedab703199_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_beedab703199_17.context = .yes ∧ e.party check_beedab703199_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beedab703199_17.action = .yes ∧ qualification check_beedab703199_17 e = .yes :=
  review_iff check_beedab703199_17 e
example : tests check_beedab703199_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第八条（节选）　收到投诉、举报的部门应当及时处理。
限定方式与履行义务
-/
def check_01a0511e2fc0_8 : Rule :=
  ⟨"收到投诉、举报的部门", "收到投诉、举报的部门", "及时", "处理", .duty⟩
theorem rule_01a0511e2fc0_8 (e : Evidence) :
    review check_01a0511e2fc0_8 e = outcome check_01a0511e2fc0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_01a0511e2fc0_8.context = .yes ∧ e.party check_01a0511e2fc0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01a0511e2fc0_8.action = .yes ∧ qualification check_01a0511e2fc0_8 e = .yes :=
  review_iff check_01a0511e2fc0_8 e
example : tests check_01a0511e2fc0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第十五条（节选）　经国务院批准，省人民政府可以决定一个行政机关行使有关行政机关的行政许可权。
适用语境与选择办理
-/
def check_65b80b004d44_15 : Rule :=
  ⟨"经国务院批准", "省人民政府", "", "决定一个行政机关行使有关行政机关的行政许可权", .choice⟩
theorem rule_65b80b004d44_15 (e : Evidence) :
    review check_65b80b004d44_15 e = outcome check_65b80b004d44_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_65b80b004d44_15.context = .yes ∧ e.party check_65b80b004d44_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65b80b004d44_15.action = .yes ∧ qualification check_65b80b004d44_15 e = .yes :=
  review_iff check_65b80b004d44_15 e
example : tests check_65b80b004d44_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二条（节选）　凡在本省行政区域内使用计量单位，建立计量标准，开展计量认证，进行计量检定、校准、测试，制造（含组装）、修理（含改造、安装）、进口、销售、使用计量器具，出具计量公证数据，对产（商）品、服务量进行计量结算，实施计量监督管理等，必须遵守国家有关规定和本条例。
适用语境与履行义务
-/
def check_12406aee531a_2 : Rule :=
  ⟨"凡在本省行政区域内使用计量单位，建立计量标准，开展计量认证，进行计量检定、校准、测试，制造（含组装）、修理（含改造、安装）、进口、销售、使用计量器具，出具计量公证数据，对产（商）品、服务量进行计量结算，实施计量监督管理等", "凡在本省行政区域内使用计量单位，建立计量标准，开展计量认证，进行计量检定、校准、测试，制造（含组装）、修理（含改造、安装）、进口、销售、使用计量器具，出具计量公证数据，对产（商）品、服务量进行计量结算，实施计量监督管理等", "", "遵守国家有关规定和本条例", .duty⟩
theorem rule_12406aee531a_2 (e : Evidence) :
    review check_12406aee531a_2 e = outcome check_12406aee531a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_12406aee531a_2.context = .yes ∧ e.party check_12406aee531a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12406aee531a_2.action = .yes ∧ qualification check_12406aee531a_2 e = .yes :=
  review_iff check_12406aee531a_2 e
example : tests check_12406aee531a_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第二十五条（节选）　工资分配应当遵循按劳分配原则，实行同工同酬。
适用语境与履行义务
-/
def check_22cf6d0080c0_25 : Rule :=
  ⟨"工资分配", "工资分配", "", "遵循按劳分配原则，实行同工同酬", .duty⟩
theorem rule_22cf6d0080c0_25 (e : Evidence) :
    review check_22cf6d0080c0_25 e = outcome check_22cf6d0080c0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_22cf6d0080c0_25.context = .yes ∧ e.party check_22cf6d0080c0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22cf6d0080c0_25.action = .yes ∧ qualification check_22cf6d0080c0_25 e = .yes :=
  review_iff check_22cf6d0080c0_25 e
example : tests check_22cf6d0080c0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十五条（节选）　河道工程护坝地和护路地的用地，属于集体土地的，由县级以上人民政府按规定依法征收后划拨给黄河河务部门，任何单位和个人不得侵占。
适用语境与禁止行为
-/
def check_c05832e41427_15 : Rule :=
  ⟨"河道工程护坝地和护路地的用地，属于集体土地的，由县级以上人民政府按规定依法征收后划拨给黄河河务部门", "任何单位和个人", "", "侵占", .ban⟩
theorem rule_c05832e41427_15 (e : Evidence) :
    review check_c05832e41427_15 e = outcome check_c05832e41427_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c05832e41427_15.context = .yes ∧ e.party check_c05832e41427_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c05832e41427_15.action = .yes ∧ qualification check_c05832e41427_15 e = .yes :=
  review_iff check_c05832e41427_15 e
example : tests check_c05832e41427_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第六条（节选）　黄河河道管理范围内的自然保护地保护管理机构应当做好河道管理的相关工作。
适用语境与履行义务
-/
def check_af5bc69ebd3e_6 : Rule :=
  ⟨"黄河河道管理范围内的自然保护地保护管理机构", "黄河河道管理范围内的自然保护地保护管理机构", "", "做好河道管理的相关工作", .duty⟩
theorem rule_af5bc69ebd3e_6 (e : Evidence) :
    review check_af5bc69ebd3e_6 e = outcome check_af5bc69ebd3e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5bc69ebd3e_6.context = .yes ∧ e.party check_af5bc69ebd3e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5bc69ebd3e_6.action = .yes ∧ qualification check_af5bc69ebd3e_6 e = .yes :=
  review_iff check_af5bc69ebd3e_6 e
example : tests check_af5bc69ebd3e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十六条（节选）　实验区应当按照智慧城市、海绵城市、绿色城市的理念，构建集约有序的城市空间，提升城市建设品质，促进人居环境改善。
适用语境与履行义务
-/
def check_06a9b1e47c9b_16 : Rule :=
  ⟨"实验区", "实验区", "", "按照智慧城市、海绵城市、绿色城市的理念，构建集约有序的城市空间，提升城市建设品质，促进人居环境改善", .duty⟩
theorem rule_06a9b1e47c9b_16 (e : Evidence) :
    review check_06a9b1e47c9b_16 e = outcome check_06a9b1e47c9b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a9b1e47c9b_16.context = .yes ∧ e.party check_06a9b1e47c9b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a9b1e47c9b_16.action = .yes ∧ qualification check_06a9b1e47c9b_16 e = .yes :=
  review_iff check_06a9b1e47c9b_16 e
example : tests check_06a9b1e47c9b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十一条（节选）　实验区应当在新一代信息技术、电子商务、大数据、云计算等领域培育特色优势产业，建设以智能终端为代表的世界级电子信息先进制造业集群，形成跨境电商、现代物流、智能制造、智慧城市等新技术、新业态、新模式、新产业创新发展高地。
适用语境与履行义务
-/
def check_06a9b1e47c9b_21 : Rule :=
  ⟨"实验区", "实验区", "", "在新一代信息技术、电子商务、大数据、云计算等领域培育特色优势产业，建设以智能终端为代表的世界级电子信息先进制造业集群，形成跨境电商、现代物流、智能制造、智慧城市等新技术、新业态、新模式、新产业创新发展高地", .duty⟩
theorem rule_06a9b1e47c9b_21 (e : Evidence) :
    review check_06a9b1e47c9b_21 e = outcome check_06a9b1e47c9b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a9b1e47c9b_21.context = .yes ∧ e.party check_06a9b1e47c9b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a9b1e47c9b_21.action = .yes ∧ qualification check_06a9b1e47c9b_21 e = .yes :=
  review_iff check_06a9b1e47c9b_21 e
example : tests check_06a9b1e47c9b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十四条（节选）　实验区应当简政放权、放管结合、优化服务，提高行政效能，优化营商环境，减少办事环节、缩短办事时限、规范办事流程，全面提升政务服务水平。
适用语境与履行义务
-/
def check_06a9b1e47c9b_54 : Rule :=
  ⟨"实验区", "实验区", "", "简政放权、放管结合、优化服务，提高行政效能，优化营商环境，减少办事环节、缩短办事时限、规范办事流程，全面提升政务服务水平", .duty⟩
theorem rule_06a9b1e47c9b_54 (e : Evidence) :
    review check_06a9b1e47c9b_54 e = outcome check_06a9b1e47c9b_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a9b1e47c9b_54.context = .yes ∧ e.party check_06a9b1e47c9b_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a9b1e47c9b_54.action = .yes ∧ qualification check_06a9b1e47c9b_54 e = .yes :=
  review_iff check_06a9b1e47c9b_54 e
example : tests check_06a9b1e47c9b_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十六条（节选）　实验区应当创新行政管理方式，建设统一的监管信息共享平台，推动全程动态可视化监管，提高公众监管参与度，形成行政监管、行业自律、社会监督、公众参与的综合监管体系。
适用语境与履行义务
-/
def check_06a9b1e47c9b_56 : Rule :=
  ⟨"实验区", "实验区", "", "创新行政管理方式，建设统一的监管信息共享平台，推动全程动态可视化监管，提高公众监管参与度，形成行政监管、行业自律、社会监督、公众参与的综合监管体系", .duty⟩
theorem rule_06a9b1e47c9b_56 (e : Evidence) :
    review check_06a9b1e47c9b_56 e = outcome check_06a9b1e47c9b_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a9b1e47c9b_56.context = .yes ∧ e.party check_06a9b1e47c9b_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a9b1e47c9b_56.action = .yes ∧ qualification check_06a9b1e47c9b_56 e = .yes :=
  review_iff check_06a9b1e47c9b_56 e
example : tests check_06a9b1e47c9b_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
