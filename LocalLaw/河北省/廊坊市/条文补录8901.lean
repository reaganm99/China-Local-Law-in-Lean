import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第二十六条（节选）　居住区建设单位未按照规定建设、移交配套教育设施，或者改变配套教育设施土地用途的，由县级以上人民政府自然资源、住房城乡建设、教育等有关部门按照职责分工责令限期改正，
责令限期改正事项核对
-/
def check_e347f538f52d_26 : Rule :=
  ⟨"居住区建设单位未按照规定建设、移交配套教育设施，或者改变配套教育设施土地用途的", "县级以上人民政府自然资源、住房城乡建设、教育等有关部门按照职责分工", "改正", .deadline⟩
theorem rule_e347f538f52d_26 (e : Evidence) :
    review check_e347f538f52d_26 e = .matched ↔ confirmed check_e347f538f52d_26 e :=
  matched_iff check_e347f538f52d_26 e
example : tests check_e347f538f52d_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
