import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第十六条（节选）　自治州人民代表大会主席团（以下简称主席团）可以向自治州人民代表大会提出法规案，
可选程序对象核对
-/
def check_301026d082de_16 : Rule := ⟨"自治州人民代表大会主席团（以下简称主席团）", .permission, none, "自治州人民代表大会", "提出", "法规案"⟩
theorem rule_301026d082de_16 (e : Evidence) (c : Claim) :
    review check_301026d082de_16 e c = .matched ↔ matchesRule check_301026d082de_16 e c :=
  matches_iff check_301026d082de_16 e c
example : tests check_301026d082de_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第二十五条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_301026d082de_25 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_301026d082de_25 (e : Evidence) (c : Claim) :
    review check_301026d082de_25 e c = .matched ↔ matchesRule check_301026d082de_25 e c :=
  matches_iff check_301026d082de_25 e c
example : tests check_301026d082de_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
