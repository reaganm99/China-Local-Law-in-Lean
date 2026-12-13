import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第五十四条（节选）　省消费者权益保护委员会对侵害众多消费者合法权益的行为，可以向人民法院提起诉讼。
可选程序对象核对
-/
def check_35382b1984c0_54 : Rule := ⟨"省消费者权益保护委员会对侵害众多消费者合法权益的行为，", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_35382b1984c0_54 (e : Evidence) (c : Claim) :
    review check_35382b1984c0_54 e c = .matched ↔ matchesRule check_35382b1984c0_54 e c :=
  matches_iff check_35382b1984c0_54 e c
example : tests check_35382b1984c0_54 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
