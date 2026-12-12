import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十一条（节选）　一切国家机关、各政党和各社会团体、各企业事业组织、公民都可以向市人民代表大会常务委员会提出制定、修改、废止地方性法规的建议，
可选程序对象核对
-/
def check_91a94061c1d1_11 : Rule := ⟨"一切国家机关、各政党和各社会团体、各企业事业组织、公民都", .permission, none, "市人民代表大会常务委员会", "提出", "制定、修改、废止地方性法规的建议"⟩
theorem rule_91a94061c1d1_11 (e : Evidence) (c : Claim) :
    review check_91a94061c1d1_11 e c = .matched ↔ matchesRule check_91a94061c1d1_11 e c :=
  matches_iff check_91a94061c1d1_11 e c
example : tests check_91a94061c1d1_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第二十四条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_91a94061c1d1_24 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_91a94061c1d1_24 (e : Evidence) (c : Claim) :
    review check_91a94061c1d1_24 e c = .matched ↔ matchesRule check_91a94061c1d1_24 e c :=
  matches_iff check_91a94061c1d1_24 e c
example : tests check_91a94061c1d1_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第十二条（节选）　订立河砂开采权出让合同后，中标人应当向有许可权的水行政部门申请办理河道采砂许可证。
义务接收对象核对
-/
def check_bb723ed03acb_12 : Rule := ⟨"订立河砂开采权出让合同后，中标人", .obligation, none, "有许可权的水行政部门", "申请", "办理河道采砂许可证"⟩
theorem rule_bb723ed03acb_12 (e : Evidence) (c : Claim) :
    review check_bb723ed03acb_12 e c = .matched ↔ matchesRule check_bb723ed03acb_12 e c :=
  matches_iff check_bb723ed03acb_12 e c
example : tests check_bb723ed03acb_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
