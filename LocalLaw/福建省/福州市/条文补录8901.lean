import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第十七条（节选）　违反本规定，未按照规划要求预留广播电视管道，或者未按照规划要求和建设标准配套建设广播电视管道、设备用房的，由城乡规划行政主管部门责令改正，
责令改正事项核对
-/
def check_30e244866e2f_17 : Rule :=
  ⟨"违反本规定，未按照规划要求预留广播电视管道，或者未按照规划要求和建设标准配套建设广播电视管道、设备用房的", "城乡规划行政主管部门", "改正", .unspecified⟩
theorem rule_30e244866e2f_17 (e : Evidence) :
    review check_30e244866e2f_17 e = .matched ↔ confirmed check_30e244866e2f_17 e :=
  matched_iff check_30e244866e2f_17 e
example : tests check_30e244866e2f_17 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第二十五条（节选）　违反本条例第十条规定，由福州市水行政主管部门责令停止违法行为，
责令停止事项核对
-/
def check_e74110da441e_25 : Rule :=
  ⟨"违反本条例第十条规定", "福州市水行政主管部门", "停止违法行为", .unspecified⟩
theorem rule_e74110da441e_25 (e : Evidence) :
    review check_e74110da441e_25 e = .matched ↔ confirmed check_e74110da441e_25 e :=
  matched_iff check_e74110da441e_25 e
example : tests check_e74110da441e_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
