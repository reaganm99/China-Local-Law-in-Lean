import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第二十五条（节选）　生活垃圾分类投放管理责任人履行以下职责：（一）建立生活垃圾分类日常管理制度，并接受城市管理主管部门的监督检查；（二）配置、更换、清洁收集容器，维护生活垃圾分类设施；
列举前两项归类核对
-/
def check_7f6cc3eec192_25 : Rule :=
  ⟨"生活垃圾分类投放管理责任人履行以下职责", .member, "建立生活垃圾分类日常管理制度，并接受城市管理主管部门的监督检查", "配置、更换、清洁收集容器，维护生活垃圾分类设施"⟩
theorem rule_7f6cc3eec192_25 (e : Evidence) (i : Position) :
    review check_7f6cc3eec192_25 e i = .listed ↔
    e.applies check_7f6cc3eec192_25 i (words check_7f6cc3eec192_25 i) = .yes ∧
    e.fact check_7f6cc3eec192_25 i (words check_7f6cc3eec192_25 i) = .yes :=
  positive_iff check_7f6cc3eec192_25 e i
example : tests check_7f6cc3eec192_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
