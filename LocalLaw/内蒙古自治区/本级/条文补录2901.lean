import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五十一条（节选）　报请批准地方性法规、自治条例和单行条例时，报请机关应当向常务委员会提交报请批准该地方性法规、自治条例和单行条例的书面报告，
义务接收对象核对
-/
def check_da16ed88b4cb_51 : Rule := ⟨"报请批准地方性法规、自治条例和单行条例时，报请机关", .obligation, none, "常务委员会", "提交", "报请批准该地方性法规、自治条例和单行条例的书面报告"⟩
theorem rule_da16ed88b4cb_51 (e : Evidence) (c : Claim) :
    review check_da16ed88b4cb_51 e c = .matched ↔ matchesRule check_da16ed88b4cb_51 e c :=
  matches_iff check_da16ed88b4cb_51 e c
example : tests check_da16ed88b4cb_51 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第六十六条（节选）　自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院、自治区人民代表大会专门委员会，可以向常务委员会提出地方性法规、自治条例和单行条例解释要求。
可选程序对象核对
-/
def check_da16ed88b4cb_66 : Rule := ⟨"自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院、自治区人民代表大会专门委员会，", .permission, none, "常务委员会", "提出", "地方性法规、自治条例和单行条例解释要求"⟩
theorem rule_da16ed88b4cb_66 (e : Evidence) (c : Claim) :
    review check_da16ed88b4cb_66 e c = .matched ↔ matchesRule check_da16ed88b4cb_66 e c :=
  matches_iff check_da16ed88b4cb_66 e c
example : tests check_da16ed88b4cb_66 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十一条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会提出对自治区人民政府及所属各委、厅、局和自治区监察委员会、高级人民法院、人民检察院的质询案。
可选程序对象核对
-/
def check_b034799a37f9_31 : Rule := ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "对自治区人民政府及所属各委、厅、局和自治区监察委员会、高级人民法院、人民检察院的质询案"⟩
theorem rule_b034799a37f9_31 (e : Evidence) (c : Claim) :
    review check_b034799a37f9_31 e c = .matched ↔ matchesRule check_b034799a37f9_31 e c :=
  matches_iff check_b034799a37f9_31 e c
example : tests check_b034799a37f9_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三十条（节选）　自治区人民代表大会举行会议的时候，主席团、自治区人民代表大会常务委员会、自治区人民代表大会各专门委员会、自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院，可以向自治区人民代表大会提出属于自治区人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_f3c0ede61e6b_30 : Rule := ⟨"自治区人民代表大会举行会议的时候，主席团、自治区人民代表大会常务委员会、自治区人民代表大会各专门委员会、自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院，", .permission, none, "自治区人民代表大会", "提出", "属于自治区人民代表大会职权范围内的议案"⟩
theorem rule_f3c0ede61e6b_30 (e : Evidence) (c : Claim) :
    review check_f3c0ede61e6b_30 e c = .matched ↔ matchesRule check_f3c0ede61e6b_30 e c :=
  matches_iff check_f3c0ede61e6b_30 e c
example : tests check_f3c0ede61e6b_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十一条（节选）　自治区人民代表大会每年举行会议的时候，自治区人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_f3c0ede61e6b_41 : Rule := ⟨"自治区人民代表大会每年举行会议的时候，自治区人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_f3c0ede61e6b_41 (e : Evidence) (c : Claim) :
    review check_f3c0ede61e6b_41 e c = .matched ↔ matchesRule check_f3c0ede61e6b_41 e c :=
  matches_iff check_f3c0ede61e6b_41 e c
example : tests check_f3c0ede61e6b_41 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第二十九条（节选）　旗县级以上地方工会和产业工会依法维护职工合法权益，对企业平等协商签订、履行集体合同进行监督，对发现的问题可以向旗县级以上人民政府人力资源社会保障行政部门提出处理建议。
可选程序对象核对
-/
def check_71cb23cbecdd_29 : Rule := ⟨"旗县级以上地方工会和产业工会依法维护职工合法权益，对企业平等协商签订、履行集体合同进行监督，对发现的问题", .permission, none, "旗县级以上人民政府人力资源社会保障行政部门", "提出", "处理建议"⟩
theorem rule_71cb23cbecdd_29 (e : Evidence) (c : Claim) :
    review check_71cb23cbecdd_29 e c = .matched ↔ matchesRule check_71cb23cbecdd_29 e c :=
  matches_iff check_71cb23cbecdd_29 e c
example : tests check_71cb23cbecdd_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十七条（节选）　妇女联合会及其团体会员，可以向国家机关、群团组织、企业事业单位推荐女干部。
可选程序对象核对
-/
def check_f4b089e6a679_17 : Rule := ⟨"妇女联合会及其团体会员，", .permission, none, "国家机关、群团组织、企业事业单位", "推荐", "女干部"⟩
theorem rule_f4b089e6a679_17 (e : Evidence) (c : Claim) :
    review check_f4b089e6a679_17 e c = .matched ↔ matchesRule check_f4b089e6a679_17 e c :=
  matches_iff check_f4b089e6a679_17 e c
example : tests check_f4b089e6a679_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十一条（节选）　常务委员会主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，
可选程序对象核对
-/
def check_af4a7468d5b3_31 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_af4a7468d5b3_31 (e : Evidence) (c : Claim) :
    review check_af4a7468d5b3_31 e c = .matched ↔ matchesRule check_af4a7468d5b3_31 e c :=
  matches_iff check_af4a7468d5b3_31 e c
example : tests check_af4a7468d5b3_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第二十一条（节选）　旗县级人民代表大会举行会议的时候，主席团、人民代表大会常务委员会、各专门委员会、人民政府、监察委员会、人民法院、人民检察院，可以向人民代表大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_b0bcb7d13d80_21 : Rule := ⟨"旗县级人民代表大会举行会议的时候，主席团、人民代表大会常务委员会、各专门委员会、人民政府、监察委员会、人民法院、人民检察院，", .permission, none, "人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_b0bcb7d13d80_21 (e : Evidence) (c : Claim) :
    review check_b0bcb7d13d80_21 e c = .matched ↔ matchesRule check_b0bcb7d13d80_21 e c :=
  matches_iff check_b0bcb7d13d80_21 e c
example : tests check_b0bcb7d13d80_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第三十条（节选）　人民代表大会举行会议的时候，本级人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_b0bcb7d13d80_30 : Rule := ⟨"人民代表大会举行会议的时候，本级人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_b0bcb7d13d80_30 (e : Evidence) (c : Claim) :
    review check_b0bcb7d13d80_30 e c = .matched ↔ matchesRule check_b0bcb7d13d80_30 e c :=
  matches_iff check_b0bcb7d13d80_30 e c
example : tests check_b0bcb7d13d80_30 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十四条（节选）　各代表团审议议案和有关报告的时候，代表可以向有关国家机关提出询问，
可选程序对象核对
-/
def check_b0bcb7d13d80_44 : Rule := ⟨"各代表团审议议案和有关报告的时候，代表", .permission, none, "有关国家机关", "提出", "询问"⟩
theorem rule_b0bcb7d13d80_44 (e : Evidence) (c : Claim) :
    review check_b0bcb7d13d80_44 e c = .matched ↔ matchesRule check_b0bcb7d13d80_44 e c :=
  matches_iff check_b0bcb7d13d80_44 e c
example : tests check_b0bcb7d13d80_44 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第二十五条（节选）　供水、供电、供热、供气、排水与污水处理、通信、邮政等公用事业单位，应当向民营经济组织提供安全、快捷、稳定和价格透明的服务。
义务接收对象核对
-/
def check_0905180b55ea_25 : Rule := ⟨"供水、供电、供热、供气、排水与污水处理、通信、邮政等公用事业单位，", .obligation, none, "民营经济组织", "提供", "安全、快捷、稳定和价格透明的服务"⟩
theorem rule_0905180b55ea_25 (e : Evidence) (c : Claim) :
    review check_0905180b55ea_25 e c = .matched ↔ matchesRule check_0905180b55ea_25 e c :=
  matches_iff check_0905180b55ea_25 e c
example : tests check_0905180b55ea_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十九条（节选）　各级气象主管机构所属气象台站应当向同级人民政府和有关部门提供气候趋势预测、气象情报、农牧业产量预报，
义务接收对象核对
-/
def check_eb56db333575_19 : Rule := ⟨"各级气象主管机构所属气象台站", .obligation, none, "同级人民政府和有关部门", "提供", "气候趋势预测、气象情报、农牧业产量预报"⟩
theorem rule_eb56db333575_19 (e : Evidence) (c : Claim) :
    review check_eb56db333575_19 e c = .matched ↔ matchesRule check_eb56db333575_19 e c :=
  matches_iff check_eb56db333575_19 e c
example : tests check_eb56db333575_19 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十三条（节选）　苏木、乡、民族乡、镇人民代表大会举行会议的时候，主席团、本级人民政府可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_5f6b287f57d4_13 : Rule := ⟨"苏木、乡、民族乡、镇人民代表大会举行会议的时候，主席团、本级人民政府", .permission, none, "本级人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_5f6b287f57d4_13 (e : Evidence) (c : Claim) :
    review check_5f6b287f57d4_13 e c = .matched ↔ matchesRule check_5f6b287f57d4_13 e c :=
  matches_iff check_5f6b287f57d4_13 e c
example : tests check_5f6b287f57d4_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十六条（节选）　苏木、乡、民族乡、镇人民代表大会审议议案和各项报告的时候，代表可以向本级人民政府和有关部门提出询问，
可选程序对象核对
-/
def check_5f6b287f57d4_16 : Rule := ⟨"苏木、乡、民族乡、镇人民代表大会审议议案和各项报告的时候，代表", .permission, none, "本级人民政府和有关部门", "提出", "询问"⟩
theorem rule_5f6b287f57d4_16 (e : Evidence) (c : Claim) :
    review check_5f6b287f57d4_16 e c = .matched ↔ matchesRule check_5f6b287f57d4_16 e c :=
  matches_iff check_5f6b287f57d4_16 e c
example : tests check_5f6b287f57d4_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
