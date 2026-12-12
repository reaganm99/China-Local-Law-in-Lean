import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第十条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_e412f7978218_10 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_e412f7978218_10 (e : Evidence) (c : Claim) :
    review check_e412f7978218_10 e c = .matched ↔ matchesRule check_e412f7978218_10 e c :=
  matches_iff check_e412f7978218_10 e c
example : tests check_e412f7978218_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第二十二条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_e412f7978218_22 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_e412f7978218_22 (e : Evidence) (c : Claim) :
    review check_e412f7978218_22 e c = .matched ↔ matchesRule check_e412f7978218_22 e c :=
  matches_iff check_e412f7978218_22 e c
example : tests check_e412f7978218_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第十一条（节选）　公民、法人和其他组织发现未被认定的革命遗址时，可以向党史研究机构报告，
可选程序对象核对
-/
def check_73fbb7c1012e_11 : Rule := ⟨"公民、法人和其他组织发现未被认定的革命遗址时，", .permission, none, "党史研究机构", "报告", ""⟩
theorem rule_73fbb7c1012e_11 (e : Evidence) (c : Claim) :
    review check_73fbb7c1012e_11 e c = .matched ↔ matchesRule check_73fbb7c1012e_11 e c :=
  matches_iff check_73fbb7c1012e_11 e c
example : tests check_73fbb7c1012e_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
