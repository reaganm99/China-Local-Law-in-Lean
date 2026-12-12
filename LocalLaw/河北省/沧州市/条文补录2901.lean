import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第十条（节选）　国家机关、政党、人民团体、社会组织和公民，可以向市人民代表大会常务委员会提出本市的立法建议项目。
可选程序对象核对
-/
def check_97292c2c5e99_10 : Rule := ⟨"国家机关、政党、人民团体、社会组织和公民，", .permission, none, "市人民代表大会常务委员会", "提出", "本市的立法建议项目"⟩
theorem rule_97292c2c5e99_10 (e : Evidence) (c : Claim) :
    review check_97292c2c5e99_10 e c = .matched ↔ matchesRule check_97292c2c5e99_10 e c :=
  matches_iff check_97292c2c5e99_10 e c
example : tests check_97292c2c5e99_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第十八条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_97292c2c5e99_18 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_97292c2c5e99_18 (e : Evidence) (c : Claim) :
    review check_97292c2c5e99_18 e c = .matched ↔ matchesRule check_97292c2c5e99_18 e c :=
  matches_iff check_97292c2c5e99_18 e c
example : tests check_97292c2c5e99_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第二十九条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_97292c2c5e99_29 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_97292c2c5e99_29 (e : Evidence) (c : Claim) :
    review check_97292c2c5e99_29 e c = .matched ↔ matchesRule check_97292c2c5e99_29 e c :=
  matches_iff check_97292c2c5e99_29 e c
example : tests check_97292c2c5e99_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第五十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）的人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规的解释要求。
可选程序对象核对
-/
def check_97292c2c5e99_50 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）的人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "地方性法规的解释要求"⟩
theorem rule_97292c2c5e99_50 (e : Evidence) (c : Claim) :
    review check_97292c2c5e99_50 e c = .matched ↔ matchesRule check_97292c2c5e99_50 e c :=
  matches_iff check_97292c2c5e99_50 e c
example : tests check_97292c2c5e99_50 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
