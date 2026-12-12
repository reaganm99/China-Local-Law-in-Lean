import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十七条（节选）　档案包括下列资料：（一）普查获取的资料；（二）有关保护对象的文化艺术特征、历史特征、历史沿革、历史事件、名人轶事和技术资料等；
列举前两项归类核对
-/
def check_c36883064121_27 : Rule :=
  ⟨"档案包括下列资料", .member, "普查获取的资料", "有关保护对象的文化艺术特征、历史特征、历史沿革、历史事件、名人轶事和技术资料等"⟩
theorem rule_c36883064121_27 (e : Evidence) (i : Position) :
    review check_c36883064121_27 e i = .listed ↔
    e.applies check_c36883064121_27 i (words check_c36883064121_27 i) = .yes ∧
    e.fact check_c36883064121_27 i (words check_c36883064121_27 i) = .yes :=
  positive_iff check_c36883064121_27 e i
example : tests check_c36883064121_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第二十条（节选）　装饰装修施工应当符合下列扬尘污染防治要求：（一）装饰装修材料应当采取覆盖措施，粉末状材料应当密封存放；（二）机械剔凿作业时应当采取局部覆盖、喷淋等防尘措施；
列举前两项分别核对
-/
def check_d550d5eb17b2_20 : Rule :=
  ⟨"装饰装修施工应当符合下列扬尘污染防治要求", .must, "装饰装修材料应当采取覆盖措施，粉末状材料应当密封存放", "机械剔凿作业时应当采取局部覆盖、喷淋等防尘措施"⟩
theorem rule_d550d5eb17b2_20 (e : Evidence) (i : Position) :
    review check_d550d5eb17b2_20 e i = .fulfilled ↔
    e.applies check_d550d5eb17b2_20 i (words check_d550d5eb17b2_20 i) = .yes ∧
    e.fact check_d550d5eb17b2_20 i (words check_d550d5eb17b2_20 i) = .yes :=
  positive_iff check_d550d5eb17b2_20 e i
example : tests check_d550d5eb17b2_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
