import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第九条（节选）　市人民代表大会各专门委员会、常务委员会各工作机构、市人民政府及其部门、其他机关和组织、社会团体、市人民代表大会代表、市政协委员、公民等都可以向常务委员会提出制定、修改、废止涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的地方性法规的建议。
可选程序对象核对
-/
def check_e4ca6d605263_9 : Rule := ⟨"市人民代表大会各专门委员会、常务委员会各工作机构、市人民政府及其部门、其他机关和组织、社会团体、市人民代表大会代表、市政协委员、公民等都", .permission, none, "常务委员会", "提出", "制定、修改、废止涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的地方性法规的建议"⟩
theorem rule_e4ca6d605263_9 (e : Evidence) (c : Claim) :
    review check_e4ca6d605263_9 e c = .matched ↔ matchesRule check_e4ca6d605263_9 e c :=
  matches_iff check_e4ca6d605263_9 e c
example : tests check_e4ca6d605263_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
