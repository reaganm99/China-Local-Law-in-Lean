import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第二十三条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_66e50e816a9c_23 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_66e50e816a9c_23 (e : Evidence) (c : Claim) :
    review check_66e50e816a9c_23 e c = .matched ↔ matchesRule check_66e50e816a9c_23 e c :=
  matches_iff check_66e50e816a9c_23 e c
example : tests check_66e50e816a9c_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第三十四条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_66e50e816a9c_34 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_66e50e816a9c_34 (e : Evidence) (c : Claim) :
    review check_66e50e816a9c_34 e c = .matched ↔ matchesRule check_66e50e816a9c_34 e c :=
  matches_iff check_66e50e816a9c_34 e c
example : tests check_66e50e816a9c_34 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第六十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及本市县（市、区）人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_66e50e816a9c_60 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及本市县（市、区）人民代表大会常务委员会，", .permission, none, "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_66e50e816a9c_60 (e : Evidence) (c : Claim) :
    review check_66e50e816a9c_60 e c = .matched ↔ matchesRule check_66e50e816a9c_60 e c :=
  matches_iff check_66e50e816a9c_60 e c
example : tests check_66e50e816a9c_60 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第十三条（节选）　任何单位和个人均可以向市、县（市、区）人民政府文化旅游主管部门提出列入红色资源名录的建议。
可选程序对象核对
-/
def check_5de7790272c4_13 : Rule := ⟨"任何单位和个人均", .permission, none, "市、县（市、区）人民政府文化旅游主管部门", "提出", "列入红色资源名录的建议"⟩
theorem rule_5de7790272c4_13 (e : Evidence) (c : Claim) :
    review check_5de7790272c4_13 e c = .matched ↔ matchesRule check_5de7790272c4_13 e c :=
  matches_iff check_5de7790272c4_13 e c
example : tests check_5de7790272c4_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
