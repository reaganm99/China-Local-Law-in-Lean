import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第十七条（节选）　因救助和保护长江江豚受到损失的组织和个人，可以向当地人民政府渔业行政主管部门提出补偿要求。
可选程序对象核对
-/
def check_e3b24f71ce2e_17 : Rule := ⟨"因救助和保护长江江豚受到损失的组织和个人，", .permission, none, "当地人民政府渔业行政主管部门", "提出", "补偿要求"⟩
theorem rule_e3b24f71ce2e_17 (e : Evidence) (c : Claim) :
    review check_e3b24f71ce2e_17 e c = .matched ↔ matchesRule check_e3b24f71ce2e_17 e c :=
  matches_iff check_e3b24f71ce2e_17 e c
example : tests check_e3b24f71ce2e_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
