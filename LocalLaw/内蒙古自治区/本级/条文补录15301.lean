import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第六条（节选）　发展中医药事业应当按照中西医并重的方针，坚持保护、扶持、发展的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee63266b09b3_6 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "按照中西医并重的方针，坚持保护、扶持、发展的原则", .duty⟩
theorem rule_ee63266b09b3_6 (e : Evidence) :
    review check_ee63266b09b3_6 e = outcome check_ee63266b09b3_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_6.context = .yes ∧ e.party check_ee63266b09b3_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_6.action = .yes ∧ qualification check_ee63266b09b3_6 e = .yes :=
  review_iff check_ee63266b09b3_6 e
example : tests check_ee63266b09b3_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第七条（节选）　旗县级以上人民政府对发展中医药事业做出突出贡献的单位和个人，应当给予表彰和奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee63266b09b3_7 : Rule :=
  ⟨"旗县级以上人民政府对发展中医药事业做出突出贡献的单位和个人，", "本分句依上下文确定的适用主体", "", "给予表彰和奖励", .duty⟩
theorem rule_ee63266b09b3_7 (e : Evidence) :
    review check_ee63266b09b3_7 e = outcome check_ee63266b09b3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_7.context = .yes ∧ e.party check_ee63266b09b3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_7.action = .yes ∧ qualification check_ee63266b09b3_7 e = .yes :=
  review_iff check_ee63266b09b3_7 e
example : tests check_ee63266b09b3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第十五条（节选）　中医医疗服务价格标准应当体现中医医疗特色，体现中医医疗服务成本和专业技术价值。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee63266b09b3_15 : Rule :=
  ⟨"中医医疗服务价格标准", "中医医疗服务价格标准", "", "体现中医医疗特色，体现中医医疗服务成本和专业技术价值", .duty⟩
theorem rule_ee63266b09b3_15 (e : Evidence) :
    review check_ee63266b09b3_15 e = outcome check_ee63266b09b3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_15.context = .yes ∧ e.party check_ee63266b09b3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_15.action = .yes ∧ qualification check_ee63266b09b3_15 e = .yes :=
  review_iff check_ee63266b09b3_15 e
example : tests check_ee63266b09b3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第二十二条（节选）　旗县级以上中医医疗机构的撤销或者合并，应当征求上一级人民政府中医药主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee63266b09b3_22 : Rule :=
  ⟨"旗县级以上中医医疗机构的撤销或者合并，", "本分句依上下文确定的适用主体", "", "征求上一级人民政府中医药主管部门的意见", .duty⟩
theorem rule_ee63266b09b3_22 (e : Evidence) :
    review check_ee63266b09b3_22 e = outcome check_ee63266b09b3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_22.context = .yes ∧ e.party check_ee63266b09b3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_22.action = .yes ∧ qualification check_ee63266b09b3_22 e = .yes :=
  review_iff check_ee63266b09b3_22 e
example : tests check_ee63266b09b3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第二十九条（节选）　全科医师和乡村医生应当具备中医药基本知识以及运用中医药诊疗知识、技术，处理常见病和多发病的基本技能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee63266b09b3_29 : Rule :=
  ⟨"全科医师和乡村医生", "本分句依上下文确定的适用主体", "", "具备中医药基本知识以及运用中医药诊疗知识、技术，处理常见病和多发病的基本技能", .duty⟩
theorem rule_ee63266b09b3_29 (e : Evidence) :
    review check_ee63266b09b3_29 e = outcome check_ee63266b09b3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_29.context = .yes ∧ e.party check_ee63266b09b3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_29.action = .yes ∧ qualification check_ee63266b09b3_29 e = .yes :=
  review_iff check_ee63266b09b3_29 e
example : tests check_ee63266b09b3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第四十二条（节选）　自治区应当创造条件，独立设置中医药高等学校。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee63266b09b3_42 : Rule :=
  ⟨"自治区", "本分句依上下文确定的适用主体", "", "创造条件，独立设置中医药高等学校", .duty⟩
theorem rule_ee63266b09b3_42 (e : Evidence) :
    review check_ee63266b09b3_42 e = outcome check_ee63266b09b3_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_42.context = .yes ∧ e.party check_ee63266b09b3_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_42.action = .yes ∧ qualification check_ee63266b09b3_42 e = .yes :=
  review_iff check_ee63266b09b3_42 e
example : tests check_ee63266b09b3_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第四十五条（节选）　国家和自治区知名中医药专家学术经验继承人可以申请高一级师承学位考试。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee63266b09b3_45 : Rule :=
  ⟨"国家和自治区知名中医药专家学术经验继承人", "本分句依上下文确定的适用主体", "", "申请高一级师承学位考试", .choice⟩
theorem rule_ee63266b09b3_45 (e : Evidence) :
    review check_ee63266b09b3_45 e = outcome check_ee63266b09b3_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_45.context = .yes ∧ e.party check_ee63266b09b3_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_45.action = .yes ∧ qualification check_ee63266b09b3_45 e = .yes :=
  review_iff check_ee63266b09b3_45 e
example : tests check_ee63266b09b3_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第四十九条（节选）　中医药秘方、验方、专有技术和科技成果等，可以依法转让、合作开发。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee63266b09b3_49 : Rule :=
  ⟨"中医药秘方、验方、专有技术和科技成果等，", "本分句依上下文确定的适用主体", "依法", "转让、合作开发", .choice⟩
theorem rule_ee63266b09b3_49 (e : Evidence) :
    review check_ee63266b09b3_49 e = outcome check_ee63266b09b3_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_49.context = .yes ∧ e.party check_ee63266b09b3_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_49.action = .yes ∧ qualification check_ee63266b09b3_49 e = .yes :=
  review_iff check_ee63266b09b3_49 e
example : tests check_ee63266b09b3_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第五条（节选）　人才发展促进工作应当以铸牢中华民族共同体意识为主线，围绕服务建设我国北方重要生态安全屏障、祖国北疆安全稳定屏障、国家重要能源和战略资源基地、国家重要农畜产品生产基地、国家向北开放重要桥头堡“五大任务”和全方位建设模范自治区，全方位培养引进用好人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ae0a7d47f2d_5 : Rule :=
  ⟨"人才发展促进工作", "人才发展促进工作", "", "以铸牢中华民族共同体意识为主线，围绕服务建设我国北方重要生态安全屏障、祖国北疆安全稳定屏障、国家重要能源和战略资源基地、国家重要农畜产品生产基地、国家向北开放重要桥头堡“五大任务”和全方位建设模范自治区，全方位培养引进用好人才", .duty⟩
theorem rule_1ae0a7d47f2d_5 (e : Evidence) :
    review check_1ae0a7d47f2d_5 e = outcome check_1ae0a7d47f2d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ae0a7d47f2d_5.context = .yes ∧ e.party check_1ae0a7d47f2d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ae0a7d47f2d_5.action = .yes ∧ qualification check_1ae0a7d47f2d_5 e = .yes :=
  review_iff check_1ae0a7d47f2d_5 e
example : tests check_1ae0a7d47f2d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八十五条（节选）　自治区人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da16ed88b4cb_85 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_da16ed88b4cb_85 (e : Evidence) :
    review check_da16ed88b4cb_85 e = outcome check_da16ed88b4cb_85.mode true ↔ e.sameEvent = true ∧
    e.applies check_da16ed88b4cb_85.context = .yes ∧ e.party check_da16ed88b4cb_85.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da16ed88b4cb_85.action = .yes ∧ qualification check_da16ed88b4cb_85 e = .yes :=
  review_iff check_da16ed88b4cb_85 e
example : tests check_da16ed88b4cb_85 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第三条（节选）　自治区人民代表大会常务委员会讨论决定重大事项，应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6adf3da2e57b_3 : Rule :=
  ⟨"自治区人民代表大会常务委员会讨论决定重大事项，", "本分句依上下文确定的适用主体", "", "以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导", .duty⟩
theorem rule_6adf3da2e57b_3 (e : Evidence) :
    review check_6adf3da2e57b_3 e = outcome check_6adf3da2e57b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6adf3da2e57b_3.context = .yes ∧ e.party check_6adf3da2e57b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6adf3da2e57b_3.action = .yes ∧ qualification check_6adf3da2e57b_3 e = .yes :=
  review_iff check_6adf3da2e57b_3 e
example : tests check_6adf3da2e57b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第五条（节选）　企业和职工个人订立的劳动合同中约定的劳动报酬不得低于工资集体合同规定的标准；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a1dbb6d9782_5 : Rule :=
  ⟨"企业和职工个人订立的劳动合同中约定的劳动报酬", "本分句依上下文确定的适用主体", "", "低于工资集体合同规定的标准", .ban⟩
theorem rule_4a1dbb6d9782_5 (e : Evidence) :
    review check_4a1dbb6d9782_5 e = outcome check_4a1dbb6d9782_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a1dbb6d9782_5.context = .yes ∧ e.party check_4a1dbb6d9782_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a1dbb6d9782_5.action = .yes ∧ qualification check_4a1dbb6d9782_5 e = .yes :=
  review_iff check_4a1dbb6d9782_5 e
example : tests check_4a1dbb6d9782_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第八条（节选）　平台企业、平台用工合作企业与依托平台就业并形成劳动关系的新就业形态劳动者，可以就计件单价、订单分配、抽成比例、报酬构成以及支付、工作时间、休息休假、劳动保护、奖惩制度、商业保险、职业伤害保障等内容开展集体协商，签订集体合同。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_71cb23cbecdd_8 : Rule :=
  ⟨"平台企业、平台用工合作企业与依托平台就业并形成劳动关系的新就业形态劳动者，", "本分句依上下文确定的适用主体", "", "就计件单价、订单分配、抽成比例、报酬构成以及支付、工作时间、休息休假、劳动保护、奖惩制度、商业保险、职业伤害保障等内容开展集体协商，签订集体合同", .choice⟩
theorem rule_71cb23cbecdd_8 (e : Evidence) :
    review check_71cb23cbecdd_8 e = outcome check_71cb23cbecdd_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_71cb23cbecdd_8.context = .yes ∧ e.party check_71cb23cbecdd_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71cb23cbecdd_8.action = .yes ∧ qualification check_71cb23cbecdd_8 e = .yes :=
  review_iff check_71cb23cbecdd_8 e
example : tests check_71cb23cbecdd_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四条（节选）　促进民族团结进步，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，坚持中国特色社会主义道路，坚持维护国家统一，坚持各民族一律平等，坚持和完善民族区域自治制度，坚持各民族共同团结奋斗、共同繁荣发展，坚持打牢中华民族共同体的思想基础，坚持依法治区，坚定不移走中国特色解决民族问题的正确道路。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_097263a8fa0a_4 : Rule :=
  ⟨"促进民族团结进步，", "本分句依上下文确定的适用主体", "", "坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，坚持中国特色社会主义道路，坚持维护国家统一，坚持各民族一律平等，坚持和完善民族区域自治制度，坚持各民族共同团结奋斗、共同繁荣发展，坚持打牢中华民族共同体的思想基础，坚持依法治区，坚定不移走中国特色解决民族问题的正确道路", .duty⟩
theorem rule_097263a8fa0a_4 (e : Evidence) :
    review check_097263a8fa0a_4 e = outcome check_097263a8fa0a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_097263a8fa0a_4.context = .yes ∧ e.party check_097263a8fa0a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_097263a8fa0a_4.action = .yes ∧ qualification check_097263a8fa0a_4 e = .yes :=
  review_iff check_097263a8fa0a_4 e
example : tests check_097263a8fa0a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第六条（节选）　促进民族团结进步，应当以“中华民族一家亲、同心共筑中国梦”为总目标，以社会主义核心价值观为引领，树立汉族离不开少数民族、少数民族离不开汉族、各少数民族之间也相互离不开的思想，增强各族群众对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_097263a8fa0a_6 : Rule :=
  ⟨"促进民族团结进步，", "本分句依上下文确定的适用主体", "", "以“中华民族一家亲、同心共筑中国梦”为总目标，以社会主义核心价值观为引领，树立汉族离不开少数民族、少数民族离不开汉族、各少数民族之间也相互离不开的思想，增强各族群众对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同", .duty⟩
theorem rule_097263a8fa0a_6 (e : Evidence) :
    review check_097263a8fa0a_6 e = outcome check_097263a8fa0a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_097263a8fa0a_6.context = .yes ∧ e.party check_097263a8fa0a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_097263a8fa0a_6.action = .yes ∧ qualification check_097263a8fa0a_6 e = .yes :=
  review_iff check_097263a8fa0a_6 e
example : tests check_097263a8fa0a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第七条（节选）　促进民族团结进步，应当坚持和完善民族区域自治制度，做到统一和自治相结合、民族因素和区域因素相结合，把维护国家统一和民族团结作为各民族最高利益，坚持各民族享有平等权利、履行平等义务，共同建设各项事业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_097263a8fa0a_7 : Rule :=
  ⟨"促进民族团结进步，", "本分句依上下文确定的适用主体", "", "坚持和完善民族区域自治制度，做到统一和自治相结合、民族因素和区域因素相结合，把维护国家统一和民族团结作为各民族最高利益，坚持各民族享有平等权利、履行平等义务，共同建设各项事业", .duty⟩
theorem rule_097263a8fa0a_7 (e : Evidence) :
    review check_097263a8fa0a_7 e = outcome check_097263a8fa0a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_097263a8fa0a_7.context = .yes ∧ e.party check_097263a8fa0a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_097263a8fa0a_7.action = .yes ∧ qualification check_097263a8fa0a_7 e = .yes :=
  review_iff check_097263a8fa0a_7 e
example : tests check_097263a8fa0a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第八条（节选）　促进民族团结进步，应当深入践行守望相助理念，维护社会稳定和边疆稳固，筑牢祖国北疆安全稳定屏障，建设亮丽内蒙古，共圆伟大中国梦，在新时代继续保持模范自治区的崇高荣誉。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_097263a8fa0a_8 : Rule :=
  ⟨"促进民族团结进步，", "本分句依上下文确定的适用主体", "", "深入践行守望相助理念，维护社会稳定和边疆稳固，筑牢祖国北疆安全稳定屏障，建设亮丽内蒙古，共圆伟大中国梦，在新时代继续保持模范自治区的崇高荣誉", .duty⟩
theorem rule_097263a8fa0a_8 (e : Evidence) :
    review check_097263a8fa0a_8 e = outcome check_097263a8fa0a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_097263a8fa0a_8.context = .yes ∧ e.party check_097263a8fa0a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_097263a8fa0a_8.action = .yes ∧ qualification check_097263a8fa0a_8 e = .yes :=
  review_iff check_097263a8fa0a_8 e
example : tests check_097263a8fa0a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第三条（节选）　促进边境地区高质量发展，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，以生态优先、绿色发展为导向，坚持稳边、固边、强边、安边、睦边、富边系统谋划、一体推进，全方位建设模范自治区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03e33d7493e5_3 : Rule :=
  ⟨"促进边境地区高质量发展，", "本分句依上下文确定的适用主体", "", "坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，以生态优先、绿色发展为导向，坚持稳边、固边、强边、安边、睦边、富边系统谋划、一体推进，全方位建设模范自治区", .duty⟩
theorem rule_03e33d7493e5_3 (e : Evidence) :
    review check_03e33d7493e5_3 e = outcome check_03e33d7493e5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e33d7493e5_3.context = .yes ∧ e.party check_03e33d7493e5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e33d7493e5_3.action = .yes ∧ qualification check_03e33d7493e5_3 e = .yes :=
  review_iff check_03e33d7493e5_3 e
example : tests check_03e33d7493e5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第三条（节选）　全方位建设模范自治区，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”，坚定“四个自信”，做到“两个维护”，自觉在思想上政治上行动上同党中央保持高度一致。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930d1af38599_3 : Rule :=
  ⟨"全方位建设模范自治区，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”，坚定“四个自信”，做到“两个维护”，自觉在思想上政治上行动上同党中央保持高度一致", .duty⟩
theorem rule_930d1af38599_3 (e : Evidence) :
    review check_930d1af38599_3 e = outcome check_930d1af38599_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_930d1af38599_3.context = .yes ∧ e.party check_930d1af38599_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930d1af38599_3.action = .yes ∧ qualification check_930d1af38599_3 e = .yes :=
  review_iff check_930d1af38599_3 e
example : tests check_930d1af38599_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五十九条（节选）　监察机关、审判机关、检察机关、公安机关应当依法保障各族人民的合法权益，预防和查处违法犯罪行为，为全方位建设模范自治区保驾护航。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930d1af38599_59 : Rule :=
  ⟨"监察机关、审判机关、检察机关、公安机关", "监察机关、审判机关、检察机关、公安机关", "依法", "保障各族人民的合法权益，预防和查处违法犯罪行为，为全方位建设模范自治区保驾护航", .duty⟩
theorem rule_930d1af38599_59 (e : Evidence) :
    review check_930d1af38599_59 e = outcome check_930d1af38599_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_930d1af38599_59.context = .yes ∧ e.party check_930d1af38599_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930d1af38599_59.action = .yes ∧ qualification check_930d1af38599_59 e = .yes :=
  review_iff check_930d1af38599_59 e
example : tests check_930d1af38599_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第七条（节选）　自治区人民政府公安机关应当会同机构编制、财政、人力资源和社会保障等部门，根据社会治安状况、实有人口管理、警力配备情况、管理地域面积和经济社会发展状况等因素，按照严控总量、倾斜基层、动态调整、分类使用的原则，科学配置辅警规模，制定全区公安机关辅警用人额度管理办法，报自治区人民政府批准后实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44d81e1be872_7 : Rule :=
  ⟨"自治区人民政府公安机关", "自治区人民政府公安机关", "", "会同机构编制、财政、人力资源和社会保障等部门，根据社会治安状况、实有人口管理、警力配备情况、管理地域面积和经济社会发展状况等因素，按照严控总量、倾斜基层、动态调整、分类使用的原则，科学配置辅警规模，制定全区公安机关辅警用人额度管理办法，报自治区人民政府批准后实施", .duty⟩
theorem rule_44d81e1be872_7 (e : Evidence) :
    review check_44d81e1be872_7 e = outcome check_44d81e1be872_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d81e1be872_7.context = .yes ∧ e.party check_44d81e1be872_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d81e1be872_7.action = .yes ∧ qualification check_44d81e1be872_7 e = .yes :=
  review_iff check_44d81e1be872_7 e
example : tests check_44d81e1be872_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第八条（节选）　辅警协助人民警察依法履行职责的行为受法律保护，任何组织或者个人应当支持和配合辅警依法履行职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44d81e1be872_8 : Rule :=
  ⟨"辅警协助人民警察依法履行职责的行为受法律保护", "任何组织或者个人", "", "支持和配合辅警依法履行职责", .duty⟩
theorem rule_44d81e1be872_8 (e : Evidence) :
    review check_44d81e1be872_8 e = outcome check_44d81e1be872_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d81e1be872_8.context = .yes ∧ e.party check_44d81e1be872_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d81e1be872_8.action = .yes ∧ qualification check_44d81e1be872_8 e = .yes :=
  review_iff check_44d81e1be872_8 e
example : tests check_44d81e1be872_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十条（节选）　辅警按照公安机关的安排，在人民警察的带领下，依照本条例和国家有关规定履行工作职责，不得超越权限从事警务辅助工作。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44d81e1be872_10 : Rule :=
  ⟨"辅警按照公安机关的安排，在人民警察的带领下，依照本条例和国家有关规定履行工作职责，", "本分句依上下文确定的适用主体", "", "超越权限从事警务辅助工作", .ban⟩
theorem rule_44d81e1be872_10 (e : Evidence) :
    review check_44d81e1be872_10 e = outcome check_44d81e1be872_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d81e1be872_10.context = .yes ∧ e.party check_44d81e1be872_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d81e1be872_10.action = .yes ∧ qualification check_44d81e1be872_10 e = .yes :=
  review_iff check_44d81e1be872_10 e
example : tests check_44d81e1be872_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十三条（节选）　辅警不得单独执法或者以个人名义执法。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44d81e1be872_13 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "单独执法或者以个人名义执法", .ban⟩
theorem rule_44d81e1be872_13 (e : Evidence) :
    review check_44d81e1be872_13 e = outcome check_44d81e1be872_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d81e1be872_13.context = .yes ∧ e.party check_44d81e1be872_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d81e1be872_13.action = .yes ∧ qualification check_44d81e1be872_13 e = .yes :=
  review_iff check_44d81e1be872_13 e
example : tests check_44d81e1be872_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第四十条（节选）　有法律法规规定或者劳动合同约定的解除劳动关系情形的，公安机关或者辅警可以依法解除劳动合同。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44d81e1be872_40 : Rule :=
  ⟨"有法律法规规定或者劳动合同约定的解除劳动关系情形的，公安机关或者辅警", "本分句依上下文确定的适用主体", "依法", "解除劳动合同", .choice⟩
theorem rule_44d81e1be872_40 (e : Evidence) :
    review check_44d81e1be872_40 e = outcome check_44d81e1be872_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d81e1be872_40.context = .yes ∧ e.party check_44d81e1be872_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d81e1be872_40.action = .yes ∧ qualification check_44d81e1be872_40 e = .yes :=
  review_iff check_44d81e1be872_40 e
example : tests check_44d81e1be872_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第四十二条（节选）　公安机关赔偿损失后，应当责令有故意或者重大过失的辅警依法承担部分或者全部赔偿费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44d81e1be872_42 : Rule :=
  ⟨"公安机关赔偿损失后，", "本分句依上下文确定的适用主体", "", "责令有故意或者重大过失的辅警依法承担部分或者全部赔偿费用", .duty⟩
theorem rule_44d81e1be872_42 (e : Evidence) :
    review check_44d81e1be872_42 e = outcome check_44d81e1be872_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_44d81e1be872_42.context = .yes ∧ e.party check_44d81e1be872_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44d81e1be872_42.action = .yes ∧ qualification check_44d81e1be872_42 e = .yes :=
  review_iff check_44d81e1be872_42 e
example : tests check_44d81e1be872_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第十二条（节选）　新建、改建和扩建住宅区应当按照每百户不少于20平方米建筑面积的标准配套建设养老服务设施，并与建设项目同步规划、同步建设、同步验收、同步无偿交付。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91f81fe3da07_12 : Rule :=
  ⟨"新建、改建和扩建住宅区", "本分句依上下文确定的适用主体", "", "按照每百户不少于20平方米建筑面积的标准配套建设养老服务设施，并与建设项目同步规划、同步建设、同步验收、同步无偿交付", .duty⟩
theorem rule_91f81fe3da07_12 (e : Evidence) :
    review check_91f81fe3da07_12 e = outcome check_91f81fe3da07_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_91f81fe3da07_12.context = .yes ∧ e.party check_91f81fe3da07_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91f81fe3da07_12.action = .yes ∧ qualification check_91f81fe3da07_12 e = .yes :=
  review_iff check_91f81fe3da07_12 e
example : tests check_91f81fe3da07_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第五十一条（节选）　对从事养老服务工作的执业医师、护士、康复医师等专业技术人员，应当执行与医疗机构相同的执业资格、注册考核制度，在职称评定、继续教育等方面与医疗机构同类专业技术人员享受同等待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91f81fe3da07_51 : Rule :=
  ⟨"对从事养老服务工作的执业医师、护士、康复医师等专业技术人员，", "本分句依上下文确定的适用主体", "", "执行与医疗机构相同的执业资格、注册考核制度，在职称评定、继续教育等方面与医疗机构同类专业技术人员享受同等待遇", .duty⟩
theorem rule_91f81fe3da07_51 (e : Evidence) :
    review check_91f81fe3da07_51 e = outcome check_91f81fe3da07_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_91f81fe3da07_51.context = .yes ∧ e.party check_91f81fe3da07_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91f81fe3da07_51.action = .yes ∧ qualification check_91f81fe3da07_51 e = .yes :=
  review_iff check_91f81fe3da07_51 e
example : tests check_91f81fe3da07_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三十一条（节选）　旗县级以上人民政府公安、交通等有关部门，应当协助农牧业机械化主管部门，保障农牧业机械跨区域作业服务的正常进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f030eb92fbd2_31 : Rule :=
  ⟨"旗县级以上人民政府公安、交通等有关部门，", "本分句依上下文确定的适用主体", "", "协助农牧业机械化主管部门，保障农牧业机械跨区域作业服务的正常进行", .duty⟩
theorem rule_f030eb92fbd2_31 (e : Evidence) :
    review check_f030eb92fbd2_31 e = outcome check_f030eb92fbd2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f030eb92fbd2_31.context = .yes ∧ e.party check_f030eb92fbd2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f030eb92fbd2_31.action = .yes ∧ qualification check_f030eb92fbd2_31 e = .yes :=
  review_iff check_f030eb92fbd2_31 e
example : tests check_f030eb92fbd2_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第三十八条（节选）　旗县级以上人民政府应当按照国家有关规定，规范建设指定通道的道路、铁路、水路、航空动物卫生监督检查站。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ece0de69ede_38 : Rule :=
  ⟨"旗县级以上人民政府", "旗县级以上人民政府", "", "按照国家有关规定，规范建设指定通道的道路、铁路、水路、航空动物卫生监督检查站", .duty⟩
theorem rule_5ece0de69ede_38 (e : Evidence) :
    review check_5ece0de69ede_38 e = outcome check_5ece0de69ede_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ece0de69ede_38.context = .yes ∧ e.party check_5ece0de69ede_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ece0de69ede_38.action = .yes ∧ qualification check_5ece0de69ede_38 e = .yes :=
  review_iff check_5ece0de69ede_38 e
example : tests check_5ece0de69ede_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第十二条（节选）　申请司法鉴定机构登记不得提供虚假证明文件或者采取其他欺诈手段，骗取登记。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0db48b5bed72_12 : Rule :=
  ⟨"申请司法鉴定机构登记", "申请司法鉴定机构登记", "", "提供虚假证明文件或者采取其他欺诈手段，骗取登记", .ban⟩
theorem rule_0db48b5bed72_12 (e : Evidence) :
    review check_0db48b5bed72_12 e = outcome check_0db48b5bed72_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0db48b5bed72_12.context = .yes ∧ e.party check_0db48b5bed72_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0db48b5bed72_12.action = .yes ∧ qualification check_0db48b5bed72_12 e = .yes :=
  review_iff check_0db48b5bed72_12 e
example : tests check_0db48b5bed72_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二十二条（节选）　城镇以居民委员会或者生产单位、工作单位划分选区，人口较少的相邻居民委员会或者生产单位、工作单位可以联合划分选区；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7af522fa468a_22 : Rule :=
  ⟨"城镇以居民委员会或者生产单位、工作单位划分选区", "人口较少的相邻居民委员会或者生产单位、工作单位", "", "联合划分选区", .choice⟩
theorem rule_7af522fa468a_22 (e : Evidence) :
    review check_7af522fa468a_22 e = outcome check_7af522fa468a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7af522fa468a_22.context = .yes ∧ e.party check_7af522fa468a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7af522fa468a_22.action = .yes ∧ qualification check_7af522fa468a_22 e = .yes :=
  review_iff check_7af522fa468a_22 e
example : tests check_7af522fa468a_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二十七条（节选）　各选区可以设立若干选民登记小组、选民登记站，采取登记选民和选民登记相结合的方式办理登记。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7af522fa468a_27 : Rule :=
  ⟨"各选区", "本分句依上下文确定的适用主体", "", "设立若干选民登记小组、选民登记站，采取登记选民和选民登记相结合的方式办理登记", .choice⟩
theorem rule_7af522fa468a_27 (e : Evidence) :
    review check_7af522fa468a_27 e = outcome check_7af522fa468a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7af522fa468a_27.context = .yes ∧ e.party check_7af522fa468a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7af522fa468a_27.action = .yes ∧ qualification check_7af522fa468a_27 e = .yes :=
  review_iff check_7af522fa468a_27 e
example : tests check_7af522fa468a_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第七条（节选）　保护区所在地旗县级以上人民政府生态环境、林业草原、公安、水利、农牧业、旅游、自然资源、交通运输、住房和城乡建设等部门应当按照各自职责，做好保护区相关管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67ce7b90eb86_7 : Rule :=
  ⟨"保护区所在地旗县级以上人民政府生态环境、林业草原、公安、水利、农牧业、旅游、自然资源、交通运输、住房和城乡建设等部门", "保护区所在地旗县级以上人民政府生态环境、林业草原、公安、水利、农牧业、旅游、自然资源、交通运输、住房和城乡建设等部门", "", "按照各自职责，做好保护区相关管理工作", .duty⟩
theorem rule_67ce7b90eb86_7 (e : Evidence) :
    review check_67ce7b90eb86_7 e = outcome check_67ce7b90eb86_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_67ce7b90eb86_7.context = .yes ∧ e.party check_67ce7b90eb86_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67ce7b90eb86_7.action = .yes ∧ qualification check_67ce7b90eb86_7 e = .yes :=
  review_iff check_67ce7b90eb86_7 e
example : tests check_67ce7b90eb86_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十二条（节选）　农牧、林业草原主管部门应当在各自职责范围内开展农用地土壤污染防治宣传和技术培训活动，扶持农业生产专业化服务，指导农业生产经营者科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e57b1f6a8cd_22 : Rule :=
  ⟨"农牧、林业草原主管部门", "农牧、林业草原主管部门", "", "在各自职责范围内开展农用地土壤污染防治宣传和技术培训活动，扶持农业生产专业化服务，指导农业生产经营者科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料、农用薄膜等农业投入品，控制农药、兽药、化肥等的使用量", .duty⟩
theorem rule_9e57b1f6a8cd_22 (e : Evidence) :
    review check_9e57b1f6a8cd_22 e = outcome check_9e57b1f6a8cd_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e57b1f6a8cd_22.context = .yes ∧ e.party check_9e57b1f6a8cd_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e57b1f6a8cd_22.action = .yes ∧ qualification check_9e57b1f6a8cd_22 e = .yes :=
  review_iff check_9e57b1f6a8cd_22 e
example : tests check_9e57b1f6a8cd_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第十五条（节选）　对交通要道、城市周围、旅游区、口岸等重点地区应当重点防范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d67b3554f5c8_15 : Rule :=
  ⟨"对交通要道、城市周围、旅游区、口岸等重点地区", "本分句依上下文确定的适用主体", "", "重点防范", .duty⟩
theorem rule_d67b3554f5c8_15 (e : Evidence) :
    review check_d67b3554f5c8_15 e = outcome check_d67b3554f5c8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d67b3554f5c8_15.context = .yes ∧ e.party check_d67b3554f5c8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d67b3554f5c8_15.action = .yes ∧ qualification check_d67b3554f5c8_15 e = .yes :=
  review_iff check_d67b3554f5c8_15 e
example : tests check_d67b3554f5c8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第十八条（节选）　规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护以及防灾减灾等内容，应当作为城市总体规划、镇总体规划的强制性内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb61adabdd67_18 : Rule :=
  ⟨"规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护以及防灾减灾等内容，", "本分句依上下文确定的适用主体", "", "作为城市总体规划、镇总体规划的强制性内容", .duty⟩
theorem rule_cb61adabdd67_18 (e : Evidence) :
    review check_cb61adabdd67_18 e = outcome check_cb61adabdd67_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb61adabdd67_18.context = .yes ∧ e.party check_cb61adabdd67_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb61adabdd67_18.action = .yes ∧ qualification check_cb61adabdd67_18 e = .yes :=
  review_iff check_cb61adabdd67_18 e
example : tests check_cb61adabdd67_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二十条（节选）　领取失业保险金人员参加职工基本医疗保险的缴费比例按统筹地区的缴费比例确定，缴费基数不得低于上年度在岗职工平均工资的百分之六十。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0900a18a86fb_20 : Rule :=
  ⟨"领取失业保险金人员参加职工基本医疗保险的缴费比例按统筹地区的缴费比例确定，缴费基数", "本分句依上下文确定的适用主体", "", "低于上年度在岗职工平均工资的百分之六十", .ban⟩
theorem rule_0900a18a86fb_20 (e : Evidence) :
    review check_0900a18a86fb_20 e = outcome check_0900a18a86fb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0900a18a86fb_20.context = .yes ∧ e.party check_0900a18a86fb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0900a18a86fb_20.action = .yes ∧ qualification check_0900a18a86fb_20 e = .yes :=
  review_iff check_0900a18a86fb_20 e
example : tests check_0900a18a86fb_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十一条（节选）　城镇基本医疗保险统筹基金当年收入除保障参保人员就医需求外，可以留有一定比例结存用于风险防范和调剂。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0900a18a86fb_31 : Rule :=
  ⟨"城镇基本医疗保险统筹基金当年收入除保障参保人员就医需求外，", "本分句依上下文确定的适用主体", "", "留有一定比例结存用于风险防范和调剂", .choice⟩
theorem rule_0900a18a86fb_31 (e : Evidence) :
    review check_0900a18a86fb_31 e = outcome check_0900a18a86fb_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0900a18a86fb_31.context = .yes ∧ e.party check_0900a18a86fb_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0900a18a86fb_31.action = .yes ∧ qualification check_0900a18a86fb_31 e = .yes :=
  review_iff check_0900a18a86fb_31 e
example : tests check_0900a18a86fb_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十八条（节选）　达到法定退休年龄，累计缴费年限未达到规定年限的，按照上年度的缴费标准一次性缴纳余期应当缴纳的基本医疗保险费；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0900a18a86fb_38 : Rule :=
  ⟨"达到法定退休年龄，累计缴费年限未达到规定年限的，按照上年度的缴费标准一次性缴纳余期", "本分句依上下文确定的适用主体", "", "缴纳的基本医疗保险费", .duty⟩
theorem rule_0900a18a86fb_38 (e : Evidence) :
    review check_0900a18a86fb_38 e = outcome check_0900a18a86fb_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0900a18a86fb_38.context = .yes ∧ e.party check_0900a18a86fb_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0900a18a86fb_38.action = .yes ∧ qualification check_0900a18a86fb_38 e = .yes :=
  review_iff check_0900a18a86fb_38 e
example : tests check_0900a18a86fb_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第四十条（节选）　续保缴费后可继续享受医疗保险待遇，原有缴费年限应当连续计算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0900a18a86fb_40 : Rule :=
  ⟨"续保缴费后可继续享受医疗保险待遇，原有缴费年限", "本分句依上下文确定的适用主体", "", "连续计算", .duty⟩
theorem rule_0900a18a86fb_40 (e : Evidence) :
    review check_0900a18a86fb_40 e = outcome check_0900a18a86fb_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0900a18a86fb_40.context = .yes ∧ e.party check_0900a18a86fb_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0900a18a86fb_40.action = .yes ∧ qualification check_0900a18a86fb_40 e = .yes :=
  review_iff check_0900a18a86fb_40 e
example : tests check_0900a18a86fb_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第四十六条（节选）　旗县级以上人民政府医疗保险行政部门对基本医疗保险基金的收支、管理、投资运营和经办服务等情况进行监督检查，对存在问题的，应当提出整改意见，依法做出处理决定或者向有关行政部门提出处理建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0900a18a86fb_46 : Rule :=
  ⟨"旗县级以上人民政府医疗保险行政部门对基本医疗保险基金的收支、管理、投资运营和经办服务等情况进行监督检查，对存在问题的，", "本分句依上下文确定的适用主体", "", "提出整改意见，依法做出处理决定或者向有关行政部门提出处理建议", .duty⟩
theorem rule_0900a18a86fb_46 (e : Evidence) :
    review check_0900a18a86fb_46 e = outcome check_0900a18a86fb_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_0900a18a86fb_46.context = .yes ∧ e.party check_0900a18a86fb_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0900a18a86fb_46.action = .yes ∧ qualification check_0900a18a86fb_46 e = .yes :=
  review_iff check_0900a18a86fb_46 e
example : tests check_0900a18a86fb_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二十一条（节选）　城镇绿地建设应当按照绿地系统规划实施，充分利用和保护原有水体、地形、地貌、植被和历史文化遗址等自然、人文资源，营造多种植物合理配置的种植结构，突出生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06852a159302_21 : Rule :=
  ⟨"城镇绿地建设", "城镇绿地建设", "", "按照绿地系统规划实施，充分利用和保护原有水体、地形、地貌、植被和历史文化遗址等自然、人文资源，营造多种植物合理配置的种植结构，突出生物多样性", .duty⟩
theorem rule_06852a159302_21 (e : Evidence) :
    review check_06852a159302_21 e = outcome check_06852a159302_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_06852a159302_21.context = .yes ∧ e.party check_06852a159302_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06852a159302_21.action = .yes ∧ qualification check_06852a159302_21 e = .yes :=
  review_iff check_06852a159302_21 e
example : tests check_06852a159302_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第三十七条（节选）　砍伐树木的原因和数量应当在砍伐现场公示，接受公众监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06852a159302_37 : Rule :=
  ⟨"砍伐树木的原因和数量", "本分句依上下文确定的适用主体", "", "在砍伐现场公示，接受公众监督", .duty⟩
theorem rule_06852a159302_37 (e : Evidence) :
    review check_06852a159302_37 e = outcome check_06852a159302_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_06852a159302_37.context = .yes ∧ e.party check_06852a159302_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06852a159302_37.action = .yes ∧ qualification check_06852a159302_37 e = .yes :=
  review_iff check_06852a159302_37 e
example : tests check_06852a159302_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第二十一条（节选）　旗县级以上人民政府农牧行政主管部门应当健全病死奶畜无害化处理机制，探索市场化运作，完善保险联动机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c16d4a8301a_21 : Rule :=
  ⟨"旗县级以上人民政府农牧行政主管部门", "旗县级以上人民政府农牧行政主管部门", "", "健全病死奶畜无害化处理机制，探索市场化运作，完善保险联动机制", .duty⟩
theorem rule_2c16d4a8301a_21 (e : Evidence) :
    review check_2c16d4a8301a_21 e = outcome check_2c16d4a8301a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c16d4a8301a_21.context = .yes ∧ e.party check_2c16d4a8301a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c16d4a8301a_21.action = .yes ∧ qualification check_2c16d4a8301a_21 e = .yes :=
  review_iff check_2c16d4a8301a_21 e
example : tests check_2c16d4a8301a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第十四条（节选）　考核不得收费。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fafc701849f9_14 : Rule :=
  ⟨"考核", "考核", "", "收费", .ban⟩
theorem rule_fafc701849f9_14 (e : Evidence) :
    review check_fafc701849f9_14 e = outcome check_fafc701849f9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fafc701849f9_14.context = .yes ∧ e.party check_fafc701849f9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fafc701849f9_14.action = .yes ∧ qualification check_fafc701849f9_14 e = .yes :=
  review_iff check_fafc701849f9_14 e
example : tests check_fafc701849f9_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第三十八条（节选）　生产经营单位进行储罐、污水池、发酵池、下水道等有限空间作业的，应当制定作业方案、对作业场所通风并检测、明确现场负责人、设置危险因素警示标志，对作业人员开展安全教育，进行安全交底。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fafc701849f9_38 : Rule :=
  ⟨"生产经营单位进行储罐、污水池、发酵池、下水道等有限空间作业的，", "本分句依上下文确定的适用主体", "", "制定作业方案、对作业场所通风并检测、明确现场负责人、设置危险因素警示标志，对作业人员开展安全教育，进行安全交底", .duty⟩
theorem rule_fafc701849f9_38 (e : Evidence) :
    review check_fafc701849f9_38 e = outcome check_fafc701849f9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_fafc701849f9_38.context = .yes ∧ e.party check_fafc701849f9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fafc701849f9_38.action = .yes ∧ qualification check_fafc701849f9_38 e = .yes :=
  review_iff check_fafc701849f9_38 e
example : tests check_fafc701849f9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六条（节选）　任何组织或者个人不得利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康和妨碍国家行政、司法、教育等制度，以及其他损害国家利益、社会公共利益、公民合法权益等违法活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e018201071f_6 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康和妨碍国家行政、司法、教育等制度，以及其他损害国家利益、社会公共利益、公民合法权益等违法活动", .ban⟩
theorem rule_2e018201071f_6 (e : Evidence) :
    review check_2e018201071f_6 e = outcome check_2e018201071f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e018201071f_6.context = .yes ∧ e.party check_2e018201071f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e018201071f_6.action = .yes ∧ qualification check_2e018201071f_6 e = .yes :=
  review_iff check_2e018201071f_6 e
example : tests check_2e018201071f_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第四十六条（节选）　旗县级以上人民政府应当推进城乡公共服务体系建设，推动基本公共服务资源下沉；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdeaff023468_46 : Rule :=
  ⟨"旗县级以上人民政府", "旗县级以上人民政府", "", "推进城乡公共服务体系建设，推动基本公共服务资源下沉", .duty⟩
theorem rule_fdeaff023468_46 (e : Evidence) :
    review check_fdeaff023468_46 e = outcome check_fdeaff023468_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdeaff023468_46.context = .yes ∧ e.party check_fdeaff023468_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdeaff023468_46.action = .yes ∧ qualification check_fdeaff023468_46 e = .yes :=
  review_iff check_fdeaff023468_46 e
example : tests check_fdeaff023468_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第四十二条（节选）　本办法实施前已经按照国家有关农村牧区土地承包的规定承包土地的，本办法实施后继续有效，不得重新承包土地。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4e427d19eb2_42 : Rule :=
  ⟨"本办法实施前已经按照国家有关农村牧区土地承包的规定承包土地的，本办法实施后继续有效，", "本分句依上下文确定的适用主体", "", "重新承包土地", .ban⟩
theorem rule_b4e427d19eb2_42 (e : Evidence) :
    review check_b4e427d19eb2_42 e = outcome check_b4e427d19eb2_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4e427d19eb2_42.context = .yes ∧ e.party check_b4e427d19eb2_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4e427d19eb2_42.action = .yes ∧ qualification check_b4e427d19eb2_42 e = .yes :=
  review_iff check_b4e427d19eb2_42 e
example : tests check_b4e427d19eb2_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第二十七条（节选）　父母或者其他监护人以及学校、幼儿园、医疗机构、福利机构等负有监护、收养、看护、教育、医疗职责的组织及其工作人员，应当依法履行相关职责，保护女性未成年人、智力残疾妇女、患精神病妇女的人身安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4b089e6a679_27 : Rule :=
  ⟨"父母或者其他监护人以及学校、幼儿园、医疗机构、福利机构等负有监护、收养、看护、教育、医疗职责的组织及其工作人员，", "本分句依上下文确定的适用主体", "依法", "履行相关职责，保护女性未成年人、智力残疾妇女、患精神病妇女的人身安全", .duty⟩
theorem rule_f4b089e6a679_27 (e : Evidence) :
    review check_f4b089e6a679_27 e = outcome check_f4b089e6a679_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4b089e6a679_27.context = .yes ∧ e.party check_f4b089e6a679_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4b089e6a679_27.action = .yes ∧ qualification check_f4b089e6a679_27 e = .yes :=
  review_iff check_f4b089e6a679_27 e
example : tests check_f4b089e6a679_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第二十八条（节选）　文化娱乐场所的经营者，宾馆、旅馆等提供住宿服务的场所经营者，房屋出租人发现场所有可能侵害妇女权益的违法犯罪行为，应当及时向公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4b089e6a679_28 : Rule :=
  ⟨"文化娱乐场所的经营者，宾馆、旅馆等提供住宿服务的场所经营者，房屋出租人发现场所有可能侵害妇女权益的违法犯罪行为，", "本分句依上下文确定的适用主体", "及时", "向公安机关报告", .duty⟩
theorem rule_f4b089e6a679_28 (e : Evidence) :
    review check_f4b089e6a679_28 e = outcome check_f4b089e6a679_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4b089e6a679_28.context = .yes ∧ e.party check_f4b089e6a679_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4b089e6a679_28.action = .yes ∧ qualification check_f4b089e6a679_28 e = .yes :=
  review_iff check_f4b089e6a679_28 e
example : tests check_f4b089e6a679_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十一条（节选）　村民自治章程、村规民约，嘎查村民会议、嘎查村民代表会议的决定以及其他涉及嘎查村民利益事项的决定，不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4b089e6a679_51 : Rule :=
  ⟨"村民自治章程、村规民约，嘎查村民会议、嘎查村民代表会议的决定以及其他涉及嘎查村民利益事项的决定，", "本分句依上下文确定的适用主体", "", "以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益", .ban⟩
theorem rule_f4b089e6a679_51 (e : Evidence) :
    review check_f4b089e6a679_51 e = outcome check_f4b089e6a679_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4b089e6a679_51.context = .yes ∧ e.party check_f4b089e6a679_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4b089e6a679_51.action = .yes ∧ qualification check_f4b089e6a679_51 e = .yes :=
  review_iff check_f4b089e6a679_51 e
example : tests check_f4b089e6a679_51 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十一条（节选）　妇女因生命权、身体权、健康权、人身自由受到侵害或者因疾病、生育、灾害等处于危难情形的，公安、民政、应急管理、医疗保障等部门和妇女联合会、医疗机构等组织以及负有法定救助义务的个人应当及时施救，依法提供临时庇护或者其他必要的救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4b089e6a679_61 : Rule :=
  ⟨"妇女因生命权、身体权、健康权、人身自由受到侵害或者因疾病、生育、灾害等处于危难情形的", "公安、民政、应急管理、医疗保障等部门和妇女联合会、医疗机构等组织以及负有法定救助义务的个人", "及时", "施救，依法提供临时庇护或者其他必要的救助", .duty⟩
theorem rule_f4b089e6a679_61 (e : Evidence) :
    review check_f4b089e6a679_61 e = outcome check_f4b089e6a679_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4b089e6a679_61.context = .yes ∧ e.party check_f4b089e6a679_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4b089e6a679_61.action = .yes ∧ qualification check_f4b089e6a679_61 e = .yes :=
  review_iff check_f4b089e6a679_61 e
example : tests check_f4b089e6a679_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第十九条（节选）　旗县级人民政府可以根据本行政区域内自然气候条件和火灾发生规律，决定提前进入或者延期结束防火期。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5fc6387a56f_19 : Rule :=
  ⟨"旗县级人民政府", "旗县级人民政府", "", "根据本行政区域内自然气候条件和火灾发生规律，决定提前进入或者延期结束防火期", .choice⟩
theorem rule_b5fc6387a56f_19 (e : Evidence) :
    review check_b5fc6387a56f_19 e = outcome check_b5fc6387a56f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5fc6387a56f_19.context = .yes ∧ e.party check_b5fc6387a56f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5fc6387a56f_19.action = .yes ∧ qualification check_b5fc6387a56f_19 e = .yes :=
  review_iff check_b5fc6387a56f_19 e
example : tests check_b5fc6387a56f_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第二十条（节选）　森林防火期内，森林、林木、林地的经营单位应当设置森林防火警示宣传标志，并对进入其经营范围的人员进行森林防火安全宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5fc6387a56f_20 : Rule :=
  ⟨"森林防火期内", "森林、林木、林地的经营单位", "", "设置森林防火警示宣传标志，并对进入其经营范围的人员进行森林防火安全宣传", .duty⟩
theorem rule_b5fc6387a56f_20 (e : Evidence) :
    review check_b5fc6387a56f_20 e = outcome check_b5fc6387a56f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5fc6387a56f_20.context = .yes ∧ e.party check_b5fc6387a56f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5fc6387a56f_20.action = .yes ∧ qualification check_b5fc6387a56f_20 e = .yes :=
  review_iff check_b5fc6387a56f_20 e
example : tests check_b5fc6387a56f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第三十三条（节选）　安排残疾人就业的用人单位，应当依法与残疾人签订劳动合同或者服务协议，并按照有关规定为其缴纳基本养老保险、医疗保险、失业保险、工伤保险等各项社会保险，保障残疾人各项合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19b0aed66228_33 : Rule :=
  ⟨"安排残疾人就业的用人单位，", "本分句依上下文确定的适用主体", "", "依法与残疾人签订劳动合同或者服务协议，并按照有关规定为其缴纳基本养老保险、医疗保险、失业保险、工伤保险等各项社会保险，保障残疾人各项合法权益", .duty⟩
theorem rule_19b0aed66228_33 (e : Evidence) :
    review check_19b0aed66228_33 e = outcome check_19b0aed66228_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_19b0aed66228_33.context = .yes ∧ e.party check_19b0aed66228_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19b0aed66228_33.action = .yes ∧ qualification check_19b0aed66228_33 e = .yes :=
  review_iff check_19b0aed66228_33 e
example : tests check_19b0aed66228_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第十七条（节选）　《出生医学证明》应当由国家统一制发，加盖出生医学证明专用章。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1465f11e94df_17 : Rule :=
  ⟨"《出生医学证明》", "本分句依上下文确定的适用主体", "", "由国家统一制发，加盖出生医学证明专用章", .duty⟩
theorem rule_1465f11e94df_17 (e : Evidence) :
    review check_1465f11e94df_17 e = outcome check_1465f11e94df_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1465f11e94df_17.context = .yes ∧ e.party check_1465f11e94df_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1465f11e94df_17.action = .yes ∧ qualification check_1465f11e94df_17 e = .yes :=
  review_iff check_1465f11e94df_17 e
example : tests check_1465f11e94df_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第二十九条（节选）　从事婚前医学检查的医疗保健机构和人员，应当经旗县级人民政府卫生健康主管部门许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1465f11e94df_29 : Rule :=
  ⟨"从事婚前医学检查的医疗保健机构和人员，", "本分句依上下文确定的适用主体", "", "经旗县级人民政府卫生健康主管部门许可", .duty⟩
theorem rule_1465f11e94df_29 (e : Evidence) :
    review check_1465f11e94df_29 e = outcome check_1465f11e94df_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1465f11e94df_29.context = .yes ∧ e.party check_1465f11e94df_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1465f11e94df_29.action = .yes ∧ qualification check_1465f11e94df_29 e = .yes :=
  review_iff check_1465f11e94df_29 e
example : tests check_1465f11e94df_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第四条（节选）　自治区各级人民政府及有关行政管理部门制定供水、供电、供热、供气、电信、网络服务、有线电视、公共交通、医疗、寄递、殡葬等涉及消费者权益的重大政策，应当采取听证会、座谈会等形式听取消费者权益保护委员会和消费者代表、有关专家的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea70e8b522a3_4 : Rule :=
  ⟨"自治区各级人民政府及有关行政管理部门制定供水、供电、供热、供气、电信、网络服务、有线电视、公共交通、医疗、寄递、殡葬等涉及消费者权益的重大政策，", "本分句依上下文确定的适用主体", "", "采取听证会、座谈会等形式听取消费者权益保护委员会和消费者代表、有关专家的意见", .duty⟩
theorem rule_ea70e8b522a3_4 (e : Evidence) :
    review check_ea70e8b522a3_4 e = outcome check_ea70e8b522a3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea70e8b522a3_4.context = .yes ∧ e.party check_ea70e8b522a3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea70e8b522a3_4.action = .yes ∧ qualification check_ea70e8b522a3_4 e = .yes :=
  review_iff check_ea70e8b522a3_4 e
example : tests check_ea70e8b522a3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二十七条（节选）　医疗机构应当按照规定收取医疗费用，详列计价项目、收费清单，并出具收费凭证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea70e8b522a3_27 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "按照规定收取医疗费用，详列计价项目、收费清单，并出具收费凭证", .duty⟩
theorem rule_ea70e8b522a3_27 (e : Evidence) :
    review check_ea70e8b522a3_27 e = outcome check_ea70e8b522a3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea70e8b522a3_27.context = .yes ∧ e.party check_ea70e8b522a3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea70e8b522a3_27.action = .yes ∧ qualification check_ea70e8b522a3_27 e = .yes :=
  review_iff check_ea70e8b522a3_27 e
example : tests check_ea70e8b522a3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二十九条（节选）　供水、供电、供热、供气、邮政、电信、有线电视、医疗等行业的经营者，收取费用后因自身原因未提供正常服务的，应当事先告知消费者，并向消费者返还收取的费用并支付利息；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea70e8b522a3_29 : Rule :=
  ⟨"供水、供电、供热、供气、邮政、电信、有线电视、医疗等行业的经营者，收取费用后因自身原因未提供正常服务的，", "本分句依上下文确定的适用主体", "事先", "告知消费者，并向消费者返还收取的费用并支付利息", .duty⟩
theorem rule_ea70e8b522a3_29 (e : Evidence) :
    review check_ea70e8b522a3_29 e = outcome check_ea70e8b522a3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea70e8b522a3_29.context = .yes ∧ e.party check_ea70e8b522a3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea70e8b522a3_29.action = .yes ∧ qualification check_ea70e8b522a3_29 e = .yes :=
  review_iff check_ea70e8b522a3_29 e
example : tests check_ea70e8b522a3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第六十一条（节选）　经营者提供商品或者服务，造成消费者或者其他受害者人身伤害、残疾、死亡的，应当按照《中华人民共和国民法典》及相关法律法规和有关规定一次性赔偿。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea70e8b522a3_61 : Rule :=
  ⟨"经营者提供商品或者服务，造成消费者或者其他受害者人身伤害、残疾、死亡的，", "本分句依上下文确定的适用主体", "", "按照《中华人民共和国民法典》及相关法律法规和有关规定一次性赔偿", .duty⟩
theorem rule_ea70e8b522a3_61 (e : Evidence) :
    review check_ea70e8b522a3_61 e = outcome check_ea70e8b522a3_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea70e8b522a3_61.context = .yes ∧ e.party check_ea70e8b522a3_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea70e8b522a3_61.action = .yes ∧ qualification check_ea70e8b522a3_61 e = .yes :=
  review_iff check_ea70e8b522a3_61 e
example : tests check_ea70e8b522a3_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第二条（节选）　自治区行政区域内从事药品研制、生产、经营、使用和监督管理的单位和个人，必须遵守本办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3bd5ca8520a_2 : Rule :=
  ⟨"自治区行政区域内从事药品研制、生产、经营、使用和监督管理的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本办法", .duty⟩
theorem rule_a3bd5ca8520a_2 (e : Evidence) :
    review check_a3bd5ca8520a_2 e = outcome check_a3bd5ca8520a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3bd5ca8520a_2.context = .yes ∧ e.party check_a3bd5ca8520a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3bd5ca8520a_2.action = .yes ∧ qualification check_a3bd5ca8520a_2 e = .yes :=
  review_iff check_a3bd5ca8520a_2 e
example : tests check_a3bd5ca8520a_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第十七条（节选）　药品上市许可持有人、药品生产企业、药品经营企业、医疗机构对直接接触药品的人员，应当每年进行健康检查，并建立健康档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3bd5ca8520a_17 : Rule :=
  ⟨"药品上市许可持有人、药品生产企业、药品经营企业、医疗机构对直接接触药品的人员，", "本分句依上下文确定的适用主体", "", "每年进行健康检查，并建立健康档案", .duty⟩
theorem rule_a3bd5ca8520a_17 (e : Evidence) :
    review check_a3bd5ca8520a_17 e = outcome check_a3bd5ca8520a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3bd5ca8520a_17.context = .yes ∧ e.party check_a3bd5ca8520a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3bd5ca8520a_17.action = .yes ∧ qualification check_a3bd5ca8520a_17 e = .yes :=
  review_iff check_a3bd5ca8520a_17 e
example : tests check_a3bd5ca8520a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第三十八条（节选）　机动车上道路行驶，不得超过限速标志、标线标明的速度。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01492ff1935c_38 : Rule :=
  ⟨"机动车上道路行驶，", "本分句依上下文确定的适用主体", "", "超过限速标志、标线标明的速度", .ban⟩
theorem rule_01492ff1935c_38 (e : Evidence) :
    review check_01492ff1935c_38 e = outcome check_01492ff1935c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_01492ff1935c_38.context = .yes ∧ e.party check_01492ff1935c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01492ff1935c_38.action = .yes ∧ qualification check_01492ff1935c_38 e = .yes :=
  review_iff check_01492ff1935c_38 e
example : tests check_01492ff1935c_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第五十三条（节选）　违法行为情节轻微、未影响道路通行，当事人在现场的，应当指出违法行为，给予警告后放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01492ff1935c_53 : Rule :=
  ⟨"违法行为情节轻微、未影响道路通行，当事人在现场的，", "本分句依上下文确定的适用主体", "", "指出违法行为，给予警告后放行", .duty⟩
theorem rule_01492ff1935c_53 (e : Evidence) :
    review check_01492ff1935c_53 e = outcome check_01492ff1935c_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_01492ff1935c_53.context = .yes ∧ e.party check_01492ff1935c_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01492ff1935c_53.action = .yes ∧ qualification check_01492ff1935c_53 e = .yes :=
  review_iff check_01492ff1935c_53 e
example : tests check_01492ff1935c_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第二十六条（节选）　进城务工的农村牧区劳动者享有与城镇劳动者平等的劳动权利，用人单位不得设置歧视性就业限制。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f69495977ac_26 : Rule :=
  ⟨"进城务工的农村牧区劳动者享有与城镇劳动者平等的劳动权利", "用人单位", "", "设置歧视性就业限制", .ban⟩
theorem rule_2f69495977ac_26 (e : Evidence) :
    review check_2f69495977ac_26 e = outcome check_2f69495977ac_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f69495977ac_26.context = .yes ∧ e.party check_2f69495977ac_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f69495977ac_26.action = .yes ∧ qualification check_2f69495977ac_26 e = .yes :=
  review_iff check_2f69495977ac_26 e
example : tests check_2f69495977ac_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第六十一条（节选）　各级人民政府应当加快草畜一体化发展，推动以草定畜定牧，推进草原畜牧业转型升级，防止超载过牧；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27724aaca072_61 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加快草畜一体化发展，推动以草定畜定牧，推进草原畜牧业转型升级，防止超载过牧", .duty⟩
theorem rule_27724aaca072_61 (e : Evidence) :
    review check_27724aaca072_61 e = outcome check_27724aaca072_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_27724aaca072_61.context = .yes ∧ e.party check_27724aaca072_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27724aaca072_61.action = .yes ∧ qualification check_27724aaca072_61 e = .yes :=
  review_iff check_27724aaca072_61 e
example : tests check_27724aaca072_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第二十九条（节选）　旗县级以上人民政府农牧主管部门应当制定农药、化肥、农用薄膜等农业投入品减量使用计划，推进农业控肥、控药、控水、控膜行动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32c322bcd58d_29 : Rule :=
  ⟨"旗县级以上人民政府农牧主管部门", "旗县级以上人民政府农牧主管部门", "", "制定农药、化肥、农用薄膜等农业投入品减量使用计划，推进农业控肥、控药、控水、控膜行动", .duty⟩
theorem rule_32c322bcd58d_29 (e : Evidence) :
    review check_32c322bcd58d_29 e = outcome check_32c322bcd58d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_32c322bcd58d_29.context = .yes ∧ e.party check_32c322bcd58d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32c322bcd58d_29.action = .yes ∧ qualification check_32c322bcd58d_29 e = .yes :=
  review_iff check_32c322bcd58d_29 e
example : tests check_32c322bcd58d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第四条（节选）　依法服兵役是每一个公民的光荣义务，公民应当自觉按照法律、法规的规定接受征集。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6f02c8458f9_4 : Rule :=
  ⟨"依法服兵役是每一个公民的光荣义务", "公民", "", "自觉按照法律、法规的规定接受征集", .duty⟩
theorem rule_d6f02c8458f9_4 (e : Evidence) :
    review check_d6f02c8458f9_4 e = outcome check_d6f02c8458f9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6f02c8458f9_4.context = .yes ∧ e.party check_d6f02c8458f9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6f02c8458f9_4.action = .yes ∧ qualification check_d6f02c8458f9_4 e = .yes :=
  review_iff check_d6f02c8458f9_4 e
example : tests check_d6f02c8458f9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第三十二条（节选）　应征公民返乡、返校参加体格检查、政治考核、役前教育的，旗县级以上人民政府兵役机关可以按照有关规定给予差旅费补助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6f02c8458f9_32 : Rule :=
  ⟨"应征公民返乡、返校参加体格检查、政治考核、役前教育的", "旗县级以上人民政府兵役机关", "", "按照有关规定给予差旅费补助", .choice⟩
theorem rule_d6f02c8458f9_32 (e : Evidence) :
    review check_d6f02c8458f9_32 e = outcome check_d6f02c8458f9_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6f02c8458f9_32.context = .yes ∧ e.party check_d6f02c8458f9_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6f02c8458f9_32.action = .yes ∧ qualification check_d6f02c8458f9_32 e = .yes :=
  review_iff check_d6f02c8458f9_32 e
example : tests check_d6f02c8458f9_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第十条（节选）　公民应当牢固树立国家意识，热爱祖国，热爱人民，维护国家安全、荣誉和利益，维护国家统一；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65c2a0754ffb_10 : Rule :=
  ⟨"公民", "公民", "", "牢固树立国家意识，热爱祖国，热爱人民，维护国家安全、荣誉和利益，维护国家统一", .duty⟩
theorem rule_65c2a0754ffb_10 (e : Evidence) :
    review check_65c2a0754ffb_10 e = outcome check_65c2a0754ffb_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_65c2a0754ffb_10.context = .yes ∧ e.party check_65c2a0754ffb_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65c2a0754ffb_10.action = .yes ∧ qualification check_65c2a0754ffb_10 e = .yes :=
  review_iff check_65c2a0754ffb_10 e
example : tests check_65c2a0754ffb_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五十四条（节选）　旅行社组织边境旅游，应当对旅游者进行相关法律、法规以及爱国主义、保密、安全、卫生、友好交往、礼仪习俗等内容的培训教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a3696357db0_54 : Rule :=
  ⟨"旅行社组织边境旅游，", "本分句依上下文确定的适用主体", "", "对旅游者进行相关法律、法规以及爱国主义、保密、安全、卫生、友好交往、礼仪习俗等内容的培训教育", .duty⟩
theorem rule_0a3696357db0_54 (e : Evidence) :
    review check_0a3696357db0_54 e = outcome check_0a3696357db0_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a3696357db0_54.context = .yes ∧ e.party check_0a3696357db0_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a3696357db0_54.action = .yes ∧ qualification check_0a3696357db0_54 e = .yes :=
  review_iff check_0a3696357db0_54 e
example : tests check_0a3696357db0_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第十九条（节选）　设置、使用无线电台(站)应当严格遵守国家安全和保密的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d214ececace4_19 : Rule :=
  ⟨"设置、使用无线电台(站)", "本分句依上下文确定的适用主体", "", "严格遵守国家安全和保密的规定", .duty⟩
theorem rule_d214ececace4_19 (e : Evidence) :
    review check_d214ececace4_19 e = outcome check_d214ececace4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d214ececace4_19.context = .yes ∧ e.party check_d214ececace4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d214ececace4_19.action = .yes ∧ qualification check_d214ececace4_19 e = .yes :=
  review_iff check_d214ececace4_19 e
example : tests check_d214ececace4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十九条（节选）　经营者应当在入口处显著位置设置未成年人禁入、限入标志，并注明举报电话；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_061993441a02_39 : Rule :=
  ⟨"经营者", "经营者", "", "在入口处显著位置设置未成年人禁入、限入标志，并注明举报电话", .duty⟩
theorem rule_061993441a02_39 (e : Evidence) :
    review check_061993441a02_39 e = outcome check_061993441a02_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_061993441a02_39.context = .yes ∧ e.party check_061993441a02_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061993441a02_39.action = .yes ∧ qualification check_061993441a02_39 e = .yes :=
  review_iff check_061993441a02_39 e
example : tests check_061993441a02_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第四十一条（节选）　有关部门接到涉及未成年人的报告，应当依法及时受理、处置，并将处理结果告知报告单位或者人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_061993441a02_41 : Rule :=
  ⟨"有关部门接到涉及未成年人的报告，", "本分句依上下文确定的适用主体", "依法及时", "受理、处置，并将处理结果告知报告单位或者人员", .duty⟩
theorem rule_061993441a02_41 (e : Evidence) :
    review check_061993441a02_41 e = outcome check_061993441a02_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_061993441a02_41.context = .yes ∧ e.party check_061993441a02_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061993441a02_41.action = .yes ∧ qualification check_061993441a02_41 e = .yes :=
  review_iff check_061993441a02_41 e
example : tests check_061993441a02_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第二十条（节选）　机关、团体、企业事业单位和其他组织应当按照国家有关规定，定期向档案馆移交档案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83290b3f8b79_20 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "按照国家有关规定，定期向档案馆移交档案", .duty⟩
theorem rule_83290b3f8b79_20 (e : Evidence) :
    review check_83290b3f8b79_20 e = outcome check_83290b3f8b79_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_83290b3f8b79_20.context = .yes ∧ e.party check_83290b3f8b79_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83290b3f8b79_20.action = .yes ∧ qualification check_83290b3f8b79_20 e = .yes :=
  review_iff check_83290b3f8b79_20 e
example : tests check_83290b3f8b79_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第十二条（节选）　对在扑救重大、特别重大森林草原火灾中表现突出的单位和个人，可以由森林草原防火指挥机构当场给予表彰和奖励。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_462d6246078b_12 : Rule :=
  ⟨"对在扑救重大、特别重大森林草原火灾中表现突出的单位和个人，", "本分句依上下文确定的适用主体", "", "由森林草原防火指挥机构当场给予表彰和奖励", .choice⟩
theorem rule_462d6246078b_12 (e : Evidence) :
    review check_462d6246078b_12 e = outcome check_462d6246078b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_462d6246078b_12.context = .yes ∧ e.party check_462d6246078b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_462d6246078b_12.action = .yes ∧ qualification check_462d6246078b_12 e = .yes :=
  review_iff check_462d6246078b_12 e
example : tests check_462d6246078b_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第三十六条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fe28eddcb00_36 : Rule :=
  ⟨"各类建（构）筑物、场所和设施安装雷电防护装置", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_4fe28eddcb00_36 (e : Evidence) :
    review check_4fe28eddcb00_36 e = outcome check_4fe28eddcb00_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fe28eddcb00_36.context = .yes ∧ e.party check_4fe28eddcb00_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fe28eddcb00_36.action = .yes ∧ qualification check_4fe28eddcb00_36 e = .yes :=
  review_iff check_4fe28eddcb00_36 e
example : tests check_4fe28eddcb00_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第三条（节选）　水土保持工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持山水林田湖草沙一体化保护和系统治理，实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5119914f213f_3 : Rule :=
  ⟨"水土保持工作", "水土保持工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持山水林田湖草沙一体化保护和系统治理，实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针", .duty⟩
theorem rule_5119914f213f_3 (e : Evidence) :
    review check_5119914f213f_3 e = outcome check_5119914f213f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5119914f213f_3.context = .yes ∧ e.party check_5119914f213f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5119914f213f_3.action = .yes ∧ qualification check_5119914f213f_3 e = .yes :=
  review_iff check_5119914f213f_3 e
example : tests check_5119914f213f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第二条（节选）　法治宣传教育应当以习近平新时代中国特色社会主义思想为指导，全面学习宣传贯彻习近平法治思想，宣传以宪法为核心的中国特色社会主义法律体系，宣传党内法规，宣传立法、执法、司法、守法等法治实践，推进多层次多领域依法治理，培养公民尊法学法守法用法的意识和行为习惯，促进企业事业单位、社会团体和其他组织依法办事、诚信守法，增强国家机关依法决策、依法行政、公正司法的能力，提高社会治理法治化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b811b8fb2bad_2 : Rule :=
  ⟨"法治宣传教育", "本分句依上下文确定的适用主体", "", "以习近平新时代中国特色社会主义思想为指导，全面学习宣传贯彻习近平法治思想，宣传以宪法为核心的中国特色社会主义法律体系，宣传党内法规，宣传立法、执法、司法、守法等法治实践，推进多层次多领域依法治理，培养公民尊法学法守法用法的意识和行为习惯，促进企业事业单位、社会团体和其他组织依法办事、诚信守法，增强国家机关依法决策、依法行政、公正司法的能力，提高社会治理法治化水平", .duty⟩
theorem rule_b811b8fb2bad_2 (e : Evidence) :
    review check_b811b8fb2bad_2 e = outcome check_b811b8fb2bad_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b811b8fb2bad_2.context = .yes ∧ e.party check_b811b8fb2bad_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b811b8fb2bad_2.action = .yes ∧ qualification check_b811b8fb2bad_2 e = .yes :=
  review_iff check_b811b8fb2bad_2 e
example : tests check_b811b8fb2bad_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第六条（节选）　法治宣传教育应当通过多种载体、形式和方法，开展法律进农村、进社区、进校园、进机关、进企业、进军营、进网络以及法律宣传月、宣传周、宣传日和“法治乌兰牧骑”等普法宣传活动，着力提高普法针对性和实效性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b811b8fb2bad_6 : Rule :=
  ⟨"法治宣传教育", "本分句依上下文确定的适用主体", "", "通过多种载体、形式和方法，开展法律进农村、进社区、进校园、进机关、进企业、进军营、进网络以及法律宣传月、宣传周、宣传日和“法治乌兰牧骑”等普法宣传活动，着力提高普法针对性和实效性", .duty⟩
theorem rule_b811b8fb2bad_6 (e : Evidence) :
    review check_b811b8fb2bad_6 e = outcome check_b811b8fb2bad_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b811b8fb2bad_6.context = .yes ∧ e.party check_b811b8fb2bad_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b811b8fb2bad_6.action = .yes ∧ qualification check_b811b8fb2bad_6 e = .yes :=
  review_iff check_b811b8fb2bad_6 e
example : tests check_b811b8fb2bad_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三十三条（节选）　基础测绘成果和政府投资完成的其他测绘成果，用于国家机关决策和社会公益性事业的，应当无偿提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b2772e0d3f8_33 : Rule :=
  ⟨"基础测绘成果和政府投资完成的其他测绘成果，用于国家机关决策和社会公益性事业的，", "本分句依上下文确定的适用主体", "", "无偿提供", .duty⟩
theorem rule_4b2772e0d3f8_33 (e : Evidence) :
    review check_4b2772e0d3f8_33 e = outcome check_4b2772e0d3f8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b2772e0d3f8_33.context = .yes ∧ e.party check_4b2772e0d3f8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b2772e0d3f8_33.action = .yes ∧ qualification check_4b2772e0d3f8_33 e = .yes :=
  review_iff check_4b2772e0d3f8_33 e
example : tests check_4b2772e0d3f8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十条（节选）　公共娱乐场所实际容纳人数不得超出国家消防技术标准规定人数。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1006d1b24f5_30 : Rule :=
  ⟨"公共娱乐场所实际容纳人数", "本分句依上下文确定的适用主体", "", "超出国家消防技术标准规定人数", .ban⟩
theorem rule_f1006d1b24f5_30 (e : Evidence) :
    review check_f1006d1b24f5_30 e = outcome check_f1006d1b24f5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_30.context = .yes ∧ e.party check_f1006d1b24f5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_30.action = .yes ∧ qualification check_f1006d1b24f5_30 e = .yes :=
  review_iff check_f1006d1b24f5_30 e
example : tests check_f1006d1b24f5_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第四十二条（节选）　新建、改建、扩建和装修的建设工程，建设单位应当与施工单位在合同中约定消防安全责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1006d1b24f5_42 : Rule :=
  ⟨"新建、改建、扩建和装修的建设工程", "建设单位", "", "与施工单位在合同中约定消防安全责任", .duty⟩
theorem rule_f1006d1b24f5_42 (e : Evidence) :
    review check_f1006d1b24f5_42 e = outcome check_f1006d1b24f5_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_42.context = .yes ∧ e.party check_f1006d1b24f5_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_42.action = .yes ∧ qualification check_f1006d1b24f5_42 e = .yes :=
  review_iff check_f1006d1b24f5_42 e
example : tests check_f1006d1b24f5_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第五十条（节选）　消防救援机构对存在重大火灾隐患的单位或者场所，可以公告警示或者通过新闻媒体予以公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1006d1b24f5_50 : Rule :=
  ⟨"消防救援机构对存在重大火灾隐患的单位或者场所，", "本分句依上下文确定的适用主体", "", "公告警示或者通过新闻媒体予以公布", .choice⟩
theorem rule_f1006d1b24f5_50 (e : Evidence) :
    review check_f1006d1b24f5_50 e = outcome check_f1006d1b24f5_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_50.context = .yes ∧ e.party check_f1006d1b24f5_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_50.action = .yes ∧ qualification check_f1006d1b24f5_50 e = .yes :=
  review_iff check_f1006d1b24f5_50 e
example : tests check_f1006d1b24f5_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第五十八条（节选）　消防救援机构在执行灭火救援任务时，自然资源、生态环境、住房和城乡建设、交通运输、地震、气象、通信、供水、供电、供气等有关部门和单位，应当及时、无偿向消防救援机构提供相关信息资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1006d1b24f5_58 : Rule :=
  ⟨"消防救援机构在执行灭火救援任务时，自然资源、生态环境、住房和城乡建设、交通运输、地震、气象、通信、供水、供电、供气等有关部门和单位，", "本分句依上下文确定的适用主体", "", "及时、无偿向消防救援机构提供相关信息资料", .duty⟩
theorem rule_f1006d1b24f5_58 (e : Evidence) :
    review check_f1006d1b24f5_58 e = outcome check_f1006d1b24f5_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_58.context = .yes ∧ e.party check_f1006d1b24f5_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_58.action = .yes ∧ qualification check_f1006d1b24f5_58 e = .yes :=
  review_iff check_f1006d1b24f5_58 e
example : tests check_f1006d1b24f5_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第二十六条（节选）　每次使用前，客运索道、大型游乐设施操作人员应当向乘客讲解安全注意事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e1afc177b30_26 : Rule :=
  ⟨"每次使用前", "客运索道、大型游乐设施操作人员", "", "向乘客讲解安全注意事项", .duty⟩
theorem rule_9e1afc177b30_26 (e : Evidence) :
    review check_9e1afc177b30_26 e = outcome check_9e1afc177b30_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e1afc177b30_26.context = .yes ∧ e.party check_9e1afc177b30_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e1afc177b30_26.action = .yes ∧ qualification check_9e1afc177b30_26 e = .yes :=
  review_iff check_9e1afc177b30_26 e
example : tests check_9e1afc177b30_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第二十八条（节选）　电梯、客运索道、大型游乐设施的运营使用单位应当将电梯、客运索道、大型游乐设施的安全使用说明、安全注意事项和警示标志置于乘客易于注意的显著位置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e1afc177b30_28 : Rule :=
  ⟨"电梯、客运索道、大型游乐设施的运营使用单位", "电梯、客运索道、大型游乐设施的运营使用单位", "", "将电梯、客运索道、大型游乐设施的安全使用说明、安全注意事项和警示标志置于乘客易于注意的显著位置", .duty⟩
theorem rule_9e1afc177b30_28 (e : Evidence) :
    review check_9e1afc177b30_28 e = outcome check_9e1afc177b30_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e1afc177b30_28.context = .yes ∧ e.party check_9e1afc177b30_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e1afc177b30_28.action = .yes ∧ qualification check_9e1afc177b30_28 e = .yes :=
  review_iff check_9e1afc177b30_28 e
example : tests check_9e1afc177b30_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第八条（节选）　对危害电信设施安全的行为，任何单位和个人有权向当地公安机关、电信管理机构进行检举、控告。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ec95f7c3ceb_8 : Rule :=
  ⟨"对危害电信设施安全的行为", "任何单位和个人", "", "向当地公安机关、电信管理机构进行检举、控告", .right⟩
theorem rule_4ec95f7c3ceb_8 (e : Evidence) :
    review check_4ec95f7c3ceb_8 e = outcome check_4ec95f7c3ceb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ec95f7c3ceb_8.context = .yes ∧ e.party check_4ec95f7c3ceb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ec95f7c3ceb_8.action = .yes ∧ qualification check_4ec95f7c3ceb_8 e = .yes :=
  review_iff check_4ec95f7c3ceb_8 e
example : tests check_4ec95f7c3ceb_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第十四条（节选）　人力资源和社会保障、卫生健康、自然资源、农牧、市场监督管理、民政、住房和城乡建设、生态环境、林业和草原、文化和旅游、教育、交通运输、退役军人事务等部门，应当按照各自职责依法开展行政调解、行政裁决等工作，加强行业性、专业性调解组织建设，做优做强行业性、专业性调解，促进和规范矛盾纠纷多元化解工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2f459ca545e_14 : Rule :=
  ⟨"人力资源和社会保障、卫生健康、自然资源、农牧、市场监督管理、民政、住房和城乡建设、生态环境、林业和草原、文化和旅游、教育、交通运输、退役军人事务等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责依法开展行政调解、行政裁决等工作，加强行业性、专业性调解组织建设，做优做强行业性、专业性调解，促进和规范矛盾纠纷多元化解工作", .duty⟩
theorem rule_e2f459ca545e_14 (e : Evidence) :
    review check_e2f459ca545e_14 e = outcome check_e2f459ca545e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2f459ca545e_14.context = .yes ∧ e.party check_e2f459ca545e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2f459ca545e_14.action = .yes ∧ qualification check_e2f459ca545e_14 e = .yes :=
  review_iff check_e2f459ca545e_14 e
example : tests check_e2f459ca545e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第四十条（节选）　公证机构依法在民事、商事等领域开展矛盾纠纷化解，可以为当事人提供法律咨询、文书公证、调查取证和第三方调解等服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2f459ca545e_40 : Rule :=
  ⟨"公证机构依法在民事、商事等领域开展矛盾纠纷化解，", "本分句依上下文确定的适用主体", "", "为当事人提供法律咨询、文书公证、调查取证和第三方调解等服务", .choice⟩
theorem rule_e2f459ca545e_40 (e : Evidence) :
    review check_e2f459ca545e_40 e = outcome check_e2f459ca545e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2f459ca545e_40.context = .yes ∧ e.party check_e2f459ca545e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2f459ca545e_40.action = .yes ∧ qualification check_e2f459ca545e_40 e = .yes :=
  review_iff check_e2f459ca545e_40 e
example : tests check_e2f459ca545e_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第十二条（节选）　持卡人可以按照规定凭社会保障卡办理挂号、诊疗、住院、购药、结算、缴费等医疗健康与医疗保障业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a74ae414596f_12 : Rule :=
  ⟨"持卡人", "本分句依上下文确定的适用主体", "", "按照规定凭社会保障卡办理挂号、诊疗、住院、购药、结算、缴费等医疗健康与医疗保障业务", .choice⟩
theorem rule_a74ae414596f_12 (e : Evidence) :
    review check_a74ae414596f_12 e = outcome check_a74ae414596f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a74ae414596f_12.context = .yes ∧ e.party check_a74ae414596f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a74ae414596f_12.action = .yes ∧ qualification check_a74ae414596f_12 e = .yes :=
  review_iff check_a74ae414596f_12 e
example : tests check_a74ae414596f_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第二十三条（节选）　对尚未列入国家规定管制的、能够使人形成瘾癖的物质，自治区人民政府公安机关应当会同同级卫生健康、药品监督管理等部门组织专家进行风险评估，并根据风险评估结果采取相应的管理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebdd3694c9a4_23 : Rule :=
  ⟨"对尚未列入国家规定管制的、能够使人形成瘾癖的物质", "自治区人民政府公安机关", "", "会同同级卫生健康、药品监督管理等部门组织专家进行风险评估，并根据风险评估结果采取相应的管理措施", .duty⟩
theorem rule_ebdd3694c9a4_23 (e : Evidence) :
    review check_ebdd3694c9a4_23 e = outcome check_ebdd3694c9a4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_23.context = .yes ∧ e.party check_ebdd3694c9a4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_23.action = .yes ∧ qualification check_ebdd3694c9a4_23 e = .yes :=
  review_iff check_ebdd3694c9a4_23 e
example : tests check_ebdd3694c9a4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第二十六条（节选）　苏木乡镇人民政府、街道办事处应当加强对出租屋、闲置厂房、仓库、养殖场等场所的巡查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebdd3694c9a4_26 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处", "苏木乡镇人民政府、街道办事处", "", "加强对出租屋、闲置厂房、仓库、养殖场等场所的巡查", .duty⟩
theorem rule_ebdd3694c9a4_26 (e : Evidence) :
    review check_ebdd3694c9a4_26 e = outcome check_ebdd3694c9a4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_26.context = .yes ∧ e.party check_ebdd3694c9a4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_26.action = .yes ∧ qualification check_ebdd3694c9a4_26 e = .yes :=
  review_iff check_ebdd3694c9a4_26 e
example : tests check_ebdd3694c9a4_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第十一条（节选）　科研机构、高等院校以及自然科学和社会科学类社会团体应当组织、支持和鼓励科学技术工作者和教师开展科普活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6e0eb5eba3b_11 : Rule :=
  ⟨"科研机构、高等院校以及自然科学和社会科学类社会团体", "本分句依上下文确定的适用主体", "", "组织、支持和鼓励科学技术工作者和教师开展科普活动", .duty⟩
theorem rule_f6e0eb5eba3b_11 (e : Evidence) :
    review check_f6e0eb5eba3b_11 e = outcome check_f6e0eb5eba3b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6e0eb5eba3b_11.context = .yes ∧ e.party check_f6e0eb5eba3b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6e0eb5eba3b_11.action = .yes ∧ qualification check_f6e0eb5eba3b_11 e = .yes :=
  review_iff check_f6e0eb5eba3b_11 e
example : tests check_f6e0eb5eba3b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第五十二条（节选）　科学技术人员应当大力弘扬爱国、创新、求实、奉献、协同、育人的科学家精神，坚守工匠精神，在各类科学技术活动中遵守学术和伦理规范，恪守职业道德，诚实守信；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_455e1f8db19a_52 : Rule :=
  ⟨"科学技术人员", "科学技术人员", "", "大力弘扬爱国、创新、求实、奉献、协同、育人的科学家精神，坚守工匠精神，在各类科学技术活动中遵守学术和伦理规范，恪守职业道德，诚实守信", .duty⟩
theorem rule_455e1f8db19a_52 (e : Evidence) :
    review check_455e1f8db19a_52 e = outcome check_455e1f8db19a_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_455e1f8db19a_52.context = .yes ∧ e.party check_455e1f8db19a_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_455e1f8db19a_52.action = .yes ∧ qualification check_455e1f8db19a_52 e = .yes :=
  review_iff check_455e1f8db19a_52 e
example : tests check_455e1f8db19a_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第三条（节选）　筑牢祖国北疆安全稳定屏障，应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，坚持发展和安全并重，守住安全发展底线，构建与新发展格局相适应的新安全格局，以新安全格局保障新发展格局。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_3 : Rule :=
  ⟨"筑牢祖国北疆安全稳定屏障，", "本分句依上下文确定的适用主体", "", "以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，牢牢把握党中央对内蒙古的战略定位，完整、准确、全面贯彻新发展理念，坚持发展和安全并重，守住安全发展底线，构建与新发展格局相适应的新安全格局，以新安全格局保障新发展格局", .duty⟩
theorem rule_18b607b76238_3 (e : Evidence) :
    review check_18b607b76238_3 e = outcome check_18b607b76238_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_3.context = .yes ∧ e.party check_18b607b76238_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_3.action = .yes ∧ qualification check_18b607b76238_3 e = .yes :=
  review_iff check_18b607b76238_3 e
example : tests check_18b607b76238_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第九条（节选）　维护国家政治安全应当坚定维护国家政权安全、制度安全、意识形态安全，捍卫国家主权、统一、领土完整、安全和发展利益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18b607b76238_9 : Rule :=
  ⟨"维护国家政治安全", "本分句依上下文确定的适用主体", "", "坚定维护国家政权安全、制度安全、意识形态安全，捍卫国家主权、统一、领土完整、安全和发展利益", .duty⟩
theorem rule_18b607b76238_9 (e : Evidence) :
    review check_18b607b76238_9 e = outcome check_18b607b76238_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_9.context = .yes ∧ e.party check_18b607b76238_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_9.action = .yes ∧ qualification check_18b607b76238_9 e = .yes :=
  review_iff check_18b607b76238_9 e
example : tests check_18b607b76238_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
