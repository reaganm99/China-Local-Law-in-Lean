import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第二十二条（节选）　违反本规定，有下列行为之一的，由公安机关责令限期改正；逾期不改正的，按照下列规定处罚：（一）违反第七条第一款规定，饲养犬只超过限养数量的，每超养一只处每只五百元罚款，并处没收超养犬只；（二）违反第八条规定，在禁止养犬区域内饲养犬只的，按每只处一千元罚款，并处没收犬只；
按共同前提逐项核对前两项归属
-/
def check_70207eab974d_22 : Rule :=
  ⟨"违反本规定，有下列行为之一的，由公安机关责令限期改正；逾期不改正的，按照下列规定处罚", .member, "违反第七条第一款规定，饲养犬只超过限养数量的，每超养一只处每只五百元罚款，并处没收超养犬只", "违反第八条规定，在禁止养犬区域内饲养犬只的，按每只处一千元罚款，并处没收犬只"⟩
theorem rule_70207eab974d_22 (e : Evidence) (i : Position) :
    review check_70207eab974d_22 e i = .listed ↔
    e.applies check_70207eab974d_22 i (words check_70207eab974d_22 i) = .yes ∧
    e.fact check_70207eab974d_22 i (words check_70207eab974d_22 i) = .yes :=
  positive_iff check_70207eab974d_22 e i
example : tests check_70207eab974d_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
