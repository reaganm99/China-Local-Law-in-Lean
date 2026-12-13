import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第二十三条（节选）　本市各级人民政府有关部门及其工作人员违反本条例规定，不履行或者怠于履行农村生活垃圾治理职责的，由本级人民政府、上级主管部门或者国家监察机关责令改正；
责令改正事项核对
-/
def check_3b262f58a21a_23 : Rule :=
  ⟨"本市各级人民政府有关部门及其工作人员违反本条例规定，不履行或者怠于履行农村生活垃圾治理职责的", "本级人民政府、上级主管部门或者国家监察机关", "改正", .unspecified⟩
theorem rule_3b262f58a21a_23 (e : Evidence) :
    review check_3b262f58a21a_23 e = .matched ↔ confirmed check_3b262f58a21a_23 e :=
  matched_iff check_3b262f58a21a_23 e
example : tests check_3b262f58a21a_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第三十四条（节选）　本市各级人民政府有关部门及其工作人员违反本条例规定，不履行或者怠于履行生活垃圾治理职责的，由本级人民政府或者上级主管部门责令改正，
责令改正事项核对
-/
def check_c79171b821f6_34 : Rule :=
  ⟨"本市各级人民政府有关部门及其工作人员违反本条例规定，不履行或者怠于履行生活垃圾治理职责的", "本级人民政府或者上级主管部门", "改正", .unspecified⟩
theorem rule_c79171b821f6_34 (e : Evidence) :
    review check_c79171b821f6_34 e = .matched ↔ confirmed check_c79171b821f6_34 e :=
  matched_iff check_c79171b821f6_34 e
example : tests check_c79171b821f6_34 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
