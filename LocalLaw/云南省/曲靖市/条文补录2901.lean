import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十一条（节选）　市人民代表大会主席团（以下简称主席团）可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_79d7e9ae22cb_21 : Rule := ⟨"市人民代表大会主席团（以下简称主席团）", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_79d7e9ae22cb_21 (e : Evidence) (c : Claim) :
    review check_79d7e9ae22cb_21 e c = .matched ↔ matchesRule check_79d7e9ae22cb_21 e c :=
  matches_iff check_79d7e9ae22cb_21 e c
example : tests check_79d7e9ae22cb_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第六十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人大各专门委员会以及县（市、区）人民代表大会常务委员会，可以书面向市人大常委会提出地方性法规解释要求。
可选程序对象核对
-/
def check_79d7e9ae22cb_62 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人大各专门委员会以及县（市、区）人民代表大会常务委员会，", .permission, some "书面", "市人大常委会", "提出", "地方性法规解释要求"⟩
theorem rule_79d7e9ae22cb_62 (e : Evidence) (c : Claim) :
    review check_79d7e9ae22cb_62 e c = .matched ↔ matchesRule check_79d7e9ae22cb_62 e c :=
  matches_iff check_79d7e9ae22cb_62 e c
example : tests check_79d7e9ae22cb_62 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四十条（节选）　具有给付内容、债权债务关系明确、载明债务人愿意接受强制执行承诺的和解、调解协议，当事人可以依法向公证机构申请办理具有强制执行效力的公证债权文书。
可选程序对象核对
-/
def check_4a84919ae7a7_40 : Rule := ⟨"具有给付内容、债权债务关系明确、载明债务人愿意接受强制执行承诺的和解、调解协议，当事人", .permission, some "依法", "公证机构", "申请", "办理具有强制执行效力的公证债权文书"⟩
theorem rule_4a84919ae7a7_40 (e : Evidence) (c : Claim) :
    review check_4a84919ae7a7_40 e c = .matched ↔ matchesRule check_4a84919ae7a7_40 e c :=
  matches_iff check_4a84919ae7a7_40 e c
example : tests check_4a84919ae7a7_40 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
