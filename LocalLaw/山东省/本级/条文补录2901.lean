import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第十六条（节选）　属于专利侵权纠纷的，还可以依法向专利行政部门申请行政裁决。
可选程序对象核对
-/
def check_e0c05f06098e_16 : Rule := ⟨"属于专利侵权纠纷的，还", .permission, some "依法", "专利行政部门", "申请", "行政裁决"⟩
theorem rule_e0c05f06098e_16 (e : Evidence) (c : Claim) :
    review check_e0c05f06098e_16 e c = .matched ↔ matchesRule check_e0c05f06098e_16 e c :=
  matches_iff check_e0c05f06098e_16 e c
example : tests check_e0c05f06098e_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十条（节选）　乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长可以向本级人民代表大会提出辞职，
可选程序对象核对
-/
def check_f76d631a3164_20 : Rule := ⟨"乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长", .permission, none, "本级人民代表大会", "提出", "辞职"⟩
theorem rule_f76d631a3164_20 (e : Evidence) (c : Claim) :
    review check_f76d631a3164_20 e c = .matched ↔ matchesRule check_f76d631a3164_20 e c :=
  matches_iff check_f76d631a3164_20 e c
example : tests check_f76d631a3164_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十一条（节选）　省人民政府有关部门受省人民政府委托，可以向常务委员会提出有关专项工作报告，
可选程序对象核对
-/
def check_0328901fc30f_21 : Rule := ⟨"省人民政府有关部门受省人民政府委托，", .permission, none, "常务委员会", "提出", "有关专项工作报告"⟩
theorem rule_0328901fc30f_21 (e : Evidence) (c : Claim) :
    review check_0328901fc30f_21 e c = .matched ↔ matchesRule check_0328901fc30f_21 e c :=
  matches_iff check_0328901fc30f_21 e c
example : tests check_0328901fc30f_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十九条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_54d1c01650ec_29 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_54d1c01650ec_29 (e : Evidence) (c : Claim) :
    review check_54d1c01650ec_29 e c = .matched ↔ matchesRule check_54d1c01650ec_29 e c :=
  matches_iff check_54d1c01650ec_29 e c
example : tests check_54d1c01650ec_29 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第三十条（节选）　经沟通不能取得一致意见的，人民代表大会有关专门委员会、常务委员会有关工作机构，应当向制定机关提出书面审查意见，
义务接收对象核对
-/
def check_3e603cd6703c_30 : Rule := ⟨"经沟通不能取得一致意见的，人民代表大会有关专门委员会、常务委员会有关工作机构，", .obligation, none, "制定机关", "提出", "书面审查意见"⟩
theorem rule_3e603cd6703c_30 (e : Evidence) (c : Claim) :
    review check_3e603cd6703c_30 e c = .matched ↔ matchesRule check_3e603cd6703c_30 e c :=
  matches_iff check_3e603cd6703c_30 e c
example : tests check_3e603cd6703c_30 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十条（节选）　省人民代表大会主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_0a3ad8d73c99_20 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_0a3ad8d73c99_20 (e : Evidence) (c : Claim) :
    review check_0a3ad8d73c99_20 e c = .matched ↔ matchesRule check_0a3ad8d73c99_20 e c :=
  matches_iff check_0a3ad8d73c99_20 e c
example : tests check_0a3ad8d73c99_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第十二条（节选）　各级妇女联合会及其团体会员，可以向国家机关、群团组织、企业事业单位推荐女干部。
可选程序对象核对
-/
def check_4a21d4f72ac0_12 : Rule := ⟨"各级妇女联合会及其团体会员，", .permission, none, "国家机关、群团组织、企业事业单位", "推荐", "女干部"⟩
theorem rule_4a21d4f72ac0_12 (e : Evidence) (c : Claim) :
    review check_4a21d4f72ac0_12 e c = .matched ↔ matchesRule check_4a21d4f72ac0_12 e c :=
  matches_iff check_4a21d4f72ac0_12 e c
example : tests check_4a21d4f72ac0_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第八条（节选）　依法取得未确定使用权的荒山、荒地、荒滩等土地使用权进行开发的，土地使用者应当向市、县人民政府土地行政主管部门提出土地登记申请，
义务接收对象核对
-/
def check_feb9c044a4c4_8 : Rule := ⟨"依法取得未确定使用权的荒山、荒地、荒滩等土地使用权进行开发的，土地使用者", .obligation, none, "市、县人民政府土地行政主管部门", "提出", "土地登记申请"⟩
theorem rule_feb9c044a4c4_8 (e : Evidence) (c : Claim) :
    review check_feb9c044a4c4_8 e c = .matched ↔ matchesRule check_feb9c044a4c4_8 e c :=
  matches_iff check_feb9c044a4c4_8 e c
example : tests check_feb9c044a4c4_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第十条（节选）　单位和个人使用规划用于养殖业的全民所有的水域、滩涂，使用者应当向县级以上地方人民政府渔业行政主管部门提出申请，
义务接收对象核对
-/
def check_18009cbf8e22_10 : Rule := ⟨"单位和个人使用规划用于养殖业的全民所有的水域、滩涂，使用者", .obligation, none, "县级以上地方人民政府渔业行政主管部门", "提出", "申请"⟩
theorem rule_18009cbf8e22_10 (e : Evidence) (c : Claim) :
    review check_18009cbf8e22_10 e c = .matched ↔ matchesRule check_18009cbf8e22_10 e c :=
  matches_iff check_18009cbf8e22_10 e c
example : tests check_18009cbf8e22_10 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第二十七条（节选）　创业人员自筹资金不足的，可以向金融机构申请小额担保贷款，
可选程序对象核对
-/
def check_b44000a27e24_27 : Rule := ⟨"创业人员自筹资金不足的，", .permission, none, "金融机构", "申请", "小额担保贷款"⟩
theorem rule_b44000a27e24_27 (e : Evidence) (c : Claim) :
    review check_b44000a27e24_27 e c = .matched ↔ matchesRule check_b44000a27e24_27 e c :=
  matches_iff check_b44000a27e24_27 e c
example : tests check_b44000a27e24_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
