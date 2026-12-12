import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会、县（区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出立法项目建议。
可选程序对象核对
-/
def check_fd452a2f425b_6 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会、县（区）人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "立法项目建议"⟩
theorem rule_fd452a2f425b_6 (e : Evidence) (c : Claim) :
    review check_fd452a2f425b_6 e c = .matched ↔ matchesRule check_fd452a2f425b_6 e c :=
  matches_iff check_fd452a2f425b_6 e c
example : tests check_fd452a2f425b_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第十条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_fd452a2f425b_10 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_fd452a2f425b_10 (e : Evidence) (c : Claim) :
    review check_fd452a2f425b_10 e c = .matched ↔ matchesRule check_fd452a2f425b_10 e c :=
  matches_iff check_fd452a2f425b_10 e c
example : tests check_fd452a2f425b_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
