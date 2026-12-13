import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第三十一条（节选）　违反本条例第二十五条第二款、第二十六条规定，侵占或者擅自将国土空间规划确定的科普场馆、设施用地改作他用，或者将科普场馆、设施擅自改作他用的，由有关机关责令限期改正；
责令限期改正事项核对
-/
def check_c61c8de13d92_31 : Rule :=
  ⟨"违反本条例第二十五条第二款、第二十六条规定，侵占或者擅自将国土空间规划确定的科普场馆、设施用地改作他用，或者将科普场馆、设施擅自改作他用的", "有关机关", "改正", .deadline⟩
theorem rule_c61c8de13d92_31 (e : Evidence) :
    review check_c61c8de13d92_31 e = .matched ↔ confirmed check_c61c8de13d92_31 e :=
  matched_iff check_c61c8de13d92_31 e
example : tests check_c61c8de13d92_31 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
