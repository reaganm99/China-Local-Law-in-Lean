import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十三条（节选）　市人民代表大会举行会议的时候，主席团、常务委员会、各专门委员会、市人民政府可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_7867c84ff0fc_23 : Rule := ⟨"市人民代表大会举行会议的时候，主席团、常务委员会、各专门委员会、市人民政府", .permission, none, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_7867c84ff0fc_23 (e : Evidence) (c : Claim) :
    review check_7867c84ff0fc_23 e c = .matched ↔ matchesRule check_7867c84ff0fc_23 e c :=
  matches_iff check_7867c84ff0fc_23 e c
example : tests check_7867c84ff0fc_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十五条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明，
义务接收对象核对
-/
def check_7867c84ff0fc_25 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_7867c84ff0fc_25 (e : Evidence) (c : Claim) :
    review check_7867c84ff0fc_25 e c = .matched ↔ matchesRule check_7867c84ff0fc_25 e c :=
  matches_iff check_7867c84ff0fc_25 e c
example : tests check_7867c84ff0fc_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十九条（节选）　代表团审议议案和有关报告、审查计划和预算的时候，代表可以向有关国家机关提出询问，
可选程序对象核对
-/
def check_7867c84ff0fc_49 : Rule := ⟨"代表团审议议案和有关报告、审查计划和预算的时候，代表", .permission, none, "有关国家机关", "提出", "询问"⟩
theorem rule_7867c84ff0fc_49 (e : Evidence) (c : Claim) :
    review check_7867c84ff0fc_49 e c = .matched ↔ matchesRule check_7867c84ff0fc_49 e c :=
  matches_iff check_7867c84ff0fc_49 e c
example : tests check_7867c84ff0fc_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
