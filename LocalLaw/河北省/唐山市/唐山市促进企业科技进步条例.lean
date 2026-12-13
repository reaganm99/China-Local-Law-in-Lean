import Std

/- 《唐山市促进企业科技进步条例》
唐山市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281c4f795d72
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市促进企业科技进步条例»

/- 原文
第六条　市、县（市）区人民政府应当将科技三项费用列入同级财政预算，每年拨付的比例不低于本级财政总支出的百分之一，并逐步增加，其增长比例应当高于同级财政经常性收入的增长。
市级一般预算安排的科技投入增长幅度应当高于当年地方财政经常性收入增长幅度两个百分点以上。
-/

/- 年度科技经费预算与拨付。预算纳入科技三项费用且实际拨付至少占总支出百分之一，逐步增加并超过同级经常性收入增长；市级一般预算科技投入增长至少高出当年地方财政经常性收入增长两个百分点 -/
def technologyBudgetCompliant (inBudget increases isMunicipal : Bool)
    (funds total : Nat) (fundGrowth revenueGrowth generalTechGrowth : Int) : Bool :=
  inBudget && decide (total ≤ 100 * funds) && increases &&
    decide (revenueGrowth < fundGrowth) &&
    (!isMunicipal || decide (revenueGrowth + 2 ≤ generalTechGrowth))

theorem technologyBudgetBoundaries :
    technologyBudgetCompliant true true true 1 100 4 3 5 = true ∧
    technologyBudgetCompliant true true true 1 100 3 3 5 = false := by
  decide

example : technologyBudgetCompliant true true true 1 100 4 3 4 = false := rfl
example : technologyBudgetCompliant true true false 1 100 4 3 4 = true := rfl

/- 原文
第十七条　企业为验证、补充相关数据，确定完善技术规范或者解决产业化、商品化规模生产关键技术而进行中间试验的，关键设备、测试设备可以加速提取折旧费，具体的折旧年限和折旧方法应当符合国家有关规定并由企业股东大会、经理（厂长）会议批准，同时报财税主管部门备案。
-/

/- 中间试验设备的加速折旧。合目的中间试验的关键设备或测试设备可加速折旧，年限与方法均须合规并经企业内部批准，同时向财税主管部门备案 -/
def acceleratedDepreciation (intermediate validatesOrCompletesData refinesStandards
    resolvesScaleTechnology keyEquipment testEquipment compliantTerm compliantMethod
    internalApproval filed : Bool) : Bool :=
  intermediate && (validatesOrCompletesData || refinesStandards || resolvesScaleTechnology) &&
    (keyEquipment || testEquipment) && compliantTerm && compliantMethod && internalApproval && filed

theorem eligibleDepreciationRequiresFiling
    (trial data standards scale key test term method approval : Bool) :
    acceleratedDepreciation trial data standards scale key test term method approval false = false := by
  simp [acceleratedDepreciation]

example : acceleratedDepreciation true false true false false true true true true true = true := rfl
example : acceleratedDepreciation true true false false true false true false true true = false := rfl

end LocalLaw.«河北省».«唐山市».«唐山市促进企业科技进步条例»
