import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第六条（节选）　公园实行名录和分类、分级管理。
制度运行与推行核对
-/
def check_ad63e44c3c02_6 : Rule :=
  ⟨"公园", .stated, "", .operate, none, "名录和分类、分级管理"⟩
theorem rule_ad63e44c3c02_6 (e : Evidence) :
    review check_ad63e44c3c02_6 e = .matched ↔ confirmed check_ad63e44c3c02_6 e :=
  matched_iff check_ad63e44c3c02_6 e
example : tests check_ad63e44c3c02_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第三十四条（节选）　本市与淮北市、临沂市、商丘市、徐州市建立淮海战役红色资源共建共享机制，
制度建设动作核对
-/
def check_194f2de6a466_34 : Rule :=
  ⟨"本市与淮北市、临沂市、商丘市、徐州市", .stated, "", .establish, none, "淮海战役红色资源共建共享机制"⟩
theorem rule_194f2de6a466_34 (e : Evidence) :
    review check_194f2de6a466_34 e = .matched ↔ confirmed check_194f2de6a466_34 e :=
  matched_iff check_194f2de6a466_34 e
example : tests check_194f2de6a466_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
