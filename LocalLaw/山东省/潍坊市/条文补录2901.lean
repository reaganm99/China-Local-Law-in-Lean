import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第十四条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_644c50a64345_14 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_644c50a64345_14 (e : Evidence) (c : Claim) :
    review check_644c50a64345_14 e c = .matched ↔ matchesRule check_644c50a64345_14 e c :=
  matches_iff check_644c50a64345_14 e c
example : tests check_644c50a64345_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第二十六条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_644c50a64345_26 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_644c50a64345_26 (e : Evidence) (c : Claim) :
    review check_644c50a64345_26 e c = .matched ↔ matchesRule check_644c50a64345_26 e c :=
  matches_iff check_644c50a64345_26 e c
example : tests check_644c50a64345_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十九条（节选）　非国有红色文化资源保护责任人不具备修缮、修复能力的，可以向市、县（市、区）人民政府申请资助，
可选程序对象核对
-/
def check_0aed0c475d80_19 : Rule := ⟨"非国有红色文化资源保护责任人不具备修缮、修复能力的，", .permission, none, "市、县（市、区）人民政府", "申请", "资助"⟩
theorem rule_0aed0c475d80_19 (e : Evidence) (c : Claim) :
    review check_0aed0c475d80_19 e c = .matched ↔ matchesRule check_0aed0c475d80_19 e c :=
  matches_iff check_0aed0c475d80_19 e c
example : tests check_0aed0c475d80_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
