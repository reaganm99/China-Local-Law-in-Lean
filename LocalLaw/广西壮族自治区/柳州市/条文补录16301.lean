import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十二条（节选）　柳州螺蛳粉餐饮门店经营者应当遵守以下要求：（一）所用原材料、食品添加剂应当符合国家规定和食品安全要求；（二）用水符合国家规定的生活饮用水卫生标准；
按引导语核对前两项义务
-/
def check_5515cb2c5de3_22 : Rule :=
  ⟨"柳州螺蛳粉餐饮门店经营者应当遵守以下要求", .must, "所用原材料、食品添加剂应当符合国家规定和食品安全要求", "用水符合国家规定的生活饮用水卫生标准"⟩
theorem rule_5515cb2c5de3_22 (e : Evidence) (i : Position) :
    review check_5515cb2c5de3_22 e i = .fulfilled ↔
    e.applies check_5515cb2c5de3_22 i (words check_5515cb2c5de3_22 i) = .yes ∧
    e.fact check_5515cb2c5de3_22 i (words check_5515cb2c5de3_22 i) = .yes :=
  positive_iff check_5515cb2c5de3_22 e i
example : tests check_5515cb2c5de3_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第五十九条（节选）　提请市人民代表大会及其常务委员会审议法规案，应当同时提交以下材料：（一）法规草案文本及其说明，修改地方性法规的，还应当提交修改前后的对照文本。法规草案的说明应当包括制定或者修改地方性法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况；（二）立法指引；
按引导语核对前两项义务
-/
def check_625dff11d637_59 : Rule :=
  ⟨"提请市人民代表大会及其常务委员会审议法规案，应当同时提交以下材料", .must, "法规草案文本及其说明，修改地方性法规的，还应当提交修改前后的对照文本。法规草案的说明应当包括制定或者修改地方性法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况", "立法指引"⟩
theorem rule_625dff11d637_59 (e : Evidence) (i : Position) :
    review check_625dff11d637_59 e i = .fulfilled ↔
    e.applies check_625dff11d637_59 i (words check_625dff11d637_59 i) = .yes ∧
    e.fact check_625dff11d637_59 i (words check_625dff11d637_59 i) = .yes :=
  positive_iff check_625dff11d637_59 e i
example : tests check_625dff11d637_59 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
