import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三十三条（节选）　在完善监管法规的前提下，允许自贸试验区内符合条件的金融机构试点发行企业和个人大额可转让存单、开办外币离岸业务，逐步开展商品场外衍生品交易。
试点金融业务的许可条件
-/
-- 核对试点发行列明存单或开办外币离岸业务的共同前提，不处理逐步开展事项。
def appliesTo_8238a70eabf2_33 (regulatoryFrameworkReady insideZone qualifiedInstitution : Bool) : Bool :=
  regulatoryFrameworkReady && insideZone && qualifiedInstitution
theorem rule_8238a70eabf2_33 : appliesTo_8238a70eabf2_33 true true true = true ∧ appliesTo_8238a70eabf2_33 false true true = false := by decide
example : appliesTo_8238a70eabf2_33 true true true = true := by decide
example : appliesTo_8238a70eabf2_33 false true true = false := by decide
example : appliesTo_8238a70eabf2_33 true false true = false := by decide
example : appliesTo_8238a70eabf2_33 true true false = false := by decide

end LocalLaw.Supplement
