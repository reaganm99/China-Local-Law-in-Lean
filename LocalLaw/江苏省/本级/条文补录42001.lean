import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十三条（节选）　利用财政资金育成或者引进的新种质、新品种，育种者或者引进者应当向省种质资源库（圃）送交适量种质材料登记保存。
省级种质资源登记义务
-/
-- 省级种质资源登记义务。限财政资金育成或引进新种质新品种的育种者或引进者，不处理数量。
def registerPlantMaterial_29db3561825c_13 (publiclyFunded newVarietyOrResource bred introduced : Bool)  : Bool :=
  publiclyFunded && newVarietyOrResource && (bred || introduced)
theorem rule_29db3561825c_13 : registerPlantMaterial_29db3561825c_13 true true true false = true ∧ registerPlantMaterial_29db3561825c_13 true true false false = false := by decide
example : registerPlantMaterial_29db3561825c_13 true true true false = true := by decide
example : registerPlantMaterial_29db3561825c_13 true true false true = true := by decide
example : registerPlantMaterial_29db3561825c_13 true true false false = false := by decide
example : registerPlantMaterial_29db3561825c_13 false true true false = false := by decide
example : registerPlantMaterial_29db3561825c_13 true false true false = false := by decide

end LocalLaw.Supplement
