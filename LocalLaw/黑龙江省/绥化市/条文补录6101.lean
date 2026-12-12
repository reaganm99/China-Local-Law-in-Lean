import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第十二条（节选）　本市国家机关和法律法规授权具有公共事务管理职能的组织应当依法依规对联合惩戒对象采取下列一种或者多种行政性惩戒措施：（一）在日常监管中列为重点监管对象,加大监管力度，提高抽查的比例和频次；（二）在行政管理中取消已享受的便利化措施；
列举前两项分别核对
-/
def check_da97ba154304_12 : Rule :=
  ⟨"本市国家机关和法律法规授权具有公共事务管理职能的组织应当依法依规对联合惩戒对象采取下列一种或者多种行政性惩戒措施", .must, "在日常监管中列为重点监管对象,加大监管力度，提高抽查的比例和频次", "在行政管理中取消已享受的便利化措施"⟩
theorem rule_da97ba154304_12 (e : Evidence) (i : Position) :
    review check_da97ba154304_12 e i = .fulfilled ↔
    e.applies check_da97ba154304_12 i (words check_da97ba154304_12 i) = .yes ∧
    e.fact check_da97ba154304_12 i (words check_da97ba154304_12 i) = .yes :=
  positive_iff check_da97ba154304_12 e i
example : tests check_da97ba154304_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
