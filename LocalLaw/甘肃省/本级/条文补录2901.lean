import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十一条（节选）　乡镇人民代表大会代表五人以上联名，可以向乡镇人民代表大会提出属于乡镇人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_1c91a4cc3275_21 : Rule := ⟨"乡镇人民代表大会代表五人以上联名，", .permission, none, "乡镇人民代表大会", "提出", "属于乡镇人民代表大会职权范围内的议案"⟩
theorem rule_1c91a4cc3275_21 (e : Evidence) (c : Claim) :
    review check_1c91a4cc3275_21 e c = .matched ↔ matchesRule check_1c91a4cc3275_21 e c :=
  matches_iff check_1c91a4cc3275_21 e c
example : tests check_1c91a4cc3275_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第五十七条（节选）　代表在乡镇人民代表大会闭会期间可以向乡镇人民代表大会主席团提出对各方面工作的建议、批评和意见。
可选程序对象核对
-/
def check_1c91a4cc3275_57 : Rule := ⟨"代表在乡镇人民代表大会闭会期间", .permission, none, "乡镇人民代表大会主席团", "提出", "对各方面工作的建议、批评和意见"⟩
theorem rule_1c91a4cc3275_57 (e : Evidence) (c : Claim) :
    review check_1c91a4cc3275_57 e c = .matched ↔ matchesRule check_1c91a4cc3275_57 e c :=
  matches_iff check_1c91a4cc3275_57 e c
example : tests check_1c91a4cc3275_57 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第十四条（节选）　在省人民代表大会闭会期间，省长、副省长、省人大常委会和专门委员会组成人员、省监察委员会主任、省高级人民法院院长、省人民检察院检察长可以向省人大常委会提出辞职的请求，
可选程序对象核对
-/
def check_ca15c11ff6fa_14 : Rule := ⟨"在省人民代表大会闭会期间，省长、副省长、省人大常委会和专门委员会组成人员、省监察委员会主任、省高级人民法院院长、省人民检察院检察长", .permission, none, "省人大常委会", "提出", "辞职的请求"⟩
theorem rule_ca15c11ff6fa_14 (e : Evidence) (c : Claim) :
    review check_ca15c11ff6fa_14 e c = .matched ↔ matchesRule check_ca15c11ff6fa_14 e c :=
  matches_iff check_ca15c11ff6fa_14 e c
example : tests check_ca15c11ff6fa_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第十五条（节选）　会议秘书处应当向主席团报告代表出席会议的情况和缺席的原因。
义务接收对象核对
-/
def check_12b985e4e692_15 : Rule := ⟨"会议秘书处", .obligation, none, "主席团", "报告", "代表出席会议的情况和缺席的原因"⟩
theorem rule_12b985e4e692_15 (e : Evidence) (c : Claim) :
    review check_12b985e4e692_15 e c = .matched ↔ matchesRule check_12b985e4e692_15 e c :=
  matches_iff check_12b985e4e692_15 e c
example : tests check_12b985e4e692_15 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十四条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_12b985e4e692_24 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_12b985e4e692_24 (e : Evidence) (c : Claim) :
    review check_12b985e4e692_24 e c = .matched ↔ matchesRule check_12b985e4e692_24 e c :=
  matches_iff check_12b985e4e692_24 e c
example : tests check_12b985e4e692_24 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三十一条（节选）　省人民代表大会每年举行会议时，省人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_12b985e4e692_31 : Rule := ⟨"省人民代表大会每年举行会议时，省人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_12b985e4e692_31 (e : Evidence) (c : Claim) :
    review check_12b985e4e692_31 e c = .matched ↔ matchesRule check_12b985e4e692_31 e c :=
  matches_iff check_12b985e4e692_31 e c
example : tests check_12b985e4e692_31 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第二十六条（节选）　消费者可以向有关行政部门举报投诉，
可选程序对象核对
-/
def check_15dd48d27e6a_26 : Rule := ⟨"消费者", .permission, none, "有关行政部门", "举报", "投诉"⟩
theorem rule_15dd48d27e6a_26 (e : Evidence) (c : Claim) :
    review check_15dd48d27e6a_26 e c = .matched ↔ matchesRule check_15dd48d27e6a_26 e c :=
  matches_iff check_15dd48d27e6a_26 e c
example : tests check_15dd48d27e6a_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第十二条（节选）　妇女联合会及其团体会员，可以向国家机关、群团组织、企业事业单位推荐女干部。
可选程序对象核对
-/
def check_572ccde5d809_12 : Rule := ⟨"妇女联合会及其团体会员，", .permission, none, "国家机关、群团组织、企业事业单位", "推荐", "女干部"⟩
theorem rule_572ccde5d809_12 (e : Evidence) (c : Claim) :
    review check_572ccde5d809_12 e c = .matched ↔ matchesRule check_572ccde5d809_12 e c :=
  matches_iff check_572ccde5d809_12 e c
example : tests check_572ccde5d809_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第九条（节选）　宗教团体的成立、变更、注销，应当向作为其业务主管单位的宗教事务部门提出申请，
义务接收对象核对
-/
def check_4bc68c1b298e_9 : Rule := ⟨"宗教团体的成立、变更、注销，", .obligation, none, "作为其业务主管单位的宗教事务部门", "提出", "申请"⟩
theorem rule_4bc68c1b298e_9 (e : Evidence) (c : Claim) :
    review check_4bc68c1b298e_9 e c = .matched ↔ matchesRule check_4bc68c1b298e_9 e c :=
  matches_iff check_4bc68c1b298e_9 e c
example : tests check_4bc68c1b298e_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第七十六条（节选）　县级以上人民政府、监察委员会、人民法院和人民检察院，可以向本级人民代表大会常务委员会提出对监督法第六十条所列国家机关工作人员的撤职案。
可选程序对象核对
-/
def check_e774851a4655_76 : Rule := ⟨"县级以上人民政府、监察委员会、人民法院和人民检察院，", .permission, none, "本级人民代表大会常务委员会", "提出", "对监督法第六十条所列国家机关工作人员的撤职案"⟩
theorem rule_e774851a4655_76 (e : Evidence) (c : Claim) :
    review check_e774851a4655_76 e c = .matched ↔ matchesRule check_e774851a4655_76 e c :=
  matches_iff check_e774851a4655_76 e c
example : tests check_e774851a4655_76 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第二十七条（节选）　宾馆饭店开办视频点播业务，应当向所在地的县级以上广播电视行政部门提出申请，
义务接收对象核对
-/
def check_f2d1f22e0c42_27 : Rule := ⟨"宾馆饭店开办视频点播业务，", .obligation, none, "所在地的县级以上广播电视行政部门", "提出", "申请"⟩
theorem rule_f2d1f22e0c42_27 (e : Evidence) (c : Claim) :
    review check_f2d1f22e0c42_27 e c = .matched ↔ matchesRule check_f2d1f22e0c42_27 e c :=
  matches_iff check_f2d1f22e0c42_27 e c
example : tests check_f2d1f22e0c42_27 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第三十八条（节选）　被特许人应当向消费者公示商业特许经营合同中明确的消费者权益保护和赔偿责任的承担等内容。
义务接收对象核对
-/
def check_f0d85173c229_38 : Rule := ⟨"被特许人", .obligation, none, "消费者", "公示", "商业特许经营合同中明确的消费者权益保护和赔偿责任的承担等内容"⟩
theorem rule_f0d85173c229_38 (e : Evidence) (c : Claim) :
    review check_f0d85173c229_38 e c = .matched ↔ matchesRule check_f0d85173c229_38 e c :=
  matches_iff check_f0d85173c229_38 e c
example : tests check_f0d85173c229_38 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第九条（节选）　对浪费水资源、破坏水生态环境的行为，任何单位和个人有权向有关部门举报，
权利行使对象核对
-/
def check_6a8723e49c97_9 : Rule := ⟨"对浪费水资源、破坏水生态环境的行为，任何单位和个人", .right, none, "有关部门", "举报", ""⟩
theorem rule_6a8723e49c97_9 (e : Evidence) (c : Claim) :
    review check_6a8723e49c97_9 e c = .matched ↔ matchesRule check_6a8723e49c97_9 e c :=
  matches_iff check_6a8723e49c97_9 e c
example : tests check_6a8723e49c97_9 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
