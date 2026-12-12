import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第九条（节选）　一切国家机关、各政党和社会团体、企业事业组织、公民都可以向市人民代表大会常务委员会提出制定、修改、废止地方性法规的建议，
可选程序对象核对
-/
def check_39c4f781ddd1_9 : Rule := ⟨"一切国家机关、各政党和社会团体、企业事业组织、公民都", .permission, none, "市人民代表大会常务委员会", "提出", "制定、修改、废止地方性法规的建议"⟩
theorem rule_39c4f781ddd1_9 (e : Evidence) (c : Claim) :
    review check_39c4f781ddd1_9 e c = .matched ↔ matchesRule check_39c4f781ddd1_9 e c :=
  matches_iff check_39c4f781ddd1_9 e c
example : tests check_39c4f781ddd1_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
