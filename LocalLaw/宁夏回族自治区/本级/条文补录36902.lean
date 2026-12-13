import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第十一条（节选）　对共同生活的家庭成员人均收入低于当地最低生活保障标准，且符合当地最低生活保障家庭财产状况规定的宁夏户籍家庭，给予最低生活保障。
最低生活保障给付条件
-/
-- 适用本条须同时满足地域、收入与财产条件。收入仅按共同生活成员核算，等于标准不算低于。
def ningxiaMinimum_719fa6e5c2d3_11 (ningxiaRegistration perCapitaStrictlyBelow localAssetsPass : Bool) : Bool :=
  ningxiaRegistration && perCapitaStrictlyBelow && localAssetsPass
theorem rule_719fa6e5c2d3_11 : ningxiaMinimum_719fa6e5c2d3_11 true true true = true ∧ ningxiaMinimum_719fa6e5c2d3_11 true true false = false := by decide
example : ningxiaMinimum_719fa6e5c2d3_11 true true true = true := by decide
example : ningxiaMinimum_719fa6e5c2d3_11 true true false = false := by decide
example : ningxiaMinimum_719fa6e5c2d3_11 true false true = false := by decide
example : ningxiaMinimum_719fa6e5c2d3_11 false true true = false := by decide

end LocalLaw.Supplement
