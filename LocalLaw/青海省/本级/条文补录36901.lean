import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十一条（节选）　夫妻离婚后子女随母亲生活的，女方可根据子女的生活、教育等实际需要，要求男方增加抚养费。
增加抚养费的请求权
-/
-- 女方以子女生活、教育等实际需要为据，可向男方提出增加请求。无自动增加的结论。
def increaseRequest_dfad5a081c20_31 (divorced childWithMother actualNeeds : Bool) : Bool :=
  divorced && childWithMother && actualNeeds
theorem rule_dfad5a081c20_31 : increaseRequest_dfad5a081c20_31 true true true = true ∧ increaseRequest_dfad5a081c20_31 false true true = false := by decide
example : increaseRequest_dfad5a081c20_31 true true true = true := by decide
example : increaseRequest_dfad5a081c20_31 false true true = false := by decide
example : increaseRequest_dfad5a081c20_31 true false true = false := by decide
example : increaseRequest_dfad5a081c20_31 true true false = false := by decide

end LocalLaw.Supplement
