import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第十七条（节选）　乡镇人民代表大会举行会议的时候，主席团、乡镇人民政府可以向大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_3763467d367c_17 : Rule := ⟨"乡镇人民代表大会举行会议的时候，主席团、乡镇人民政府", .permission, none, "大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_3763467d367c_17 (e : Evidence) (c : Claim) :
    review check_3763467d367c_17 e c = .matched ↔ matchesRule check_3763467d367c_17 e c :=
  matches_iff check_3763467d367c_17 e c
example : tests check_3763467d367c_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二条（节选）　在省人民代表大会会议期间和闭会期间，代表可以书面向省人民代表大会及其常务委员会提出对各方面工作的建议、批评和意见，
可选程序对象核对
-/
def check_a51730f02f87_2 : Rule := ⟨"在省人民代表大会会议期间和闭会期间，代表", .permission, some "书面", "省人民代表大会及其常务委员会", "提出", "对各方面工作的建议、批评和意见"⟩
theorem rule_a51730f02f87_2 (e : Evidence) (c : Claim) :
    review check_a51730f02f87_2 e c = .matched ↔ matchesRule check_a51730f02f87_2 e c :=
  matches_iff check_a51730f02f87_2 e c
example : tests check_a51730f02f87_2 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第九条（节选）　依照本规定应当向省人大常委会提出报告的重大事项，
义务接收对象核对
-/
def check_20dd169fba70_9 : Rule := ⟨"依照本规定", .obligation, none, "省人大常委会", "提出", "报告的重大事项"⟩
theorem rule_20dd169fba70_9 (e : Evidence) (c : Claim) :
    review check_20dd169fba70_9 e c = .matched ↔ matchesRule check_20dd169fba70_9 e c :=
  matches_iff check_20dd169fba70_9 e c
example : tests check_20dd169fba70_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第十六条（节选）　主任会议、省人民政府、各专门委员会以及常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案。
可选程序对象核对
-/
def check_03894ebd38e9_16 : Rule := ⟨"主任会议、省人民政府、各专门委员会以及常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_03894ebd38e9_16 (e : Evidence) (c : Claim) :
    review check_03894ebd38e9_16 e c = .matched ↔ matchesRule check_03894ebd38e9_16 e c :=
  matches_iff check_03894ebd38e9_16 e c
example : tests check_03894ebd38e9_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二十七条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_0b5ffb63b6d9_27 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_0b5ffb63b6d9_27 (e : Evidence) (c : Claim) :
    review check_0b5ffb63b6d9_27 e c = .matched ↔ matchesRule check_0b5ffb63b6d9_27 e c :=
  matches_iff check_0b5ffb63b6d9_27 e c
example : tests check_0b5ffb63b6d9_27 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十三条（节选）　省人民代表大会每年举行会议的时候，省人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_0b5ffb63b6d9_33 : Rule := ⟨"省人民代表大会每年举行会议的时候，省人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_0b5ffb63b6d9_33 (e : Evidence) (c : Claim) :
    review check_0b5ffb63b6d9_33 e c = .matched ↔ matchesRule check_0b5ffb63b6d9_33 e c :=
  matches_iff check_0b5ffb63b6d9_33 e c
example : tests check_0b5ffb63b6d9_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第四十二条（节选）　对侵害职工民主权利的单位和个人，职工可以向本单位反映；
可选程序对象核对
-/
def check_3d9a3046d31d_42 : Rule := ⟨"对侵害职工民主权利的单位和个人，职工", .permission, none, "本单位", "反映", ""⟩
theorem rule_3d9a3046d31d_42 (e : Evidence) (c : Claim) :
    review check_3d9a3046d31d_42 e c = .matched ↔ matchesRule check_3d9a3046d31d_42 e c :=
  matches_iff check_3d9a3046d31d_42 e c
example : tests check_3d9a3046d31d_42 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第十九条（节选）　省人民代表大会举行会议的时候，主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_f96c7ddec92d_19 : Rule := ⟨"省人民代表大会举行会议的时候，主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_f96c7ddec92d_19 (e : Evidence) (c : Claim) :
    review check_f96c7ddec92d_19 e c = .matched ↔ matchesRule check_f96c7ddec92d_19 e c :=
  matches_iff check_f96c7ddec92d_19 e c
example : tests check_f96c7ddec92d_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第二十五条（节选）　受害妇女有权向单位和有关机关投诉。
权利行使对象核对
-/
def check_ca28d14acef3_25 : Rule := ⟨"受害妇女", .right, none, "单位和有关机关", "投诉", ""⟩
theorem rule_ca28d14acef3_25 (e : Evidence) (c : Claim) :
    review check_ca28d14acef3_25 e c = .matched ↔ matchesRule check_ca28d14acef3_25 e c :=
  matches_iff check_ca28d14acef3_25 e c
example : tests check_ca28d14acef3_25 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第三十条（节选）　也可以向人民法院提起诉讼。
可选程序对象核对
-/
def check_78e0ec4873ab_30 : Rule := ⟨"也", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_78e0ec4873ab_30 (e : Evidence) (c : Claim) :
    review check_78e0ec4873ab_30 e c = .matched ↔ matchesRule check_78e0ec4873ab_30 e c :=
  matches_iff check_78e0ec4873ab_30 e c
example : tests check_78e0ec4873ab_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十九条（节选）　人大常委会、人民政府、人民法院、人民检察院、社会团体、企业事业单位及其他组织、公民认为本办法第二十八条所列的规范性文件，同上位法相抵触的，可以书面向有备案审查权的人大常委会提出审查建议，
可选程序对象核对
-/
def check_2bb9efee1002_29 : Rule := ⟨"人大常委会、人民政府、人民法院、人民检察院、社会团体、企业事业单位及其他组织、公民认为本办法第二十八条所列的规范性文件，同上位法相抵触的，", .permission, some "书面", "有备案审查权的人大常委会", "提出", "审查建议"⟩
theorem rule_2bb9efee1002_29 (e : Evidence) (c : Claim) :
    review check_2bb9efee1002_29 e c = .matched ↔ matchesRule check_2bb9efee1002_29 e c :=
  matches_iff check_2bb9efee1002_29 e c
example : tests check_2bb9efee1002_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第二十一条（节选）　探矿权人在进行主要矿种勘查时，对矿区内具有工业价值的共生、伴生矿产进行综合勘查、综合评价的，应当向省人民政府自然资源主管部门提出申请，
义务接收对象核对
-/
def check_06c0be1e6aae_21 : Rule := ⟨"探矿权人在进行主要矿种勘查时，对矿区内具有工业价值的共生、伴生矿产进行综合勘查、综合评价的，", .obligation, none, "省人民政府自然资源主管部门", "提出", "申请"⟩
theorem rule_06c0be1e6aae_21 (e : Evidence) (c : Claim) :
    review check_06c0be1e6aae_21 e c = .matched ↔ matchesRule check_06c0be1e6aae_21 e c :=
  matches_iff check_06c0be1e6aae_21 e c
example : tests check_06c0be1e6aae_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第四十四条（节选）　对具有工业价值的共生、伴生矿产资源，需进行综合利用的，采矿权人应当向颁发采矿许可证的自然资源主管部门提出申请，
义务接收对象核对
-/
def check_06c0be1e6aae_44 : Rule := ⟨"对具有工业价值的共生、伴生矿产资源，需进行综合利用的，采矿权人", .obligation, none, "颁发采矿许可证的自然资源主管部门", "提出", "申请"⟩
theorem rule_06c0be1e6aae_44 (e : Evidence) (c : Claim) :
    review check_06c0be1e6aae_44 e c = .matched ↔ matchesRule check_06c0be1e6aae_44 e c :=
  matches_iff check_06c0be1e6aae_44 e c
example : tests check_06c0be1e6aae_44 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
