import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第二十七条（节选）　违反本条例规定有下列行为之一的，由尼勒克县农业农村主管部门责令限期改正，处三千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：（一）在隔离区饲养异（杂）蜂种的；（二）在自然交尾区、隔离区相互转地放养蜂群的；
按共同前提逐项核对前两项归属
-/
def check_08700f950505_27 : Rule :=
  ⟨"违反本条例规定有下列行为之一的，由尼勒克县农业农村主管部门责令限期改正，处三千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款", .member, "在隔离区饲养异（杂）蜂种的", "在自然交尾区、隔离区相互转地放养蜂群的"⟩
theorem rule_08700f950505_27 (e : Evidence) (i : Position) :
    review check_08700f950505_27 e i = .listed ↔
    e.applies check_08700f950505_27 i (words check_08700f950505_27 i) = .yes ∧
    e.fact check_08700f950505_27 i (words check_08700f950505_27 i) = .yes :=
  positive_iff check_08700f950505_27 e i
example : tests check_08700f950505_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
