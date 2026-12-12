import Std

/- 《绍兴市水资源保护条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市水资源保护条例»

/- 原文
第十三条　市、县（市）人民政府应当按照不同水域特点和确保饮用水安全的要求，依法提出划定一定面积的水域、陆域作为饮用水水源保护区的方案，报省人民政府批准。
市、县（市）人民政府应当按照分级保护的要求在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志。
在饮用水水源一级保护区内，已经建成的与供水设施和保护水源无关的建设项目，由生态环境行政主管部门提出拆除或者关闭方案，报有权限的人民政府依法责令限期拆除或者关闭。
在饮用水水源一级保护区内，除法律、法规规定的禁止行为外，还禁止烧烤、洗澡、使用洗涤剂洗涤或者其他可能污染水域的行为。
-/

/- 第三款已建成建设项目的处置条件。将一级保护区、已经建成以及项目与供水设施和水源保护均无关作为启动该款处置程序的条件 -/
def needsRemovalOrClosureProposal (inPrimaryZone alreadyBuilt
    relatesToSupplyFacilities relatesToSourceProtection : Bool) : Bool :=
  inPrimaryZone && alreadyBuilt && !relatesToSupplyFacilities && !relatesToSourceProtection

theorem sourceProtectionProjectOutsideDisposalRule (inPrimaryZone alreadyBuilt
    relatesToSupplyFacilities : Bool) :
    needsRemovalOrClosureProposal inPrimaryZone alreadyBuilt relatesToSupplyFacilities true =
      false := by
  cases inPrimaryZone <;> cases alreadyBuilt <;> cases relatesToSupplyFacilities <;> rfl

example : needsRemovalOrClosureProposal true true false false = true := rfl
example : needsRemovalOrClosureProposal true false false false = false := rfl
example : needsRemovalOrClosureProposal true true true false = false := rfl

/- 原文
第十六条　在江河、湖泊、水库及其管理范围内禁止下列行为：
（一）向水体或者岸坡倾倒、抛撒、堆放、排放、掩埋工业废物、建筑垃圾、泥浆、渣土、生活垃圾、动物尸体等废弃物；
（二）未经批准新建、扩建、改建排污口，排放未经处理达标的污染物，或者私设暗管偷排污染物；
（三）法律、法规禁止的其他行为。
重点江河、湖泊、水库及其管理范围内除前款禁止的行为外，还禁止下列行为：
（一）新建、扩建排放生产性污染物的工业类建设项目；
（二）新建、扩建规模化畜禽养殖场、养殖小区；
（三）在水域内洗砂，使用饲料、肥料和药物等进行投饵式水产养殖。
重点江河、湖泊、水库及其管理范围由市和县（市、区）人民政府依法划定，并向社会公告。
-/

/- 第二款第一项工业类项目。在重点江河、湖泊、水库及其管理范围内禁止新建、扩建排放生产性污染物的工业类建设项目 -/
inductive ProjectChange where
  | build
  | expand
  | renovate

def industrialProjectProhibited (inKeyWaterScope industrial emitsProductionPollutants : Bool)
    (change : ProjectChange) : Bool :=
  match change with
  | .build | .expand => inKeyWaterScope && industrial && emitsProductionPollutants
  | .renovate => false

theorem pollutantEmittingIndustrialExpansionProhibited (inKeyWaterScope industrial : Bool) :
    industrialProjectProhibited inKeyWaterScope industrial true .expand =
      (inKeyWaterScope && industrial) := by
  cases inKeyWaterScope <;> cases industrial <;> rfl

example : industrialProjectProhibited true true true .build = true := rfl
example : industrialProjectProhibited true true false .expand = false := rfl
example : industrialProjectProhibited false true true .expand = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴市水资源保护条例»
