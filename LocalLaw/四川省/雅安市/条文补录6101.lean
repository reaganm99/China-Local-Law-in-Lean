import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第二十四条（节选）　市、县（区）人民政府应当鼓励和支持蒙顶山茶生产经营者开展下列活动：（一）进行茶叶加工技术创新、茶饮品牌建设和茶产品精深加工；（二）开发与蒙顶山茶有关的文创产品、旅游产品、文化服务；
列举前两项分别核对
-/
def check_38cd5cd7c107_24 : Rule :=
  ⟨"市、县（区）人民政府应当鼓励和支持蒙顶山茶生产经营者开展下列活动", .must, "进行茶叶加工技术创新、茶饮品牌建设和茶产品精深加工", "开发与蒙顶山茶有关的文创产品、旅游产品、文化服务"⟩
theorem rule_38cd5cd7c107_24 (e : Evidence) (i : Position) :
    review check_38cd5cd7c107_24 e i = .fulfilled ↔
    e.applies check_38cd5cd7c107_24 i (words check_38cd5cd7c107_24 i) = .yes ∧
    e.fact check_38cd5cd7c107_24 i (words check_38cd5cd7c107_24 i) = .yes :=
  positive_iff check_38cd5cd7c107_24 e i
example : tests check_38cd5cd7c107_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
