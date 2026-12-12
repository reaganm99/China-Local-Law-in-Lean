import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第十三条（节选）　一切国家机关、各政党和各社会团体、各企业事业组织、公民都可以向市人民代表大会常务委员会提出制定、修改、废止地方性法规的建议，
可选程序对象核对
-/
def check_2a8025cadf57_13 : Rule := ⟨"一切国家机关、各政党和各社会团体、各企业事业组织、公民都", .permission, none, "市人民代表大会常务委员会", "提出", "制定、修改、废止地方性法规的建议"⟩
theorem rule_2a8025cadf57_13 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_13 e c = .matched ↔ matchesRule check_2a8025cadf57_13 e c :=
  matches_iff check_2a8025cadf57_13 e c
example : tests check_2a8025cadf57_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第十九条（节选）　镇人民政府应当向村民委员会提供规划成果，
义务接收对象核对
-/
def check_598401ebae92_19 : Rule := ⟨"镇人民政府", .obligation, none, "村民委员会", "提供", "规划成果"⟩
theorem rule_598401ebae92_19 (e : Evidence) (c : Claim) :
    review check_598401ebae92_19 e c = .matched ↔ matchesRule check_598401ebae92_19 e c :=
  matches_iff check_598401ebae92_19 e c
example : tests check_598401ebae92_19 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
