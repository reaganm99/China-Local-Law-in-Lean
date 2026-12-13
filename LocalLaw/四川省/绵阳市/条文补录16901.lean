import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十六条（节选）　市、县（市、区）人民政府及有关部门应当对实施本条例规定的公益行为，提供下列政策保障和支持：（一）有关部门应当依照规定及时对见义勇为人员及其家属提供法律援助和生活保障，建立补偿救济奖励机制，落实见义勇为人员权益保障和抚恤待遇；（二）帮助人因紧急救护与他人发生纠纷时，有关部门应当根据帮助人的申请及时提供法律援助；
按共同前提逐项核对前两项归属
-/
def check_b44bda08991f_36 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门应当对实施本条例规定的公益行为，提供下列政策保障和支持", .member, "有关部门应当依照规定及时对见义勇为人员及其家属提供法律援助和生活保障，建立补偿救济奖励机制，落实见义勇为人员权益保障和抚恤待遇", "帮助人因紧急救护与他人发生纠纷时，有关部门应当根据帮助人的申请及时提供法律援助"⟩
theorem rule_b44bda08991f_36 (e : Evidence) (i : Position) :
    review check_b44bda08991f_36 e i = .listed ↔
    e.applies check_b44bda08991f_36 i (words check_b44bda08991f_36 i) = .yes ∧
    e.fact check_b44bda08991f_36 i (words check_b44bda08991f_36 i) = .yes :=
  positive_iff check_b44bda08991f_36 e i
example : tests check_b44bda08991f_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
