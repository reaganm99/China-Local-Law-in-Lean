import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第六十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县级市（区）人民代表大会常务委员会，可以书面向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_35f278c2ae71_66 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县级市（区）人民代表大会常务委员会，", .permission, some "书面", "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_35f278c2ae71_66 (e : Evidence) (c : Claim) :
    review check_35f278c2ae71_66 e c = .matched ↔ matchesRule check_35f278c2ae71_66 e c :=
  matches_iff check_35f278c2ae71_66 e c
example : tests check_35f278c2ae71_66 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
