import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十二条（节选）　市人民代表大会举行会议的时候，主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_f499fe853f4c_22 : Rule := ⟨"市人民代表大会举行会议的时候，主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_f499fe853f4c_22 (e : Evidence) (c : Claim) :
    review check_f499fe853f4c_22 e c = .matched ↔ matchesRule check_f499fe853f4c_22 e c :=
  matches_iff check_f499fe853f4c_22 e c
example : tests check_f499fe853f4c_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十六条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_f499fe853f4c_26 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_f499fe853f4c_26 (e : Evidence) (c : Claim) :
    review check_f499fe853f4c_26 e c = .matched ↔ matchesRule check_f499fe853f4c_26 e c :=
  matches_iff check_f499fe853f4c_26 e c
example : tests check_f499fe853f4c_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第十五条（节选）　主任会议、市人民政府、专门委员会以及常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案。
可选程序对象核对
-/
def check_5c7e6830570b_15 : Rule := ⟨"主任会议、市人民政府、专门委员会以及常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_5c7e6830570b_15 (e : Evidence) (c : Claim) :
    review check_5c7e6830570b_15 e c = .matched ↔ matchesRule check_5c7e6830570b_15 e c :=
  matches_iff check_5c7e6830570b_15 e c
example : tests check_5c7e6830570b_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
