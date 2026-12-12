import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第十二条（节选）　期限届满十五日前，业主大会筹备组可以向辖区街道办事处、镇人民政府申请延长业主大会筹备组工作期限，
可选程序对象核对
-/
def check_d79d5dd38fd4_12 : Rule := ⟨"期限届满十五日前，业主大会筹备组", .permission, none, "辖区街道办事处、镇人民政府", "申请", "延长业主大会筹备组工作期限"⟩
theorem rule_d79d5dd38fd4_12 (e : Evidence) (c : Claim) :
    review check_d79d5dd38fd4_12 e c = .matched ↔ matchesRule check_d79d5dd38fd4_12 e c :=
  matches_iff check_d79d5dd38fd4_12 e c
example : tests check_d79d5dd38fd4_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第七条（节选）　一切国家机关、各政党和各社会团体、各企业事业单位、公民都可以向市人民代表大会常务委员会提出制定、修改、废止地方性法规的建议，
可选程序对象核对
-/
def check_2dca31dee04a_7 : Rule := ⟨"一切国家机关、各政党和各社会团体、各企业事业单位、公民都", .permission, none, "市人民代表大会常务委员会", "提出", "制定、修改、废止地方性法规的建议"⟩
theorem rule_2dca31dee04a_7 (e : Evidence) (c : Claim) :
    review check_2dca31dee04a_7 e c = .matched ↔ matchesRule check_2dca31dee04a_7 e c :=
  matches_iff check_2dca31dee04a_7 e c
example : tests check_2dca31dee04a_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
