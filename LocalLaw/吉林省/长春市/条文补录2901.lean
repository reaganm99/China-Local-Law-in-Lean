import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十八条（节选）　主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，
可选程序对象核对
-/
def check_9873515ea450_18 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_9873515ea450_18 (e : Evidence) (c : Claim) :
    review check_9873515ea450_18 e c = .matched ↔ matchesRule check_9873515ea450_18 e c :=
  matches_iff check_9873515ea450_18 e c
example : tests check_9873515ea450_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十六条（节选）　十人以上代表联名，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案。
可选程序对象核对
-/
def check_ba56b5dabdff_26 : Rule := ⟨"十人以上代表联名，", .permission, none, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_ba56b5dabdff_26 (e : Evidence) (c : Claim) :
    review check_ba56b5dabdff_26 e c = .matched ↔ matchesRule check_ba56b5dabdff_26 e c :=
  matches_iff check_ba56b5dabdff_26 e c
example : tests check_ba56b5dabdff_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十九条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_ba56b5dabdff_29 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_ba56b5dabdff_29 (e : Evidence) (c : Claim) :
    review check_ba56b5dabdff_29 e c = .matched ↔ matchesRule check_ba56b5dabdff_29 e c :=
  matches_iff check_ba56b5dabdff_29 e c
example : tests check_ba56b5dabdff_29 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十条（节选）　代表大会主席团可以向代表大会提出法规案，
可选程序对象核对
-/
def check_3808b0159140_10 : Rule := ⟨"代表大会主席团", .permission, none, "代表大会", "提出", "法规案"⟩
theorem rule_3808b0159140_10 (e : Evidence) (c : Claim) :
    review check_3808b0159140_10 e c = .matched ↔ matchesRule check_3808b0159140_10 e c :=
  matches_iff check_3808b0159140_10 e c
example : tests check_3808b0159140_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二十三条（节选）　常务委员会主任会议（以下简称主任会议）可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_3808b0159140_23 : Rule := ⟨"常务委员会主任会议（以下简称主任会议）", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_3808b0159140_23 (e : Evidence) (c : Claim) :
    review check_3808b0159140_23 e c = .matched ↔ matchesRule check_3808b0159140_23 e c :=
  matches_iff check_3808b0159140_23 e c
example : tests check_3808b0159140_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第三十条（节选）　城建档案管理机构不按规定开放利用的，单位和个人可以向建设主管部门投诉，
可选程序对象核对
-/
def check_36271675561a_30 : Rule := ⟨"城建档案管理机构不按规定开放利用的，单位和个人", .permission, none, "建设主管部门", "投诉", ""⟩
theorem rule_36271675561a_30 (e : Evidence) (c : Claim) :
    review check_36271675561a_30 e c = .matched ↔ matchesRule check_36271675561a_30 e c :=
  matches_iff check_36271675561a_30 e c
example : tests check_36271675561a_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四十一条（节选）　高新区内的用人单位与劳动者发生劳动争议，当事人可以向本单位的劳动争议调解委员会申请调解；
可选程序对象核对
-/
def check_4604e8b75234_41 : Rule := ⟨"高新区内的用人单位与劳动者发生劳动争议，当事人", .permission, none, "本单位的劳动争议调解委员会", "申请", "调解"⟩
theorem rule_4604e8b75234_41 (e : Evidence) (c : Claim) :
    review check_4604e8b75234_41 e c = .matched ↔ matchesRule check_4604e8b75234_41 e c :=
  matches_iff check_4604e8b75234_41 e c
example : tests check_4604e8b75234_41 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
