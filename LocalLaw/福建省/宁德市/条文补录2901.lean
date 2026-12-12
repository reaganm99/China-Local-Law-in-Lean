import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第十四条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_be098a8d2e5b_14 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_be098a8d2e5b_14 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_14 e c = .matched ↔ matchesRule check_be098a8d2e5b_14 e c :=
  matches_iff check_be098a8d2e5b_14 e c
example : tests check_be098a8d2e5b_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第十五条（节选）　十名以上的市人民代表大会代表联名，可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_be098a8d2e5b_15 : Rule := ⟨"十名以上的市人民代表大会代表联名，", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_be098a8d2e5b_15 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_15 e c = .matched ↔ matchesRule check_be098a8d2e5b_15 e c :=
  matches_iff check_be098a8d2e5b_15 e c
example : tests check_be098a8d2e5b_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第十七条（节选）　常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_be098a8d2e5b_17 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_be098a8d2e5b_17 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_17 e c = .matched ↔ matchesRule check_be098a8d2e5b_17 e c :=
  matches_iff check_be098a8d2e5b_17 e c
example : tests check_be098a8d2e5b_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第四十四条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出法规解释要求。
可选程序对象核对
-/
def check_be098a8d2e5b_44 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "法规解释要求"⟩
theorem rule_be098a8d2e5b_44 (e : Evidence) (c : Claim) :
    review check_be098a8d2e5b_44 e c = .matched ↔ matchesRule check_be098a8d2e5b_44 e c :=
  matches_iff check_be098a8d2e5b_44 e c
example : tests check_be098a8d2e5b_44 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
