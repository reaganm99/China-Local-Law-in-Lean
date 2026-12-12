import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第十九条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_578ea3df8164_19 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_578ea3df8164_19 (e : Evidence) (c : Claim) :
    review check_578ea3df8164_19 e c = .matched ↔ matchesRule check_578ea3df8164_19 e c :=
  matches_iff check_578ea3df8164_19 e c
example : tests check_578ea3df8164_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二十九条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_578ea3df8164_29 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_578ea3df8164_29 (e : Evidence) (c : Claim) :
    review check_578ea3df8164_29 e c = .matched ↔ matchesRule check_578ea3df8164_29 e c :=
  matches_iff check_578ea3df8164_29 e c
example : tests check_578ea3df8164_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第四十六条（节选）　市政设施移交后，市政设施行政主管部门应当向财政部门申请增补养护和维修经费，
义务接收对象核对
-/
def check_5357dddde63f_46 : Rule := ⟨"市政设施移交后，市政设施行政主管部门", .obligation, none, "财政部门", "申请", "增补养护和维修经费"⟩
theorem rule_5357dddde63f_46 (e : Evidence) (c : Claim) :
    review check_5357dddde63f_46 e c = .matched ↔ matchesRule check_5357dddde63f_46 e c :=
  matches_iff check_5357dddde63f_46 e c
example : tests check_5357dddde63f_46 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第十九条（节选）　公民、法人和其他组织发现涉嫌职务犯罪的行为，有权向检察机关举报，
权利行使对象核对
-/
def check_a6cfcb8bb40d_19 : Rule := ⟨"公民、法人和其他组织发现涉嫌职务犯罪的行为，", .right, none, "检察机关", "举报", ""⟩
theorem rule_a6cfcb8bb40d_19 (e : Evidence) (c : Claim) :
    review check_a6cfcb8bb40d_19 e c = .matched ↔ matchesRule check_a6cfcb8bb40d_19 e c :=
  matches_iff check_a6cfcb8bb40d_19 e c
example : tests check_a6cfcb8bb40d_19 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
