import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第十一条（节选）　国家机关、各政党和各社会团体、各企业事业组织、公民都可以向市人民代表大会常务委员会提出制定、修改、废止地方性法规的建议，
可选程序对象核对
-/
def check_03071e0ac407_11 : Rule := ⟨"国家机关、各政党和各社会团体、各企业事业组织、公民都", .permission, none, "市人民代表大会常务委员会", "提出", "制定、修改、废止地方性法规的建议"⟩
theorem rule_03071e0ac407_11 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_11 e c = .matched ↔ matchesRule check_03071e0ac407_11 e c :=
  matches_iff check_03071e0ac407_11 e c
example : tests check_03071e0ac407_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第二十四条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_03071e0ac407_24 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_03071e0ac407_24 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_24 e c = .matched ↔ matchesRule check_03071e0ac407_24 e c :=
  matches_iff check_03071e0ac407_24 e c
example : tests check_03071e0ac407_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四十条（节选）　常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_03071e0ac407_40 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_03071e0ac407_40 (e : Evidence) (c : Claim) :
    review check_03071e0ac407_40 e c = .matched ↔ matchesRule check_03071e0ac407_40 e c :=
  matches_iff check_03071e0ac407_40 e c
example : tests check_03071e0ac407_40 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十五条（节选）　任何单位和个人发现具有保护价值的镇街、村庄、街区、建筑物、构筑物，可以向市、县（区）住房城乡建设主管部门报告。
可选程序对象核对
-/
def check_c36883064121_25 : Rule := ⟨"任何单位和个人发现具有保护价值的镇街、村庄、街区、建筑物、构筑物，", .permission, none, "市、县（区）住房城乡建设主管部门", "报告", ""⟩
theorem rule_c36883064121_25 (e : Evidence) (c : Claim) :
    review check_c36883064121_25 e c = .matched ↔ matchesRule check_c36883064121_25 e c :=
  matches_iff check_c36883064121_25 e c
example : tests check_c36883064121_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三十八条（节选）　食品小作坊在生产加工前应当向所在地市场监督管理部门申请食品小作坊登记证。
义务接收对象核对
-/
def check_2b4f352f131a_38 : Rule := ⟨"食品小作坊在生产加工前", .obligation, none, "所在地市场监督管理部门", "申请", "食品小作坊登记证"⟩
theorem rule_2b4f352f131a_38 (e : Evidence) (c : Claim) :
    review check_2b4f352f131a_38 e c = .matched ↔ matchesRule check_2b4f352f131a_38 e c :=
  matches_iff check_2b4f352f131a_38 e c
example : tests check_2b4f352f131a_38 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
