import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第十三条（节选）　各级人民政府和县级以上人民政府有关部门应当优化乡村产业布局，发挥区域特色优势，大力发展旱作农业、草食畜牧业、高效节水农业、设施农业、特色农业；
义务履行逐份记录核对
-/
def check_27fb002d2d23_13 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门", .duty, "优化乡村产业布局，发挥区域特色优势，大力发展旱作农业、草食畜牧业、高效节水农业、设施农业、特色农业"⟩
theorem rule_27fb002d2d23_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_27fb002d2d23_13 s allSeen xs = positive check_27fb002d2d23_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_27fb002d2d23_13 x) ∧
    (review check_27fb002d2d23_13 s allSeen xs = negative check_27fb002d2d23_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_27fb002d2d23_13 xs = .no) :=
  ⟨positive_iff check_27fb002d2d23_13 s allSeen xs, negative_iff check_27fb002d2d23_13 s allSeen xs⟩
example : tests check_27fb002d2d23_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十九条（节选）　常务委员会可以结合听取和审议议案或者报告，围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，进行专题询问。
可选行为逐份记录核对
-/
def check_98e040e8498d_39 : Rule :=
  ⟨"常务委员会", .permission, "结合听取和审议议案或者报告，围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，进行专题询问"⟩
theorem rule_98e040e8498d_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_98e040e8498d_39 s allSeen xs = positive check_98e040e8498d_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_98e040e8498d_39 x) ∧
    (review check_98e040e8498d_39 s allSeen xs = negative check_98e040e8498d_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_98e040e8498d_39 xs = .no) :=
  ⟨positive_iff check_98e040e8498d_39 s allSeen xs, negative_iff check_98e040e8498d_39 s allSeen xs⟩
example : tests check_98e040e8498d_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十四条（节选）　工会、消费者协会、居民（村民）委员会、新闻媒体以及其他社会组织和公民，有权对价格行为进行社会监督。
权利行使逐份记录核对
-/
def check_1773282985a8_34 : Rule :=
  ⟨"工会、消费者协会、居民（村民）委员会、新闻媒体以及其他社会组织和公民", .right, "对价格行为进行社会监督"⟩
theorem rule_1773282985a8_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_1773282985a8_34 s allSeen xs = positive check_1773282985a8_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1773282985a8_34 x) ∧
    (review check_1773282985a8_34 s allSeen xs = negative check_1773282985a8_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1773282985a8_34 xs = .no) :=
  ⟨positive_iff check_1773282985a8_34 s allSeen xs, negative_iff check_1773282985a8_34 s allSeen xs⟩
example : tests check_1773282985a8_34 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第六十条（节选）　县级以上人民代表大会常务委员会应当在预算编制审查和执行情况监督中，加强对本级财政涉及中小企业发展的各类专项资金使用情况的监督。
义务履行逐份记录核对
-/
def check_8feb23118829_60 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", .duty, "在预算编制审查和执行情况监督中，加强对本级财政涉及中小企业发展的各类专项资金使用情况的监督"⟩
theorem rule_8feb23118829_60 (s allSeen : Fact) (xs : List Entry) :
    (review check_8feb23118829_60 s allSeen xs = positive check_8feb23118829_60.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8feb23118829_60 x) ∧
    (review check_8feb23118829_60 s allSeen xs = negative check_8feb23118829_60.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8feb23118829_60 xs = .no) :=
  ⟨positive_iff check_8feb23118829_60 s allSeen xs, negative_iff check_8feb23118829_60 s allSeen xs⟩
example : tests check_8feb23118829_60 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十条（节选）　地方性法规制定机关或者起草单位，应当通过广播、电视、报纸和网络等媒体，向社会发布公众参与立法的相关信息。
义务履行逐份记录核对
-/
def check_cd1a8c50214a_10 : Rule :=
  ⟨"地方性法规制定机关或者起草单位", .duty, "通过广播、电视、报纸和网络等媒体，向社会发布公众参与立法的相关信息"⟩
theorem rule_cd1a8c50214a_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_cd1a8c50214a_10 s allSeen xs = positive check_cd1a8c50214a_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cd1a8c50214a_10 x) ∧
    (review check_cd1a8c50214a_10 s allSeen xs = negative check_cd1a8c50214a_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cd1a8c50214a_10 xs = .no) :=
  ⟨positive_iff check_cd1a8c50214a_10 s allSeen xs, negative_iff check_cd1a8c50214a_10 s allSeen xs⟩
example : tests check_cd1a8c50214a_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第十七条（节选）　审计机关和被审计部门、单位应当在本级人大常委会审议审计工作报告和审计查出问题整改情况报告后，依法依规将报告向社会公告，接受社会监督。
义务履行逐份记录核对
-/
def check_703e67c27460_17 : Rule :=
  ⟨"审计机关和被审计部门、单位", .duty, "在本级人大常委会审议审计工作报告和审计查出问题整改情况报告后，依法依规将报告向社会公告，接受社会监督"⟩
theorem rule_703e67c27460_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_703e67c27460_17 s allSeen xs = positive check_703e67c27460_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_703e67c27460_17 x) ∧
    (review check_703e67c27460_17 s allSeen xs = negative check_703e67c27460_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_703e67c27460_17 xs = .no) :=
  ⟨positive_iff check_703e67c27460_17 s allSeen xs, negative_iff check_703e67c27460_17 s allSeen xs⟩
example : tests check_703e67c27460_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第二十四条（节选）　县级以上人民政府地震工作主管部门或者机构，应当会同有关部门，加强对地震安全性评价工作的监督检查。
义务履行逐份记录核对
-/
def check_d934c067feff_24 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门或者机构", .duty, "会同有关部门，加强对地震安全性评价工作的监督检查"⟩
theorem rule_d934c067feff_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_d934c067feff_24 s allSeen xs = positive check_d934c067feff_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d934c067feff_24 x) ∧
    (review check_d934c067feff_24 s allSeen xs = negative check_d934c067feff_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d934c067feff_24 xs = .no) :=
  ⟨positive_iff check_d934c067feff_24 s allSeen xs, negative_iff check_d934c067feff_24 s allSeen xs⟩
example : tests check_d934c067feff_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第十四条（节选）　国家机关、企业事业单位应当创造条件开展多种形式的体育健身和竞赛活动，提高职工体质和健康水平。
义务履行逐份记录核对
-/
def check_a6347e270ec6_14 : Rule :=
  ⟨"国家机关、企业事业单位", .duty, "创造条件开展多种形式的体育健身和竞赛活动，提高职工体质和健康水平"⟩
theorem rule_a6347e270ec6_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6347e270ec6_14 s allSeen xs = positive check_a6347e270ec6_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6347e270ec6_14 x) ∧
    (review check_a6347e270ec6_14 s allSeen xs = negative check_a6347e270ec6_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6347e270ec6_14 xs = .no) :=
  ⟨positive_iff check_a6347e270ec6_14 s allSeen xs, negative_iff check_a6347e270ec6_14 s allSeen xs⟩
example : tests check_a6347e270ec6_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第十五条（节选）　工会应当重视职工体育工作和广大职工的身体健康，发挥所属场馆的作用，倡导和推广适合职工工作特点的健身方法和锻炼项目。
义务履行逐份记录核对
-/
def check_a6347e270ec6_15 : Rule :=
  ⟨"工会", .duty, "重视职工体育工作和广大职工的身体健康，发挥所属场馆的作用，倡导和推广适合职工工作特点的健身方法和锻炼项目"⟩
theorem rule_a6347e270ec6_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6347e270ec6_15 s allSeen xs = positive check_a6347e270ec6_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6347e270ec6_15 x) ∧
    (review check_a6347e270ec6_15 s allSeen xs = negative check_a6347e270ec6_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6347e270ec6_15 xs = .no) :=
  ⟨positive_iff check_a6347e270ec6_15 s allSeen xs, negative_iff check_a6347e270ec6_15 s allSeen xs⟩
example : tests check_a6347e270ec6_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第三十一条（节选）　各政党、各人民团体，可以联合或者单独推荐代表候选人。
可选行为逐份记录核对
-/
def check_c41837ddbaee_31 : Rule :=
  ⟨"各政党、各人民团体", .permission, "联合或者单独推荐代表候选人"⟩
theorem rule_c41837ddbaee_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_c41837ddbaee_31 s allSeen xs = positive check_c41837ddbaee_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c41837ddbaee_31 x) ∧
    (review check_c41837ddbaee_31 s allSeen xs = negative check_c41837ddbaee_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c41837ddbaee_31 xs = .no) :=
  ⟨positive_iff check_c41837ddbaee_31 s allSeen xs, negative_iff check_c41837ddbaee_31 s allSeen xs⟩
example : tests check_c41837ddbaee_31 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十一条（节选）　政府应保证师范院校在校学生人数平均的教育经费和公用经费逐年增长，使师范院校的办学条件达到国家规定的标准，提高师范教育的现代化水平。
义务履行逐份记录核对
-/
def check_3ffcf0a7a46a_11 : Rule :=
  ⟨"政府", .duty, "保证师范院校在校学生人数平均的教育经费和公用经费逐年增长，使师范院校的办学条件达到国家规定的标准，提高师范教育的现代化水平"⟩
theorem rule_3ffcf0a7a46a_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_3ffcf0a7a46a_11 s allSeen xs = positive check_3ffcf0a7a46a_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3ffcf0a7a46a_11 x) ∧
    (review check_3ffcf0a7a46a_11 s allSeen xs = negative check_3ffcf0a7a46a_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3ffcf0a7a46a_11 xs = .no) :=
  ⟨positive_iff check_3ffcf0a7a46a_11 s allSeen xs, negative_iff check_3ffcf0a7a46a_11 s allSeen xs⟩
example : tests check_3ffcf0a7a46a_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十七条（节选）　各级人民政府应作出具体规定，适当提高教师退休金比例。
义务履行逐份记录核对
-/
def check_3ffcf0a7a46a_17 : Rule :=
  ⟨"各级人民政府", .duty, "作出具体规定，适当提高教师退休金比例"⟩
theorem rule_3ffcf0a7a46a_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_3ffcf0a7a46a_17 s allSeen xs = positive check_3ffcf0a7a46a_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3ffcf0a7a46a_17 x) ∧
    (review check_3ffcf0a7a46a_17 s allSeen xs = negative check_3ffcf0a7a46a_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3ffcf0a7a46a_17 xs = .no) :=
  ⟨positive_iff check_3ffcf0a7a46a_17 s allSeen xs, negative_iff check_3ffcf0a7a46a_17 s allSeen xs⟩
example : tests check_3ffcf0a7a46a_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第二十五条（节选）　省教育行政部门应当积极主动协调省级有关部门，在校舍危房改造、普及九年义务教育和扫除青壮年文盲等教育专项经费的安排上向民族自治地方倾斜；
义务履行逐份记录核对
-/
def check_7db03e26753f_25 : Rule :=
  ⟨"省教育行政部门", .duty, "积极主动协调省级有关部门，在校舍危房改造、普及九年义务教育和扫除青壮年文盲等教育专项经费的安排上向民族自治地方倾斜"⟩
theorem rule_7db03e26753f_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_7db03e26753f_25 s allSeen xs = positive check_7db03e26753f_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7db03e26753f_25 x) ∧
    (review check_7db03e26753f_25 s allSeen xs = negative check_7db03e26753f_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7db03e26753f_25 xs = .no) :=
  ⟨positive_iff check_7db03e26753f_25 s allSeen xs, negative_iff check_7db03e26753f_25 s allSeen xs⟩
example : tests check_7db03e26753f_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第六条（节选）　群众性护渔组织，应当在所在地县级以上人民政府渔业行政主管部门指导下依法开展护渔工作。
义务履行逐份记录核对
-/
def check_390c586843c6_6 : Rule :=
  ⟨"群众性护渔组织", .duty, "在所在地县级以上人民政府渔业行政主管部门指导下依法开展护渔工作"⟩
theorem rule_390c586843c6_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_390c586843c6_6 s allSeen xs = positive check_390c586843c6_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_390c586843c6_6 x) ∧
    (review check_390c586843c6_6 s allSeen xs = negative check_390c586843c6_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_390c586843c6_6 xs = .no) :=
  ⟨positive_iff check_390c586843c6_6 s allSeen xs, negative_iff check_390c586843c6_6 s allSeen xs⟩
example : tests check_390c586843c6_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第五十九条（节选）　工会、共青团、妇联、残联等人民团体应当结合各自职责和工作特点，通过多种方式做好平安建设相关工作，依法维护职工、未成年人、妇女、残疾人等的合法权益。
义务履行逐份记录核对
-/
def check_977271dc10d2_59 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体", .duty, "结合各自职责和工作特点，通过多种方式做好平安建设相关工作，依法维护职工、未成年人、妇女、残疾人等的合法权益"⟩
theorem rule_977271dc10d2_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_977271dc10d2_59 s allSeen xs = positive check_977271dc10d2_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_977271dc10d2_59 x) ∧
    (review check_977271dc10d2_59 s allSeen xs = negative check_977271dc10d2_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_977271dc10d2_59 xs = .no) :=
  ⟨positive_iff check_977271dc10d2_59 s allSeen xs, negative_iff check_977271dc10d2_59 s allSeen xs⟩
example : tests check_977271dc10d2_59 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第二十二条（节选）　用水单位应当按照行业用水定额用水，依据相关规定标准交纳费用。
义务履行逐份记录核对
-/
def check_4a43c0af6082_22 : Rule :=
  ⟨"用水单位", .duty, "按照行业用水定额用水，依据相关规定标准交纳费用"⟩
theorem rule_4a43c0af6082_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_4a43c0af6082_22 s allSeen xs = positive check_4a43c0af6082_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4a43c0af6082_22 x) ∧
    (review check_4a43c0af6082_22 s allSeen xs = negative check_4a43c0af6082_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4a43c0af6082_22 xs = .no) :=
  ⟨positive_iff check_4a43c0af6082_22 s allSeen xs, negative_iff check_4a43c0af6082_22 s allSeen xs⟩
example : tests check_4a43c0af6082_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第三十二条（节选）　县级以上人民政府文物行政部门、文物收藏单位应当利用现代信息技术，开展文物数字化建设，提升文物保护管理水平。
义务履行逐份记录核对
-/
def check_a7cee6142817_32 : Rule :=
  ⟨"县级以上人民政府文物行政部门、文物收藏单位", .duty, "利用现代信息技术，开展文物数字化建设，提升文物保护管理水平"⟩
theorem rule_a7cee6142817_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_a7cee6142817_32 s allSeen xs = positive check_a7cee6142817_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a7cee6142817_32 x) ∧
    (review check_a7cee6142817_32 s allSeen xs = negative check_a7cee6142817_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a7cee6142817_32 xs = .no) :=
  ⟨positive_iff check_a7cee6142817_32 s allSeen xs, negative_iff check_a7cee6142817_32 s allSeen xs⟩
example : tests check_a7cee6142817_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第三十六条（节选）　各级人民政府和农村基层组织，应当组织和扶持农村残疾人从事种植业、养殖业、手工业、农副产品加工业和其他形式的生产劳动。
义务履行逐份记录核对
-/
def check_f9605f80d088_36 : Rule :=
  ⟨"各级人民政府和农村基层组织", .duty, "组织和扶持农村残疾人从事种植业、养殖业、手工业、农副产品加工业和其他形式的生产劳动"⟩
theorem rule_f9605f80d088_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9605f80d088_36 s allSeen xs = positive check_f9605f80d088_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9605f80d088_36 x) ∧
    (review check_f9605f80d088_36 s allSeen xs = negative check_f9605f80d088_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9605f80d088_36 xs = .no) :=
  ⟨positive_iff check_f9605f80d088_36 s allSeen xs, negative_iff check_f9605f80d088_36 s allSeen xs⟩
example : tests check_f9605f80d088_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第四条（节选）　价格认定机构应当有一定数量的具有价格认定专业知识和实践工作经验的人员。
义务履行逐份记录核对
-/
def check_1aced5cf45ae_4 : Rule :=
  ⟨"价格认定机构", .duty, "有一定数量的具有价格认定专业知识和实践工作经验的人员"⟩
theorem rule_1aced5cf45ae_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_1aced5cf45ae_4 s allSeen xs = positive check_1aced5cf45ae_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1aced5cf45ae_4 x) ∧
    (review check_1aced5cf45ae_4 s allSeen xs = negative check_1aced5cf45ae_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1aced5cf45ae_4 xs = .no) :=
  ⟨positive_iff check_1aced5cf45ae_4 s allSeen xs, negative_iff check_1aced5cf45ae_4 s allSeen xs⟩
example : tests check_1aced5cf45ae_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第十三条（节选）　矛盾纠纷当事人应当诚实守信，遵守公序良俗，理性选择合法途径解决矛盾纠纷。
义务履行逐份记录核对
-/
def check_0a64da2d4846_13 : Rule :=
  ⟨"矛盾纠纷当事人", .duty, "诚实守信，遵守公序良俗，理性选择合法途径解决矛盾纠纷"⟩
theorem rule_0a64da2d4846_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_0a64da2d4846_13 s allSeen xs = positive check_0a64da2d4846_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0a64da2d4846_13 x) ∧
    (review check_0a64da2d4846_13 s allSeen xs = negative check_0a64da2d4846_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0a64da2d4846_13 xs = .no) :=
  ⟨positive_iff check_0a64da2d4846_13 s allSeen xs, negative_iff check_0a64da2d4846_13 s allSeen xs⟩
example : tests check_0a64da2d4846_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十二条（节选）　流域内市、县（区）人民政府应当积极拓展补充水源，组织有关部门采用人工增雨（雪）、集雨蓄水、洪水资源化等措施，增加流域水资源。
义务履行逐份记录核对
-/
def check_ae6cbba6408a_32 : Rule :=
  ⟨"流域内市、县（区）人民政府", .duty, "积极拓展补充水源，组织有关部门采用人工增雨（雪）、集雨蓄水、洪水资源化等措施，增加流域水资源"⟩
theorem rule_ae6cbba6408a_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_ae6cbba6408a_32 s allSeen xs = positive check_ae6cbba6408a_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ae6cbba6408a_32 x) ∧
    (review check_ae6cbba6408a_32 s allSeen xs = negative check_ae6cbba6408a_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ae6cbba6408a_32 xs = .no) :=
  ⟨positive_iff check_ae6cbba6408a_32 s allSeen xs, negative_iff check_ae6cbba6408a_32 s allSeen xs⟩
example : tests check_ae6cbba6408a_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第七条（节选）　各级地方、产业工会应当协助配合。
义务履行逐份记录核对
-/
def check_90463e8bf2b2_7 : Rule :=
  ⟨"各级地方、产业工会", .duty, "协助配合"⟩
theorem rule_90463e8bf2b2_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_90463e8bf2b2_7 s allSeen xs = positive check_90463e8bf2b2_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_90463e8bf2b2_7 x) ∧
    (review check_90463e8bf2b2_7 s allSeen xs = negative check_90463e8bf2b2_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_90463e8bf2b2_7 xs = .no) :=
  ⟨positive_iff check_90463e8bf2b2_7 s allSeen xs, negative_iff check_90463e8bf2b2_7 s allSeen xs⟩
example : tests check_90463e8bf2b2_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
