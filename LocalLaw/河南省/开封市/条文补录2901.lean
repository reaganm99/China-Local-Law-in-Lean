import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第十九条（节选）　非国有不可移动文物有损毁危险，所有人不具备修缮能力的，可以向市、县（区）人民政府申请修缮帮助和资助，
可选程序对象核对
-/
def check_fa2ed1f8c149_19 : Rule := ⟨"非国有不可移动文物有损毁危险，所有人不具备修缮能力的，", .permission, none, "市、县（区）人民政府", "申请", "修缮帮助和资助"⟩
theorem rule_fa2ed1f8c149_19 (e : Evidence) (c : Claim) :
    review check_fa2ed1f8c149_19 e c = .matched ↔ matchesRule check_fa2ed1f8c149_19 e c :=
  matches_iff check_fa2ed1f8c149_19 e c
example : tests check_fa2ed1f8c149_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
