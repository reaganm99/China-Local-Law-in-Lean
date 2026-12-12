import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第二十三条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_689b32c685c6_23 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_689b32c685c6_23 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_23 e c = .matched ↔ matchesRule check_689b32c685c6_23 e c :=
  matches_iff check_689b32c685c6_23 e c
example : tests check_689b32c685c6_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第四十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释的要求。
可选程序对象核对
-/
def check_689b32c685c6_49 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "地方性法规解释的要求"⟩
theorem rule_689b32c685c6_49 (e : Evidence) (c : Claim) :
    review check_689b32c685c6_49 e c = .matched ↔ matchesRule check_689b32c685c6_49 e c :=
  matches_iff check_689b32c685c6_49 e c
example : tests check_689b32c685c6_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第二十六条（节选）　对以给付为内容、债权债务关系明确的和解协议、调解协议，当事人可以依法向公证机构申请办理具有强制执行效力的债权文书公证。
可选程序对象核对
-/
def check_9cb46f0e8a75_26 : Rule := ⟨"对以给付为内容、债权债务关系明确的和解协议、调解协议，当事人", .permission, some "依法", "公证机构", "申请", "办理具有强制执行效力的债权文书公证"⟩
theorem rule_9cb46f0e8a75_26 (e : Evidence) (c : Claim) :
    review check_9cb46f0e8a75_26 e c = .matched ↔ matchesRule check_9cb46f0e8a75_26 e c :=
  matches_iff check_9cb46f0e8a75_26 e c
example : tests check_9cb46f0e8a75_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
