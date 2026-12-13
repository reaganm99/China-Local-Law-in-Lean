import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第二十条（节选）　违反本条例第十二条第四项规定，在天然优质饮用水资源保护区内，新种植速生桉等轮伐期不足十年且不利于涵养水源用材林的，由市、县（区）农业、林业等有关行政主管部门按照管理权限责令限期清除，
责令限期改正事项核对
-/
def check_74554da5cc20_20 : Rule :=
  ⟨"违反本条例第十二条第四项规定，在天然优质饮用水资源保护区内，新种植速生桉等轮伐期不足十年且不利于涵养水源用材林的", "市、县（区）农业、林业等有关行政主管部门按照管理权限", "清除", .deadline⟩
theorem rule_74554da5cc20_20 (e : Evidence) :
    review check_74554da5cc20_20 e = .matched ↔ confirmed check_74554da5cc20_20 e :=
  matched_iff check_74554da5cc20_20 e
example : tests check_74554da5cc20_20 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
