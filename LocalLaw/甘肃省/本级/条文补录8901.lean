import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第五十三条（节选）　学校未依法履行安全管理职责的，由县级以上人民政府学校主管部门责令改正，
责令改正事项核对
-/
def check_a5c6ea98f137_53 : Rule :=
  ⟨"学校未依法履行安全管理职责的", "县级以上人民政府学校主管部门", "改正", .unspecified⟩
theorem rule_a5c6ea98f137_53 (e : Evidence) :
    review check_a5c6ea98f137_53 e = .matched ↔ confirmed check_a5c6ea98f137_53 e :=
  matched_iff check_a5c6ea98f137_53 e
example : tests check_a5c6ea98f137_53 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第三十八条（节选）　国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助的，由其所在单位或者上级主管部门责令改正；
责令改正事项核对
-/
def check_572ccde5d809_38 : Rule :=
  ⟨"国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助的", "其所在单位或者上级主管部门", "改正", .unspecified⟩
theorem rule_572ccde5d809_38 (e : Evidence) :
    review check_572ccde5d809_38 e = .matched ↔ confirmed check_572ccde5d809_38 e :=
  matched_iff check_572ccde5d809_38 e
example : tests check_572ccde5d809_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第二十七条（节选）　县级以上人民政府司法行政部门未依法履行法治宣传教育工作职责的，由本级人民政府或者上级司法行政部门责令限期改正；
责令限期改正事项核对
-/
def check_6c35e2814077_27 : Rule :=
  ⟨"县级以上人民政府司法行政部门未依法履行法治宣传教育工作职责的", "本级人民政府或者上级司法行政部门", "改正", .deadline⟩
theorem rule_6c35e2814077_27 (e : Evidence) :
    review check_6c35e2814077_27 e = .matched ↔ confirmed check_6c35e2814077_27 e :=
  matched_iff check_6c35e2814077_27 e
example : tests check_6c35e2814077_27 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
