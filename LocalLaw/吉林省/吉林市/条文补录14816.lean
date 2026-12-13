import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第二十五条（节选）　业主对侵害自己合法权益的行为，可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_eb7a7c354e0f_25 : Rule := ⟨"业主对侵害自己合法权益的行为，", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_eb7a7c354e0f_25 (e : Evidence) (c : Claim) :
    review check_eb7a7c354e0f_25 e c = .matched ↔ matchesRule check_eb7a7c354e0f_25 e c :=
  matches_iff check_eb7a7c354e0f_25 e c
example : tests check_eb7a7c354e0f_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
