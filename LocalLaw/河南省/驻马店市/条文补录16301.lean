import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第二十三条（节选）　城市公共汽车客运经营者聘用的从事城市公共汽车客运的驾驶员、乘务员，应当具备以下条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及运营安全的疾病或者病史；
按引导语核对前两项义务
-/
def check_a33f5a33cc2b_23 : Rule :=
  ⟨"城市公共汽车客运经营者聘用的从事城市公共汽车客运的驾驶员、乘务员，应当具备以下条件", .must, "具有履行岗位职责的能力", "身心健康，无可能危及运营安全的疾病或者病史"⟩
theorem rule_a33f5a33cc2b_23 (e : Evidence) (i : Position) :
    review check_a33f5a33cc2b_23 e i = .fulfilled ↔
    e.applies check_a33f5a33cc2b_23 i (words check_a33f5a33cc2b_23 i) = .yes ∧
    e.fact check_a33f5a33cc2b_23 i (words check_a33f5a33cc2b_23 i) = .yes :=
  positive_iff check_a33f5a33cc2b_23 e i
example : tests check_a33f5a33cc2b_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第二十九条（节选）　城市公共汽车客运经营者应当履行下列安全生产职责：（一）建立健全企业安全生产管理制度，设置安全生产管理机构，配备专职安全生产管理人员；（二）制定本单位安全生产突发事件应急预案，并定期组织演练；
按引导语核对前两项义务
-/
def check_a33f5a33cc2b_29 : Rule :=
  ⟨"城市公共汽车客运经营者应当履行下列安全生产职责", .must, "建立健全企业安全生产管理制度，设置安全生产管理机构，配备专职安全生产管理人员", "制定本单位安全生产突发事件应急预案，并定期组织演练"⟩
theorem rule_a33f5a33cc2b_29 (e : Evidence) (i : Position) :
    review check_a33f5a33cc2b_29 e i = .fulfilled ↔
    e.applies check_a33f5a33cc2b_29 i (words check_a33f5a33cc2b_29 i) = .yes ∧
    e.fact check_a33f5a33cc2b_29 i (words check_a33f5a33cc2b_29 i) = .yes :=
  positive_iff check_a33f5a33cc2b_29 e i
example : tests check_a33f5a33cc2b_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
