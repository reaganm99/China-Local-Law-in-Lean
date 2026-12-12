import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第二十二条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_fa2edce6597d_22 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_fa2edce6597d_22 (e : Evidence) (c : Claim) :
    review check_fa2edce6597d_22 e c = .matched ↔ matchesRule check_fa2edce6597d_22 e c :=
  matches_iff check_fa2edce6597d_22 e c
example : tests check_fa2edce6597d_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第十四条（节选）　对妨害曾随文化遗址保护、损害社会公共利益的行为，检察机关等法律规定的机关和有关组织可以依法向人民法院提起公益诉讼。
可选程序对象核对
-/
def check_8fa10b9555eb_14 : Rule := ⟨"对妨害曾随文化遗址保护、损害社会公共利益的行为，检察机关等法律规定的机关和有关组织", .permission, some "依法", "人民法院", "提起", "公益诉讼"⟩
theorem rule_8fa10b9555eb_14 (e : Evidence) (c : Claim) :
    review check_8fa10b9555eb_14 e c = .matched ↔ matchesRule check_8fa10b9555eb_14 e c :=
  matches_iff check_8fa10b9555eb_14 e c
example : tests check_8fa10b9555eb_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
