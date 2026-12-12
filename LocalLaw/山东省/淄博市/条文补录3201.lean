import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四十五条（节选）　工资集体协商双方应当在协商会议召开之日五日前如实提供与工资集体协商相关的资料。
日数提前量核对
-/
def check_450c1c9ee4cc_45 : Rule := ⟨"工资集体协商双方", "协商会议召开之日", "如实提供与工资集体协商相关的资料", .days, 5, false⟩
theorem rule_450c1c9ee4cc_45 (e : Evidence) :
    review check_450c1c9ee4cc_45 e = .met ↔ fulfilled check_450c1c9ee4cc_45 e :=
  met_iff check_450c1c9ee4cc_45 e
example : tests check_450c1c9ee4cc_45 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
