import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十一条（节选）　发生人员死亡的，应当立即向所属主管机关报告，
义务接收对象核对
-/
def check_fc4f32a08667_61 : Rule := ⟨"发生人员死亡的，", .obligation, some "立即", "所属主管机关", "报告", ""⟩
theorem rule_fc4f32a08667_61 (e : Evidence) (c : Claim) :
    review check_fc4f32a08667_61 e c = .matched ↔ matchesRule check_fc4f32a08667_61 e c :=
  matches_iff check_fc4f32a08667_61 e c
example : tests check_fc4f32a08667_61 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
