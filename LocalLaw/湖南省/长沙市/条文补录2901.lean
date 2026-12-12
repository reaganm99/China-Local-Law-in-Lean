import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第六条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_d3f3ca786257_6 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_d3f3ca786257_6 (e : Evidence) (c : Claim) :
    review check_d3f3ca786257_6 e c = .matched ↔ matchesRule check_d3f3ca786257_6 e c :=
  matches_iff check_d3f3ca786257_6 e c
example : tests check_d3f3ca786257_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第十七条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_d3f3ca786257_17 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_d3f3ca786257_17 (e : Evidence) (c : Claim) :
    review check_d3f3ca786257_17 e c = .matched ↔ matchesRule check_d3f3ca786257_17 e c :=
  matches_iff check_d3f3ca786257_17 e c
example : tests check_d3f3ca786257_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第二十五条（节选）　任何单位和个人对慈善活动及募捐财产管理使用有异议的，可以向市、区、县（市）人民政府民政部门反映，
可选程序对象核对
-/
def check_34afc8529bbb_25 : Rule := ⟨"任何单位和个人对慈善活动及募捐财产管理使用有异议的，", .permission, none, "市、区、县（市）人民政府民政部门", "反映", ""⟩
theorem rule_34afc8529bbb_25 (e : Evidence) (c : Claim) :
    review check_34afc8529bbb_25 e c = .matched ↔ matchesRule check_34afc8529bbb_25 e c :=
  matches_iff check_34afc8529bbb_25 e c
example : tests check_34afc8529bbb_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
