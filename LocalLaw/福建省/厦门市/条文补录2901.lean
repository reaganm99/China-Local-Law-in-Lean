import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十七条（节选）　市人民代表大会主席团（以下简称主席团）可以向市人民代表大会提出制定、修改、废止法规的议案（以下简称法规案），
可选程序对象核对
-/
def check_1da5582e4105_17 : Rule := ⟨"市人民代表大会主席团（以下简称主席团）", .permission, none, "市人民代表大会", "提出", "制定、修改、废止法规的议案（以下简称法规案）"⟩
theorem rule_1da5582e4105_17 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_17 e c = .matched ↔ matchesRule check_1da5582e4105_17 e c :=
  matches_iff check_1da5582e4105_17 e c
example : tests check_1da5582e4105_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第十八条（节选）　十名以上的代表联名，可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_1da5582e4105_18 : Rule := ⟨"十名以上的代表联名，", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_1da5582e4105_18 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_18 e c = .matched ↔ matchesRule check_1da5582e4105_18 e c :=
  matches_iff check_1da5582e4105_18 e c
example : tests check_1da5582e4105_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_1da5582e4105_30 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_1da5582e4105_30 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_30 e c = .matched ↔ matchesRule check_1da5582e4105_30 e c :=
  matches_iff check_1da5582e4105_30 e c
example : tests check_1da5582e4105_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第五十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、厦门海事法院和市人民代表大会专门委员会、区人民代表大会常务委员会，可以向常务委员会提出法规解释的要求。
可选程序对象核对
-/
def check_1da5582e4105_55 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、厦门海事法院和市人民代表大会专门委员会、区人民代表大会常务委员会，", .permission, none, "常务委员会", "提出", "法规解释的要求"⟩
theorem rule_1da5582e4105_55 (e : Evidence) (c : Claim) :
    review check_1da5582e4105_55 e c = .matched ↔ matchesRule check_1da5582e4105_55 e c :=
  matches_iff check_1da5582e4105_55 e c
example : tests check_1da5582e4105_55 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
