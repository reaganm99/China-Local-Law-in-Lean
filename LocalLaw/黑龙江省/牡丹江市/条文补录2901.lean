import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十五条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_6a4070e826e5_15 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_6a4070e826e5_15 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_15 e c = .matched ↔ matchesRule check_6a4070e826e5_15 e c :=
  matches_iff check_6a4070e826e5_15 e c
example : tests check_6a4070e826e5_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第二十六条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_6a4070e826e5_26 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_6a4070e826e5_26 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_26 e c = .matched ↔ matchesRule check_6a4070e826e5_26 e c :=
  matches_iff check_6a4070e826e5_26 e c
example : tests check_6a4070e826e5_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第六十九条（节选）　地方性法规实施满一年的，市人民政府等实施主体应当向市人民代表大会常务委员会报告地方性法规执行情况。
义务接收对象核对
-/
def check_6a4070e826e5_69 : Rule := ⟨"地方性法规实施满一年的，市人民政府等实施主体", .obligation, none, "市人民代表大会常务委员会", "报告", "地方性法规执行情况"⟩
theorem rule_6a4070e826e5_69 (e : Evidence) (c : Claim) :
    review check_6a4070e826e5_69 e c = .matched ↔ matchesRule check_6a4070e826e5_69 e c :=
  matches_iff check_6a4070e826e5_69 e c
example : tests check_6a4070e826e5_69 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十九条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_4644d65bf309_29 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_4644d65bf309_29 (e : Evidence) (c : Claim) :
    review check_4644d65bf309_29 e c = .matched ↔ matchesRule check_4644d65bf309_29 e c :=
  matches_iff check_4644d65bf309_29 e c
example : tests check_4644d65bf309_29 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
