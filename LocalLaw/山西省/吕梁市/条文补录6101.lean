import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第十九条（节选）　县（市、区）人民政府古树名木主管部门应当组织专业技术人员对古树名木进行定期检查：（一）一级保护的古树和名木，至少每三个月检查一次；（二）二级保护的古树，至少每半年检查一次；
列举前两项分别核对
-/
def check_b1187f136563_19 : Rule :=
  ⟨"县（市、区）人民政府古树名木主管部门应当组织专业技术人员对古树名木进行定期检查", .must, "一级保护的古树和名木，至少每三个月检查一次", "二级保护的古树，至少每半年检查一次"⟩
theorem rule_b1187f136563_19 (e : Evidence) (i : Position) :
    review check_b1187f136563_19 e i = .fulfilled ↔
    e.applies check_b1187f136563_19 i (words check_b1187f136563_19 i) = .yes ∧
    e.fact check_b1187f136563_19 i (words check_b1187f136563_19 i) = .yes :=
  positive_iff check_b1187f136563_19 e i
example : tests check_b1187f136563_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
