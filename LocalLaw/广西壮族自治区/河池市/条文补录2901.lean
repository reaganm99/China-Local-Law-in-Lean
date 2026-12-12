import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第二十二条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_905f717b5231_22 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_905f717b5231_22 (e : Evidence) (c : Claim) :
    review check_905f717b5231_22 e c = .matched ↔ matchesRule check_905f717b5231_22 e c :=
  matches_iff check_905f717b5231_22 e c
example : tests check_905f717b5231_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第三十四条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_905f717b5231_34 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_905f717b5231_34 (e : Evidence) (c : Claim) :
    review check_905f717b5231_34 e c = .matched ↔ matchesRule check_905f717b5231_34 e c :=
  matches_iff check_905f717b5231_34 e c
example : tests check_905f717b5231_34 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第二十三条（节选）　公民、法人和其他组织有保护非物质文化遗产的义务，对破坏非物质文化遗产的行为，有权向当地人民政府及有关部门举报。
权利行使对象核对
-/
def check_7554250bfca3_23 : Rule := ⟨"公民、法人和其他组织有保护非物质文化遗产的义务，对破坏非物质文化遗产的行为，", .right, none, "当地人民政府及有关部门", "举报", ""⟩
theorem rule_7554250bfca3_23 (e : Evidence) (c : Claim) :
    review check_7554250bfca3_23 e c = .matched ↔ matchesRule check_7554250bfca3_23 e c :=
  matches_iff check_7554250bfca3_23 e c
example : tests check_7554250bfca3_23 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
