import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第七条（节选）　市、县（区）人民政府及其文体旅游主管部门、新闻媒体、群团组织应当加强对乡村旅游的宣传推介。
加强工作
-/
def check_63da0db82e1a_7 : Rule := ⟨"市、县（区）人民政府及其文体旅游主管部门、新闻媒体、群团组织", .strengthen, "对乡村旅游的宣传推介"⟩
theorem rule_63da0db82e1a_7 (e : Evidence) :
    review check_63da0db82e1a_7 e = .missing ↔ gap check_63da0db82e1a_7 e :=
  gap_iff check_63da0db82e1a_7 e
example : tests check_63da0db82e1a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第四条（节选）　市、县（区）人民政府应当加强对地质灾害预防和治理工作的领导，
加强工作
-/
def check_90613f378254_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对地质灾害预防和治理工作的领导"⟩
theorem rule_90613f378254_4 (e : Evidence) :
    review check_90613f378254_4 e = .missing ↔ gap check_90613f378254_4 e :=
  gap_iff check_90613f378254_4 e
example : tests check_90613f378254_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第六条（节选）　各级各类学校应当加强对城市管理法律法规的宣传教育工作。
加强工作
-/
def check_acc75c4018f7_6 : Rule := ⟨"各级各类学校", .strengthen, "对城市管理法律法规的宣传教育工作"⟩
theorem rule_acc75c4018f7_6 (e : Evidence) :
    review check_acc75c4018f7_6 e = .missing ↔ gap check_acc75c4018f7_6 e :=
  gap_iff check_acc75c4018f7_6 e
example : tests check_acc75c4018f7_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第四十七条（节选）　市、县（区）人大常委会应当加强对基层社会治理工作的监督，
加强工作
-/
def check_f0e6ee2ddbb1_47 : Rule := ⟨"市、县（区）人大常委会", .strengthen, "对基层社会治理工作的监督"⟩
theorem rule_f0e6ee2ddbb1_47 (e : Evidence) :
    review check_f0e6ee2ddbb1_47 e = .missing ↔ gap check_f0e6ee2ddbb1_47 e :=
  gap_iff check_f0e6ee2ddbb1_47 e
example : tests check_f0e6ee2ddbb1_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第二十三条（节选）　公安、交通运输等部门应当加强对交通事故多发地段和存在交通安全隐患路段的排查整治，
加强工作
-/
def check_f044ec505346_23 : Rule := ⟨"公安、交通运输等部门", .strengthen, "对交通事故多发地段和存在交通安全隐患路段的排查整治"⟩
theorem rule_f044ec505346_23 (e : Evidence) :
    review check_f044ec505346_23 e = .missing ↔ gap check_f044ec505346_23 e :=
  gap_iff check_f044ec505346_23 e
example : tests check_f044ec505346_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第二十五条（节选）　公安、交通运输、邮政管理等部门应当加强对邮政、快递企业落实寄件人身份核查、物件安全检查等工作的监督检查。
加强工作
-/
def check_f044ec505346_25 : Rule := ⟨"公安、交通运输、邮政管理等部门", .strengthen, "对邮政、快递企业落实寄件人身份核查、物件安全检查等工作的监督检查"⟩
theorem rule_f044ec505346_25 (e : Evidence) :
    review check_f044ec505346_25 e = .missing ↔ gap check_f044ec505346_25 e :=
  gap_iff check_f044ec505346_25 e
example : tests check_f044ec505346_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第十七条（节选）　各级人民政府相关部门应当加强对婚姻中介机构的管理，
加强工作
-/
def check_80f7b6d93112_17 : Rule := ⟨"各级人民政府相关部门", .strengthen, "对婚姻中介机构的管理"⟩
theorem rule_80f7b6d93112_17 (e : Evidence) :
    review check_80f7b6d93112_17 e = .missing ↔ gap check_80f7b6d93112_17 e :=
  gap_iff check_80f7b6d93112_17 e
example : tests check_80f7b6d93112_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第六条（节选）　市、区人民政府及相关部门应当组织开展生态文明、绿色发展的宣传教育活动，
组织开展活动
-/
def check_bb8826a2bb84_6 : Rule := ⟨"市、区人民政府及相关部门", .organizeConduct, "生态文明、绿色发展的宣传教育活动"⟩
theorem rule_bb8826a2bb84_6 (e : Evidence) :
    review check_bb8826a2bb84_6 e = .missing ↔ gap check_bb8826a2bb84_6 e :=
  gap_iff check_bb8826a2bb84_6 e
example : tests check_bb8826a2bb84_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十七条（节选）　市、区人民政府应当加强城市绿化工作。
加强工作
-/
def check_bb8826a2bb84_17 : Rule := ⟨"市、区人民政府", .strengthen, "城市绿化工作"⟩
theorem rule_bb8826a2bb84_17 (e : Evidence) :
    review check_bb8826a2bb84_17 e = .missing ↔ gap check_bb8826a2bb84_17 e :=
  gap_iff check_bb8826a2bb84_17 e
example : tests check_bb8826a2bb84_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十三条（节选）　市、区人民政府应当加强饮用水水源地管理保护，
加强工作
-/
def check_bb8826a2bb84_33 : Rule := ⟨"市、区人民政府", .strengthen, "饮用水水源地管理保护"⟩
theorem rule_bb8826a2bb84_33 (e : Evidence) :
    review check_bb8826a2bb84_33 e = .missing ↔ gap check_bb8826a2bb84_33 e :=
  gap_iff check_bb8826a2bb84_33 e
example : tests check_bb8826a2bb84_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十六条（节选）　市、区人民政府应当加强对市民垃圾分类意识的培养，
加强工作
-/
def check_bb8826a2bb84_36 : Rule := ⟨"市、区人民政府", .strengthen, "对市民垃圾分类意识的培养"⟩
theorem rule_bb8826a2bb84_36 (e : Evidence) :
    review check_bb8826a2bb84_36 e = .missing ↔ gap check_bb8826a2bb84_36 e :=
  gap_iff check_bb8826a2bb84_36 e
example : tests check_bb8826a2bb84_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三十八条（节选）　机关企业事业单位、社会团体和基层组织应当开展绿色生活相关教育培训和志愿服务行动。
开展活动
-/
def check_bb8826a2bb84_38 : Rule := ⟨"机关企业事业单位、社会团体和基层组织", .conduct, "绿色生活相关教育培训和志愿服务行动"⟩
theorem rule_bb8826a2bb84_38 (e : Evidence) :
    review check_bb8826a2bb84_38 e = .missing ↔ gap check_bb8826a2bb84_38 e :=
  gap_iff check_bb8826a2bb84_38 e
example : tests check_bb8826a2bb84_38 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第七条（节选）　市、县（区）、乡（镇）人民政府应当组织开展美丽乡村建设宣传活动，
组织开展活动
-/
def check_8935f8495fab_7 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .organizeConduct, "美丽乡村建设宣传活动"⟩
theorem rule_8935f8495fab_7 (e : Evidence) :
    review check_8935f8495fab_7 e = .missing ↔ gap check_8935f8495fab_7 e :=
  gap_iff check_8935f8495fab_7 e
example : tests check_8935f8495fab_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十九条（节选）　市、县（区）、乡（镇）人民政府应当开展村民就业技能培训，
开展活动
-/
def check_8935f8495fab_39 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .conduct, "村民就业技能培训"⟩
theorem rule_8935f8495fab_39 (e : Evidence) :
    review check_8935f8495fab_39 e = .missing ↔ gap check_8935f8495fab_39 e :=
  gap_iff check_8935f8495fab_39 e
example : tests check_8935f8495fab_39 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第四十一条（节选）　县（区）、乡（镇）人民政府应当加强农村的基本公共服务建设，
加强工作
-/
def check_8935f8495fab_41 : Rule := ⟨"县（区）、乡（镇）人民政府", .strengthen, "农村的基本公共服务建设"⟩
theorem rule_8935f8495fab_41 (e : Evidence) :
    review check_8935f8495fab_41 e = .missing ↔ gap check_8935f8495fab_41 e :=
  gap_iff check_8935f8495fab_41 e
example : tests check_8935f8495fab_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
