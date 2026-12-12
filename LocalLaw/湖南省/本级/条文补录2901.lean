import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十一条（节选）　乡镇人民代表大会举行会议时，主席团、本级人民政府，可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_42ec4a660a56_11 : Rule := ⟨"乡镇人民代表大会举行会议时，主席团、本级人民政府，", .permission, none, "本级人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_42ec4a660a56_11 (e : Evidence) (c : Claim) :
    review check_42ec4a660a56_11 e c = .matched ↔ matchesRule check_42ec4a660a56_11 e c :=
  matches_iff check_42ec4a660a56_11 e c
example : tests check_42ec4a660a56_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二十二条（节选）　乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长可以向本级人民代表大会提出辞职，
可选程序对象核对
-/
def check_42ec4a660a56_22 : Rule := ⟨"乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长", .permission, none, "本级人民代表大会", "提出", "辞职"⟩
theorem rule_42ec4a660a56_22 (e : Evidence) (c : Claim) :
    review check_42ec4a660a56_22 e c = .matched ↔ matchesRule check_42ec4a660a56_22 e c :=
  matches_iff check_42ec4a660a56_22 e c
example : tests check_42ec4a660a56_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十二条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_af71b7de1f3a_22 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_af71b7de1f3a_22 (e : Evidence) (c : Claim) :
    review check_af71b7de1f3a_22 e c = .matched ↔ matchesRule check_af71b7de1f3a_22 e c :=
  matches_iff check_af71b7de1f3a_22 e c
example : tests check_af71b7de1f3a_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五十八条（节选）　人民政府省长、州长、市长、县长、区长，可以向本级人民代表大会常务委员会提出对本级人民政府个别副职领导人员和由常务委员会任命的其他组成人员的撤职案。
可选程序对象核对
-/
def check_937e2cef25da_58 : Rule := ⟨"人民政府省长、州长、市长、县长、区长，", .permission, none, "本级人民代表大会常务委员会", "提出", "对本级人民政府个别副职领导人员和由常务委员会任命的其他组成人员的撤职案"⟩
theorem rule_937e2cef25da_58 (e : Evidence) (c : Claim) :
    review check_937e2cef25da_58 e c = .matched ↔ matchesRule check_937e2cef25da_58 e c :=
  matches_iff check_937e2cef25da_58 e c
example : tests check_937e2cef25da_58 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十五条（节选）　经营者履行商品更换责任，应当向消费者出具更换凭证。
义务接收对象核对
-/
def check_4ca434741c2d_15 : Rule := ⟨"经营者履行商品更换责任，", .obligation, none, "消费者", "出具", "更换凭证"⟩
theorem rule_4ca434741c2d_15 (e : Evidence) (c : Claim) :
    review check_4ca434741c2d_15 e c = .matched ↔ matchesRule check_4ca434741c2d_15 e c :=
  matches_iff check_4ca434741c2d_15 e c
example : tests check_4ca434741c2d_15 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第七条（节选）　省人民代表大会主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_fc8a9b27dd84_7 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_fc8a9b27dd84_7 (e : Evidence) (c : Claim) :
    review check_fc8a9b27dd84_7 e c = .matched ↔ matchesRule check_fc8a9b27dd84_7 e c :=
  matches_iff check_fc8a9b27dd84_7 e c
example : tests check_fc8a9b27dd84_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第十六条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_fc8a9b27dd84_16 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_fc8a9b27dd84_16 (e : Evidence) (c : Claim) :
    review check_fc8a9b27dd84_16 e c = .matched ↔ matchesRule check_fc8a9b27dd84_16 e c :=
  matches_iff check_fc8a9b27dd84_16 e c
example : tests check_fc8a9b27dd84_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第十九条（节选）　符合国家和本省公布的新型墙体材料目录并经法定质量检验机构检验合格的墙体材料产品的生产企业，可以向设区的市、自治州墙体材料改革管理机构申请新型墙体材料产品认定。
可选程序对象核对
-/
def check_3c67da2c6372_19 : Rule := ⟨"符合国家和本省公布的新型墙体材料目录并经法定质量检验机构检验合格的墙体材料产品的生产企业，", .permission, none, "设区的市、自治州墙体材料改革管理机构", "申请", "新型墙体材料产品认定"⟩
theorem rule_3c67da2c6372_19 (e : Evidence) (c : Claim) :
    review check_3c67da2c6372_19 e c = .matched ↔ matchesRule check_3c67da2c6372_19 e c :=
  matches_iff check_3c67da2c6372_19 e c
example : tests check_3c67da2c6372_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第四十七条（节选）　职业介绍、婚姻介绍、房屋租售、出境出国等中介服务机构提供中介服务，应当向消费者提供真实、准确、完整的信息，
义务接收对象核对
-/
def check_9719d3949c56_47 : Rule := ⟨"职业介绍、婚姻介绍、房屋租售、出境出国等中介服务机构提供中介服务，", .obligation, none, "消费者", "提供", "真实、准确、完整的信息"⟩
theorem rule_9719d3949c56_47 (e : Evidence) (c : Claim) :
    review check_9719d3949c56_47 e c = .matched ↔ matchesRule check_9719d3949c56_47 e c :=
  matches_iff check_9719d3949c56_47 e c
example : tests check_9719d3949c56_47 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第十二条（节选）　科协可以向有关单位推荐科学技术人才和科学技术成果参与评奖。
可选程序对象核对
-/
def check_fd3023166bb4_12 : Rule := ⟨"科协", .permission, none, "有关单位", "推荐", "科学技术人才和科学技术成果参与评奖"⟩
theorem rule_fd3023166bb4_12 (e : Evidence) (c : Claim) :
    review check_fd3023166bb4_12 e c = .matched ↔ matchesRule check_fd3023166bb4_12 e c :=
  matches_iff check_fd3023166bb4_12 e c
example : tests check_fd3023166bb4_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
