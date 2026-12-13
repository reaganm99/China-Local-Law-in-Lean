import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第八条（节选）　淮海战役红色资源实行名录管理制度，
制度运行与推行核对
-/
def check_797cf8e6ff6f_8 : Rule :=
  ⟨"淮海战役红色资源", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_797cf8e6ff6f_8 (e : Evidence) :
    review check_797cf8e6ff6f_8 e = .matched ↔ confirmed check_797cf8e6ff6f_8 e :=
  matched_iff check_797cf8e6ff6f_8 e
example : tests check_797cf8e6ff6f_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十九条（节选）　淮海战役红色资源实行保护责任人制度。
制度运行与推行核对
-/
def check_797cf8e6ff6f_19 : Rule :=
  ⟨"淮海战役红色资源", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_797cf8e6ff6f_19 (e : Evidence) :
    review check_797cf8e6ff6f_19 e = .matched ↔ confirmed check_797cf8e6ff6f_19 e :=
  matched_iff check_797cf8e6ff6f_19 e
example : tests check_797cf8e6ff6f_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三十四条（节选）　本市与淮北市、临沂市、宿州市、徐州市建立淮海战役红色资源共建共享机制，
制度建设动作核对
-/
def check_797cf8e6ff6f_34 : Rule :=
  ⟨"本市与淮北市、临沂市、宿州市、徐州市", .stated, "", .establish, none, "淮海战役红色资源共建共享机制"⟩
theorem rule_797cf8e6ff6f_34 (e : Evidence) :
    review check_797cf8e6ff6f_34 e = .matched ↔ confirmed check_797cf8e6ff6f_34 e :=
  matched_iff check_797cf8e6ff6f_34 e
example : tests check_797cf8e6ff6f_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
