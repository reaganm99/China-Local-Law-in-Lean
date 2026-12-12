import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第十九条（节选）　因特殊原因需要将遗体运出本市的，丧事承办人应当向县级以上民政部门提出申请，
义务接收对象核对
-/
def check_2015f1aeed8e_19 : Rule := ⟨"因特殊原因需要将遗体运出本市的，丧事承办人", .obligation, none, "县级以上民政部门", "提出", "申请"⟩
theorem rule_2015f1aeed8e_19 (e : Evidence) (c : Claim) :
    review check_2015f1aeed8e_19 e c = .matched ↔ matchesRule check_2015f1aeed8e_19 e c :=
  matches_iff check_2015f1aeed8e_19 e c
example : tests check_2015f1aeed8e_19 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第二十条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_66c67b599b06_20 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_66c67b599b06_20 (e : Evidence) (c : Claim) :
    review check_66c67b599b06_20 e c = .matched ↔ matchesRule check_66c67b599b06_20 e c :=
  matches_iff check_66c67b599b06_20 e c
example : tests check_66c67b599b06_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第三十一条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_66c67b599b06_31 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_66c67b599b06_31 (e : Evidence) (c : Claim) :
    review check_66c67b599b06_31 e c = .matched ↔ matchesRule check_66c67b599b06_31 e c :=
  matches_iff check_66c67b599b06_31 e c
example : tests check_66c67b599b06_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五十五条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）的人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_66c67b599b06_55 : Rule := ⟨"市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）的人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_66c67b599b06_55 (e : Evidence) (c : Claim) :
    review check_66c67b599b06_55 e c = .matched ↔ matchesRule check_66c67b599b06_55 e c :=
  matches_iff check_66c67b599b06_55 e c
example : tests check_66c67b599b06_55 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
