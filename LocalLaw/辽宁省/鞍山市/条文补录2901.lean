import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十四条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_f9df89fcc933_24 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_f9df89fcc933_24 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_24 e c = .matched ↔ matchesRule check_f9df89fcc933_24 e c :=
  matches_iff check_f9df89fcc933_24 e c
example : tests check_f9df89fcc933_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第三十五条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_f9df89fcc933_35 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_f9df89fcc933_35 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_35 e c = .matched ↔ matchesRule check_f9df89fcc933_35 e c :=
  matches_iff check_f9df89fcc933_35 e c
example : tests check_f9df89fcc933_35 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第六十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及本市各县（市）区人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_f9df89fcc933_61 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及本市各县（市）区人民代表大会常务委员会，", .permission, none, "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_f9df89fcc933_61 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_61 e c = .matched ↔ matchesRule check_f9df89fcc933_61 e c :=
  matches_iff check_f9df89fcc933_61 e c
example : tests check_f9df89fcc933_61 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第六条（节选）　市人民代表大会常务委员会主任会议、市人民政府、市中级人民法院、市人民检察院、市人民代表大会专门委员会、市人民代表大会常务委员会组成人员五人以上联名，可以向市人民代表大会常务委员会提出有关重大事项的报告。
可选程序对象核对
-/
def check_b0c5f2f61d67_6 : Rule := ⟨"市人民代表大会常务委员会主任会议、市人民政府、市中级人民法院、市人民检察院、市人民代表大会专门委员会、市人民代表大会常务委员会组成人员五人以上联名，", .permission, none, "市人民代表大会常务委员会", "提出", "有关重大事项的报告"⟩
theorem rule_b0c5f2f61d67_6 (e : Evidence) (c : Claim) :
    review check_b0c5f2f61d67_6 e c = .matched ↔ matchesRule check_b0c5f2f61d67_6 e c :=
  matches_iff check_b0c5f2f61d67_6 e c
example : tests check_b0c5f2f61d67_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
