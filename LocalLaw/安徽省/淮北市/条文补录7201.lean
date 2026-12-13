import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十三条（节选）　本市与临沂市、商丘市、宿州市、徐州市建立淮海战役红色资源共建共享机制，
制度建设动作核对
-/
def check_d47625cdd606_33 : Rule :=
  ⟨"本市与临沂市、商丘市、宿州市、徐州市", .stated, "", .establish, none, "淮海战役红色资源共建共享机制"⟩
theorem rule_d47625cdd606_33 (e : Evidence) :
    review check_d47625cdd606_33 e = .matched ↔ confirmed check_d47625cdd606_33 e :=
  matched_iff check_d47625cdd606_33 e
example : tests check_d47625cdd606_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第四条（节选）　绿化工作实行目标责任制，
制度运行与推行核对
-/
def check_846c0842bf23_4 : Rule :=
  ⟨"绿化工作", .stated, "", .operate, none, "目标责任制"⟩
theorem rule_846c0842bf23_4 (e : Evidence) :
    review check_846c0842bf23_4 e = .matched ↔ confirmed check_846c0842bf23_4 e :=
  matched_iff check_846c0842bf23_4 e
example : tests check_846c0842bf23_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十八条（节选）　市人民政府建立森林生态效益补偿制度，
制度建设动作核对
-/
def check_846c0842bf23_28 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "森林生态效益补偿制度"⟩
theorem rule_846c0842bf23_28 (e : Evidence) :
    review check_846c0842bf23_28 e = .matched ↔ confirmed check_846c0842bf23_28 e :=
  matched_iff check_846c0842bf23_28 e
example : tests check_846c0842bf23_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
