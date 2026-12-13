import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第十五条（节选）　养犬人不得携带犬只进入下列场所：（一）机关、团体、事业单位等办公场所；（二）医院、体育场馆、博物馆、纪念馆、图书馆、影剧院、商场、超市、宾馆、餐馆、车站、农贸市场等公共场所；
按引导语核对前两项禁止事项
-/
def check_dd0c30e2b8cb_15 : Rule :=
  ⟨"养犬人不得携带犬只进入下列场所", .ban, "机关、团体、事业单位等办公场所", "医院、体育场馆、博物馆、纪念馆、图书馆、影剧院、商场、超市、宾馆、餐馆、车站、农贸市场等公共场所"⟩
theorem rule_dd0c30e2b8cb_15 (e : Evidence) (i : Position) :
    review check_dd0c30e2b8cb_15 e i = .prohibited ↔
    e.applies check_dd0c30e2b8cb_15 i (words check_dd0c30e2b8cb_15 i) = .yes ∧
    e.fact check_dd0c30e2b8cb_15 i (words check_dd0c30e2b8cb_15 i) = .yes :=
  positive_iff check_dd0c30e2b8cb_15 e i
example : tests check_dd0c30e2b8cb_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
