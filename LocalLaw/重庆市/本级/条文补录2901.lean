import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第二十一条（节选）　发生专利纠纷的，可以依法向专利管理部门申请专利纠纷调解，
可选程序对象核对
-/
def check_c490ba76abd3_21 : Rule := ⟨"发生专利纠纷的，", .permission, some "依法", "专利管理部门", "申请", "专利纠纷调解"⟩
theorem rule_c490ba76abd3_21 (e : Evidence) (c : Claim) :
    review check_c490ba76abd3_21 e c = .matched ↔ matchesRule check_c490ba76abd3_21 e c :=
  matches_iff check_c490ba76abd3_21 e c
example : tests check_c490ba76abd3_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第十四条（节选）　乡、民族乡、镇人民代表大会举行会议时，主席团，乡、民族乡、镇人民政府可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_2469a33f4d6e_14 : Rule := ⟨"乡、民族乡、镇人民代表大会举行会议时，主席团，乡、民族乡、镇人民政府", .permission, none, "本级人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_2469a33f4d6e_14 (e : Evidence) (c : Claim) :
    review check_2469a33f4d6e_14 e c = .matched ↔ matchesRule check_2469a33f4d6e_14 e c :=
  matches_iff check_2469a33f4d6e_14 e c
example : tests check_2469a33f4d6e_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第十九条（节选）　乡、民族乡、镇人民代表大会审议议案和有关报告的时候，代表可以向本级有关国家机关和单位提出询问，
可选程序对象核对
-/
def check_2469a33f4d6e_19 : Rule := ⟨"乡、民族乡、镇人民代表大会审议议案和有关报告的时候，代表", .permission, none, "本级有关国家机关和单位", "提出", "询问"⟩
theorem rule_2469a33f4d6e_19 (e : Evidence) (c : Claim) :
    review check_2469a33f4d6e_19 e c = .matched ↔ matchesRule check_2469a33f4d6e_19 e c :=
  matches_iff check_2469a33f4d6e_19 e c
example : tests check_2469a33f4d6e_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十一条（节选）　主任会议可以向常委会提出属于常委会职权范围内的议案，
可选程序对象核对
-/
def check_e4757f3902c2_21 : Rule := ⟨"主任会议", .permission, none, "常委会", "提出", "属于常委会职权范围内的议案"⟩
theorem rule_e4757f3902c2_21 (e : Evidence) (c : Claim) :
    review check_e4757f3902c2_21 e c = .matched ↔ matchesRule check_e4757f3902c2_21 e c :=
  matches_iff check_e4757f3902c2_21 e c
example : tests check_e4757f3902c2_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十七条（节选）　在人民代表大会闭会期间，人大常委会组成人员、人民代表大会专门委员会组成人员、人民政府领导人员、监察委员会主任、人民法院院长、人民检察院检察长可以书面向人大常委会提出辞职请求，
可选程序对象核对
-/
def check_d247b3f1c772_27 : Rule := ⟨"在人民代表大会闭会期间，人大常委会组成人员、人民代表大会专门委员会组成人员、人民政府领导人员、监察委员会主任、人民法院院长、人民检察院检察长", .permission, some "书面", "人大常委会", "提出", "辞职请求"⟩
theorem rule_d247b3f1c772_27 (e : Evidence) (c : Claim) :
    review check_d247b3f1c772_27 e c = .matched ↔ matchesRule check_d247b3f1c772_27 e c :=
  matches_iff check_d247b3f1c772_27 e c
example : tests check_d247b3f1c772_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十六条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_6e1533977beb_26 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_6e1533977beb_26 (e : Evidence) (c : Claim) :
    review check_6e1533977beb_26 e c = .matched ↔ matchesRule check_6e1533977beb_26 e c :=
  matches_iff check_6e1533977beb_26 e c
example : tests check_6e1533977beb_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六十三条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院、市人民代表大会专门委员会，区县（自治县）人民代表大会常务委员会，可以书面向市人民代表大会常务委员会提出法规解释要求。
可选程序对象核对
-/
def check_6e1533977beb_63 : Rule := ⟨"市人民政府、市监察委员会、市高级人民法院、市人民检察院、市人民代表大会专门委员会，区县（自治县）人民代表大会常务委员会，", .permission, some "书面", "市人民代表大会常务委员会", "提出", "法规解释要求"⟩
theorem rule_6e1533977beb_63 (e : Evidence) (c : Claim) :
    review check_6e1533977beb_63 e c = .matched ↔ matchesRule check_6e1533977beb_63 e c :=
  matches_iff check_6e1533977beb_63 e c
example : tests check_6e1533977beb_63 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第四十一条（节选）　职工与用人单位之间因缴纳失业保险费发生纠纷的，可以向劳动争议仲裁委员会申请仲裁，
可选程序对象核对
-/
def check_e06597f54209_41 : Rule := ⟨"职工与用人单位之间因缴纳失业保险费发生纠纷的，", .permission, none, "劳动争议仲裁委员会", "申请", "仲裁"⟩
theorem rule_e06597f54209_41 (e : Evidence) (c : Claim) :
    review check_e06597f54209_41 e c = .matched ↔ matchesRule check_e06597f54209_41 e c :=
  matches_iff check_e06597f54209_41 e c
example : tests check_e06597f54209_41 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五十条（节选）　离婚后女方发现男方在离婚时有隐藏、转移、变卖、毁损夫妻共同财产，或伪造债务的，可以向人民法院提起诉讼，
可选程序对象核对
-/
def check_9d665c54bbbc_50 : Rule := ⟨"离婚后女方发现男方在离婚时有隐藏、转移、变卖、毁损夫妻共同财产，或伪造债务的，", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_9d665c54bbbc_50 (e : Evidence) (c : Claim) :
    review check_9d665c54bbbc_50 e c = .matched ↔ matchesRule check_9d665c54bbbc_50 e c :=
  matches_iff check_9d665c54bbbc_50 e c
example : tests check_9d665c54bbbc_50 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十七条（节选）　市、区县（自治县）人民代表大会代表十人以上联名，乡、民族乡、镇的人民代表大会代表五人以上联名，有权依法向本级人民代表大会提出属于本级人民代表大会职权范围内的议案。
权利行使对象核对
-/
def check_a75e051f3c19_17 : Rule := ⟨"市、区县（自治县）人民代表大会代表十人以上联名，乡、民族乡、镇的人民代表大会代表五人以上联名，", .right, some "依法", "本级人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_a75e051f3c19_17 (e : Evidence) (c : Claim) :
    review check_a75e051f3c19_17 e c = .matched ↔ matchesRule check_a75e051f3c19_17 e c :=
  matches_iff check_a75e051f3c19_17 e c
example : tests check_a75e051f3c19_17 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十条（节选）　每年底，市、区县（自治县）人民代表大会各专门委员会和常务委员会工作机构，市、区县（自治县）人民政府及其所属各部门、监察委员会、人民法院、人民检察院应当向本级人民代表大会常务委员会代表工作委员会提出下一年度拟邀请本级人民代表大会代表参与相关工作和活动的计划。
义务接收对象核对
-/
def check_a75e051f3c19_50 : Rule := ⟨"每年底，市、区县（自治县）人民代表大会各专门委员会和常务委员会工作机构，市、区县（自治县）人民政府及其所属各部门、监察委员会、人民法院、人民检察院", .obligation, none, "本级人民代表大会常务委员会代表工作委员会", "提出", "下一年度拟邀请本级人民代表大会代表参与相关工作和活动的计划"⟩
theorem rule_a75e051f3c19_50 (e : Evidence) (c : Claim) :
    review check_a75e051f3c19_50 e c = .matched ↔ matchesRule check_a75e051f3c19_50 e c :=
  matches_iff check_a75e051f3c19_50 e c
example : tests check_a75e051f3c19_50 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十三条（节选）　市、区县（自治县）人民政府及其所属各部门、监察委员会、人民法院、人民检察院应当向本级人民代表大会代表通报有关工作情况，
义务接收对象核对
-/
def check_a75e051f3c19_53 : Rule := ⟨"市、区县（自治县）人民政府及其所属各部门、监察委员会、人民法院、人民检察院", .obligation, none, "本级人民代表大会代表", "通报", "有关工作情况"⟩
theorem rule_a75e051f3c19_53 (e : Evidence) (c : Claim) :
    review check_a75e051f3c19_53 e c = .matched ↔ matchesRule check_a75e051f3c19_53 e c :=
  matches_iff check_a75e051f3c19_53 e c
example : tests check_a75e051f3c19_53 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第七十四条（节选）　市人民代表大会代表可以书面向选举他的区县（自治县）人民代表大会的常务委员会提出辞职，
可选程序对象核对
-/
def check_a75e051f3c19_74 : Rule := ⟨"市人民代表大会代表", .permission, some "书面", "选举他的区县（自治县）人民代表大会的常务委员会", "提出", "辞职"⟩
theorem rule_a75e051f3c19_74 (e : Evidence) (c : Claim) :
    review check_a75e051f3c19_74 e c = .matched ↔ matchesRule check_a75e051f3c19_74 e c :=
  matches_iff check_a75e051f3c19_74 e c
example : tests check_a75e051f3c19_74 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三十六条（节选）　职业培训机构就减免部分可以向所在地区县（自治县）人力资源和社会保障行政部门申请职业培训补贴。
可选程序对象核对
-/
def check_e3ea40d64a96_36 : Rule := ⟨"职业培训机构就减免部分", .permission, none, "所在地区县（自治县）人力资源和社会保障行政部门", "申请", "职业培训补贴"⟩
theorem rule_e3ea40d64a96_36 (e : Evidence) (c : Claim) :
    review check_e3ea40d64a96_36 e c = .matched ↔ matchesRule check_e3ea40d64a96_36 e c :=
  matches_iff check_e3ea40d64a96_36 e c
example : tests check_e3ea40d64a96_36 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三十九条（节选）　职业评价机构就减免部分可以向所在地区县（自治县）人力资源和社会保障行政部门申请职业技能评价补贴。
可选程序对象核对
-/
def check_e3ea40d64a96_39 : Rule := ⟨"职业评价机构就减免部分", .permission, none, "所在地区县（自治县）人力资源和社会保障行政部门", "申请", "职业技能评价补贴"⟩
theorem rule_e3ea40d64a96_39 (e : Evidence) (c : Claim) :
    review check_e3ea40d64a96_39 e c = .matched ↔ matchesRule check_e3ea40d64a96_39 e c :=
  matches_iff check_e3ea40d64a96_39 e c
example : tests check_e3ea40d64a96_39 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第十一条（节选）　对已完成开发建设任务且不具备开发新区域条件的开发区，区县（自治县）人民政府可以向市人民政府提出申请，
可选程序对象核对
-/
def check_319d75fe0530_11 : Rule := ⟨"对已完成开发建设任务且不具备开发新区域条件的开发区，区县（自治县）人民政府", .permission, none, "市人民政府", "提出", "申请"⟩
theorem rule_319d75fe0530_11 (e : Evidence) (c : Claim) :
    review check_319d75fe0530_11 e c = .matched ↔ matchesRule check_319d75fe0530_11 e c :=
  matches_iff check_319d75fe0530_11 e c
example : tests check_319d75fe0530_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十条（节选）　确需征收、征用林地的单位或个人应当向县级以上林业主管部门提出申请，
义务接收对象核对
-/
def check_2e959ad86fb5_20 : Rule := ⟨"确需征收、征用林地的单位或个人", .obligation, none, "县级以上林业主管部门", "提出", "申请"⟩
theorem rule_2e959ad86fb5_20 (e : Evidence) (c : Claim) :
    review check_2e959ad86fb5_20 e c = .matched ↔ matchesRule check_2e959ad86fb5_20 e c :=
  matches_iff check_2e959ad86fb5_20 e c
example : tests check_2e959ad86fb5_20 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第十一条（节选）　承接包车客运业务的，承运人应当向车辆道路运输证核发地区县（自治县）道路运输机构申请领取包车客运标志牌。
义务接收对象核对
-/
def check_054a00526d21_11 : Rule := ⟨"承接包车客运业务的，承运人", .obligation, none, "车辆道路运输证核发地区县（自治县）道路运输机构", "申请", "领取包车客运标志牌"⟩
theorem rule_054a00526d21_11 (e : Evidence) (c : Claim) :
    review check_054a00526d21_11 e c = .matched ↔ matchesRule check_054a00526d21_11 e c :=
  matches_iff check_054a00526d21_11 e c
example : tests check_054a00526d21_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
