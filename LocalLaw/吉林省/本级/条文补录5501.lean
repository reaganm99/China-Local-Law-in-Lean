import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第六条（节选）　代表所在单位应当依法为代表建议、批评和意见办理工作提供保障。
依法履行事项核对
-/
def check_94d34cf9a1e6_6 : Rule := ⟨"", "代表所在单位", .duty, "为代表建议、批评和意见办理工作提供保障"⟩
theorem rule_94d34cf9a1e6_6 (e : Evidence) :
    review check_94d34cf9a1e6_6 e = .confirmed ↔ verified check_94d34cf9a1e6_6 e :=
  verified_iff check_94d34cf9a1e6_6 e
example : tests check_94d34cf9a1e6_6 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第四十七条（节选）　逾期未补建的，由县级以上建设主管部门依法处理。
依法办理主体核对
-/
def check_1924b68527be_47 : Rule := ⟨"逾期未补建的，", "县级以上建设主管部门", .assigned, "处理"⟩
theorem rule_1924b68527be_47 (e : Evidence) :
    review check_1924b68527be_47 e = .confirmed ↔ verified check_1924b68527be_47 e :=
  verified_iff check_1924b68527be_47 e
example : tests check_1924b68527be_47 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第十四条（节选）　农民专业合作社应当依法建立财务管理制度，并经成员大会或者成员代表大会审议通过。
依法履行事项核对
-/
def check_9b3e29d2d188_14 : Rule := ⟨"", "农民专业合作社", .duty, "建立财务管理制度，并经成员大会或者成员代表大会审议通过"⟩
theorem rule_9b3e29d2d188_14 (e : Evidence) :
    review check_9b3e29d2d188_14 e = .confirmed ↔ verified check_9b3e29d2d188_14 e :=
  verified_iff check_9b3e29d2d188_14 e
example : tests check_9b3e29d2d188_14 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第十条（节选）　人民法院应当依法健全诉讼与非诉讼相衔接的纠纷化解机制，加强与行政机关、仲裁机构、调解组织或者其他具有纠纷化解职能的组织协调配合，推动在程序安排、效力确认、法律指导等方面的有机衔接。
依法履行事项核对
-/
def check_7e9aa5386f95_10 : Rule := ⟨"", "人民法院", .duty, "健全诉讼与非诉讼相衔接的纠纷化解机制，加强与行政机关、仲裁机构、调解组织或者其他具有纠纷化解职能的组织协调配合，推动在程序安排、效力确认、法律指导等方面的有机衔接"⟩
theorem rule_7e9aa5386f95_10 (e : Evidence) :
    review check_7e9aa5386f95_10 e = .confirmed ↔ verified check_7e9aa5386f95_10 e :=
  verified_iff check_7e9aa5386f95_10 e
example : tests check_7e9aa5386f95_10 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第二十四条（节选）　铁路、公路、水上、航空的货运运营单位和邮政、快递等物流运营单位违反本办法第八条规定的，由交通运输管理部门、民航监管部门、铁路运输监管部门、邮政管理部门依法予以处罚。
依法办理主体核对
-/
def check_78b7ebe0ec96_24 : Rule := ⟨"铁路、公路、水上、航空的货运运营单位和邮政、快递等物流运营单位违反本办法第八条规定的，", "交通运输管理部门、民航监管部门、铁路运输监管部门、邮政管理部门", .assigned, "予以处罚"⟩
theorem rule_78b7ebe0ec96_24 (e : Evidence) :
    review check_78b7ebe0ec96_24 e = .confirmed ↔ verified check_78b7ebe0ec96_24 e :=
  verified_iff check_78b7ebe0ec96_24 e
example : tests check_78b7ebe0ec96_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十六条（节选）　有关部门或者单位应当依法查处。
依法履行事项核对
-/
def check_f642563e0525_36 : Rule := ⟨"", "有关部门或者单位", .duty, "查处"⟩
theorem rule_f642563e0525_36 (e : Evidence) :
    review check_f642563e0525_36 e = .confirmed ↔ verified check_f642563e0525_36 e :=
  verified_iff check_f642563e0525_36 e
example : tests check_f642563e0525_36 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第四十二条（节选）　违反本办法第二十五条、第二十六条、第二十七条，侵害农村妇女土地权益的，由乡（镇）人民政府依法调解；
依法办理主体核对
-/
def check_f642563e0525_42 : Rule := ⟨"违反本办法第二十五条、第二十六条、第二十七条，侵害农村妇女土地权益的，", "乡（镇）人民政府", .assigned, "调解"⟩
theorem rule_f642563e0525_42 (e : Evidence) :
    review check_f642563e0525_42 e = .confirmed ↔ verified check_f642563e0525_42 e :=
  verified_iff check_f642563e0525_42 e
example : tests check_f642563e0525_42 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第八条（节选）　志愿服务组织具备国务院《社会团体登记管理条例》规定条件的，由县级以上人民政府民政部门依法注册。
依法办理主体核对
-/
def check_00447b73b3b8_8 : Rule := ⟨"志愿服务组织具备国务院《社会团体登记管理条例》规定条件的，", "县级以上人民政府民政部门", .assigned, "注册"⟩
theorem rule_00447b73b3b8_8 (e : Evidence) :
    review check_00447b73b3b8_8 e = .confirmed ↔ verified check_00447b73b3b8_8 e :=
  verified_iff check_00447b73b3b8_8 e
example : tests check_00447b73b3b8_8 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第四十条（节选）　违反国家税收征管法律法规或者财务制度的，由有关部门依法处理。
依法办理主体核对
-/
def check_aa89eb196cb2_40 : Rule := ⟨"违反国家税收征管法律法规或者财务制度的，", "有关部门", .assigned, "处理"⟩
theorem rule_aa89eb196cb2_40 (e : Evidence) :
    review check_aa89eb196cb2_40 e = .confirmed ↔ verified check_aa89eb196cb2_40 e :=
  verified_iff check_aa89eb196cb2_40 e
example : tests check_aa89eb196cb2_40 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第四十三条（节选）　逾期仍达不到规定条件的，责令关闭，由发证机关依法吊销畜禽屠宰证书。
依法办理主体核对
-/
def check_4345d502c9a6_43 : Rule := ⟨"逾期仍达不到规定条件的，责令关闭，", "发证机关", .assigned, "吊销畜禽屠宰证书"⟩
theorem rule_4345d502c9a6_43 (e : Evidence) :
    review check_4345d502c9a6_43 e = .confirmed ↔ verified check_4345d502c9a6_43 e :=
  verified_iff check_4345d502c9a6_43 e
example : tests check_4345d502c9a6_43 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二十三条（节选）　国家所有和集体所有的芦苇资源由取得使用权的单位依法经营管护。
依法办理主体核对
-/
def check_2aea0b61f66b_23 : Rule := ⟨"国家所有和集体所有的芦苇资源", "取得使用权的单位", .assigned, "经营管护"⟩
theorem rule_2aea0b61f66b_23 (e : Evidence) :
    review check_2aea0b61f66b_23 e = .confirmed ↔ verified check_2aea0b61f66b_23 e :=
  verified_iff check_2aea0b61f66b_23 e
example : tests check_2aea0b61f66b_23 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
