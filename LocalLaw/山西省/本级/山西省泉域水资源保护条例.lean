import Std

/- 《山西省泉域水资源保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
-/

namespace LocalLaw.«山西省».«本级».«山西省泉域水资源保护条例»

/- 原文
第十条　在泉域保护范围内，应当控制利用孔隙裂隙地下水和岩溶地下水开采，限制新建、改建、扩建高耗水的建设项目。
-/

/- 高耗水建设项目限制。泉域保护范围内限制新建、改建、扩建高耗水建设项目 -/
inductive ConstructionChange where
  | newBuild | rebuild | expand | other

def restrictedProject (inProtectedArea highWaterUse : Bool) (change : ConstructionChange) : Bool :=
  inProtectedArea && highWaterUse &&
    match change with
    | .newBuild | .rebuild | .expand => true
    | .other => false

theorem expansionUnderRestriction :
    restrictedProject true true .expand = true := rfl

example : restrictedProject true true .rebuild = true := rfl
example : restrictedProject true false .newBuild = false := rfl
example : restrictedProject false true .expand = false := rfl

/- 原文
第二十三条　在泉域保护范围内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向当地县（市、区）人民政府水行政主管部门备案。勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位和个人不得擅自将勘探孔变更为水源井。
水行政主管部门协助自然资源主管部门对泉域内地质勘探进行监督。
-/

/- 勘探许可与备案。在泉域保护范围内开展水文地质勘探时应同时取得自然资源主管部门颁发的许可证并向当地县级水行政主管部门备案 -/
def explorationDocumentationMet (inProtectedArea hasPermit locallyFiled : Bool) : Bool :=
  !inProtectedArea || (hasPermit && locallyFiled)

theorem explorationNeedsPermitAndFiling (hasPermit locallyFiled : Bool) :
    explorationDocumentationMet true hasPermit locallyFiled = (hasPermit && locallyFiled) := rfl

example : explorationDocumentationMet true true true = true := rfl
example : explorationDocumentationMet true true false = false := rfl
example : explorationDocumentationMet true false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省泉域水资源保护条例»
