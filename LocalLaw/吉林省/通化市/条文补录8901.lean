import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第四十一条（节选）　违反本条例第十七条第三项规定，由市、县、区人民政府水行政部门责令停止违法行为，
责令停止事项核对
-/
def check_b376b9c9558a_41 : Rule :=
  ⟨"违反本条例第十七条第三项规定", "市、县、区人民政府水行政部门", "停止违法行为", .unspecified⟩
theorem rule_b376b9c9558a_41 (e : Evidence) :
    review check_b376b9c9558a_41 e = .matched ↔ confirmed check_b376b9c9558a_41 e :=
  matched_iff check_b376b9c9558a_41 e
example : tests check_b376b9c9558a_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第五十条（节选）　违反本条例第十九条第一款第八项规定，由市、县、区人民政府农业农村部门责令停止违法行为，
责令停止事项核对
-/
def check_b376b9c9558a_50 : Rule :=
  ⟨"违反本条例第十九条第一款第八项规定", "市、县、区人民政府农业农村部门", "停止违法行为", .unspecified⟩
theorem rule_b376b9c9558a_50 (e : Evidence) :
    review check_b376b9c9558a_50 e = .matched ↔ confirmed check_b376b9c9558a_50 e :=
  matched_iff check_b376b9c9558a_50 e
example : tests check_b376b9c9558a_50 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
