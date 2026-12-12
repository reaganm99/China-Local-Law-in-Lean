import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十八条（节选）　自治州人民代表大会主席团可以向人民代表大会提出法规案，
可选程序对象核对
-/
def check_1d541eeecafa_18 : Rule := ⟨"自治州人民代表大会主席团", .permission, none, "人民代表大会", "提出", "法规案"⟩
theorem rule_1d541eeecafa_18 (e : Evidence) (c : Claim) :
    review check_1d541eeecafa_18 e c = .matched ↔ matchesRule check_1d541eeecafa_18 e c :=
  matches_iff check_1d541eeecafa_18 e c
example : tests check_1d541eeecafa_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
