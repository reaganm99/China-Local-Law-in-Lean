import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当为海绵城市建设管理提供以下支持和保障：（一）加强专业人才队伍建设；（二）鼓励、支持开展科学技术研究，推广新技术、新工艺、新材料、新产品；
列举前两项分别核对
-/
def check_5e3af66f11c0_28 : Rule :=
  ⟨"市、县（市、区）人民政府应当为海绵城市建设管理提供以下支持和保障", .must, "加强专业人才队伍建设", "鼓励、支持开展科学技术研究，推广新技术、新工艺、新材料、新产品"⟩
theorem rule_5e3af66f11c0_28 (e : Evidence) (i : Position) :
    review check_5e3af66f11c0_28 e i = .fulfilled ↔
    e.applies check_5e3af66f11c0_28 i (words check_5e3af66f11c0_28 i) = .yes ∧
    e.fact check_5e3af66f11c0_28 i (words check_5e3af66f11c0_28 i) = .yes :=
  positive_iff check_5e3af66f11c0_28 e i
example : tests check_5e3af66f11c0_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
