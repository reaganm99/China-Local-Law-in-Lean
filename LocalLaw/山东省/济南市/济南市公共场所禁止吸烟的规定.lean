import Std

/- 《济南市公共场所禁止吸烟的规定》
济南市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840056c7f81
-/

namespace LocalLaw.«山东省».«济南市».«济南市公共场所禁止吸烟的规定»

/- 原文
第二条　本规定适用于历下区、市中区、槐荫区、天桥区及历城区的洪家楼镇、华山镇、王舍人镇、十六里河镇、党家庄镇、遥墙镇的辖区。
前款所列区、镇远离市区的农村，可暂不适用本规定，具体范围由市卫生行政管理部门会同有关区人民政府划定。
-/

/- 地域适用。辖区按列举范围认定，已划入暂不适用范围的偏远农村适用例外。 -/
def appliesInArea (listedJurisdiction designatedException : Bool) : Bool :=
  listedJurisdiction && !designatedException
theorem designatedRuralExceptionExcluded : appliesInArea true true = false := by decide
example : appliesInArea true false = true := by decide
example : appliesInArea false false = false := by decide

/- 原文
第七条　在禁止吸烟的公共场所，公民有权要求吸烟者停止吸烟；有权要求禁止吸烟的公共场所的管理单位履行本规定规定的职责；有权向卫生行政管理部门举报违反本规定的行为。
-/

/- 公民举报权。公民可向卫生行政管理部门举报违反本规定的行为。 -/
def coveredReport (smokeFreePublicPlace violation healthAuthority : Bool) : Bool :=
  smokeFreePublicPlace && violation && healthAuthority
theorem mayReportViolation : coveredReport true true true = true := by decide
example : coveredReport true true true = true := by decide
example : coveredReport true false true = false := by decide

end LocalLaw.«山东省».«济南市».«济南市公共场所禁止吸烟的规定»
