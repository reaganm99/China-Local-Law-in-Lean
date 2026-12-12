import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十七条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_b84ce2eb02a2_27 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_b84ce2eb02a2_27 (e : Evidence) (c : Claim) :
    review check_b84ce2eb02a2_27 e c = .matched ↔ matchesRule check_b84ce2eb02a2_27 e c :=
  matches_iff check_b84ce2eb02a2_27 e c
example : tests check_b84ce2eb02a2_27 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十四条（节选）　根据需要，提出工作报告的机关应当向会议提供相关资料。
义务接收对象核对
-/
def check_b84ce2eb02a2_34 : Rule := ⟨"根据需要，提出工作报告的机关", .obligation, none, "会议", "提供", "相关资料"⟩
theorem rule_b84ce2eb02a2_34 (e : Evidence) (c : Claim) :
    review check_b84ce2eb02a2_34 e c = .matched ↔ matchesRule check_b84ce2eb02a2_34 e c :=
  matches_iff check_b84ce2eb02a2_34 e c
example : tests check_b84ce2eb02a2_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十一条（节选）　各代表团审议议案和有关报告的时候，代表可以向有关国家机关提出询问；
可选程序对象核对
-/
def check_b84ce2eb02a2_51 : Rule := ⟨"各代表团审议议案和有关报告的时候，代表", .permission, none, "有关国家机关", "提出", "询问"⟩
theorem rule_b84ce2eb02a2_51 (e : Evidence) (c : Claim) :
    review check_b84ce2eb02a2_51 e c = .matched ↔ matchesRule check_b84ce2eb02a2_51 e c :=
  matches_iff check_b84ce2eb02a2_51 e c
example : tests check_b84ce2eb02a2_51 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第二十四条（节选）　对排放大气污染物损害社会公共利益的行为，符合法律规定的社会组织可以向人民法院提起环境公益诉讼。
可选程序对象核对
-/
def check_938f4dc14bcd_24 : Rule := ⟨"对排放大气污染物损害社会公共利益的行为，符合法律规定的社会组织", .permission, none, "人民法院", "提起", "环境公益诉讼"⟩
theorem rule_938f4dc14bcd_24 (e : Evidence) (c : Claim) :
    review check_938f4dc14bcd_24 e c = .matched ↔ matchesRule check_938f4dc14bcd_24 e c :=
  matches_iff check_938f4dc14bcd_24 e c
example : tests check_938f4dc14bcd_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第十一条（节选）　宗教团体的成立、变更和注销，应当向宗教事务部门提出申请，
义务接收对象核对
-/
def check_f3c20823b84a_11 : Rule := ⟨"宗教团体的成立、变更和注销，", .obligation, none, "宗教事务部门", "提出", "申请"⟩
theorem rule_f3c20823b84a_11 (e : Evidence) (c : Claim) :
    review check_f3c20823b84a_11 e c = .matched ↔ matchesRule check_f3c20823b84a_11 e c :=
  matches_iff check_f3c20823b84a_11 e c
example : tests check_f3c20823b84a_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十条（节选）　本省县级以上地方各级人民政府、人民法院、人民检察院，可以向本级人民代表大会常务委员会提出对本办法第四十九条所列国家机关工作人员的撤职案，
可选程序对象核对
-/
def check_29cdf146ee94_50 : Rule := ⟨"本省县级以上地方各级人民政府、人民法院、人民检察院，", .permission, none, "本级人民代表大会常务委员会", "提出", "对本办法第四十九条所列国家机关工作人员的撤职案"⟩
theorem rule_29cdf146ee94_50 (e : Evidence) (c : Claim) :
    review check_29cdf146ee94_50 e c = .matched ↔ matchesRule check_29cdf146ee94_50 e c :=
  matches_iff check_29cdf146ee94_50 e c
example : tests check_29cdf146ee94_50 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第二十二条（节选）　非国有不可移动文物有损毁危险，所有人不具备修缮、保养能力的，可以向当地人民政府申请帮助修缮、保养，
可选程序对象核对
-/
def check_b050fcd417b2_22 : Rule := ⟨"非国有不可移动文物有损毁危险，所有人不具备修缮、保养能力的，", .permission, none, "当地人民政府", "申请", "帮助修缮、保养"⟩
theorem rule_b050fcd417b2_22 (e : Evidence) (c : Claim) :
    review check_b050fcd417b2_22 e c = .matched ↔ matchesRule check_b050fcd417b2_22 e c :=
  matches_iff check_b050fcd417b2_22 e c
example : tests check_b050fcd417b2_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第二十五条（节选）　监督检查发现行政许可事项清单依法调整后，其配套的行政规范性文件未及时进行清理的，应当向该行政规范性文件的制定机关提出清理意见，
义务接收对象核对
-/
def check_3b67ee5ada2f_25 : Rule := ⟨"监督检查发现行政许可事项清单依法调整后，其配套的行政规范性文件未及时进行清理的，", .obligation, none, "该行政规范性文件的制定机关", "提出", "清理意见"⟩
theorem rule_3b67ee5ada2f_25 (e : Evidence) (c : Claim) :
    review check_3b67ee5ada2f_25 e c = .matched ↔ matchesRule check_3b67ee5ada2f_25 e c :=
  matches_iff check_3b67ee5ada2f_25 e c
example : tests check_3b67ee5ada2f_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
