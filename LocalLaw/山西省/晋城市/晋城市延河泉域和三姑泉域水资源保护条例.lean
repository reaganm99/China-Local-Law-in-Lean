import Std

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
晋城市人民代表大会常务委员会 · 索引公布日 2022-12-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市延河泉域和三姑泉域水资源保护条例»

/- 原文
第二十二条　在泉域保护范围内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向当地县（市、区）人民政府水行政主管部门备案。勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位和个人不得擅自将勘探孔变更为水源井。
水行政主管部门协助自然资源主管部门对泉域内地质勘探进行监督。
-/

/- 泉域保护范围内水文地质勘探的许可、备案及勘探后封孔。须持自然资源主管部门颁发的勘查许可证并向当地县级水行政主管部门备案；勘探结束后，对无需保留的钻孔须限期封闭 -/
def explorationFormalities (holdsLicense filedWithLocalWaterAuthority : Bool) : Bool :=
  holdsLicense && filedWithLocalWaterAuthority

def closureRequired (explorationEnded retainedForMonitoringOrExperiments : Bool) : Bool :=
  explorationEnded && !retainedForMonitoringOrExperiments

theorem completedExplorationRequiresClosure
    (holdsLicense filedWithLocalWaterAuthority : Bool)
    (h : explorationFormalities holdsLicense filedWithLocalWaterAuthority = true) :
    holdsLicense = true ∧ filedWithLocalWaterAuthority = true ∧
      closureRequired true false = true := by
  cases holdsLicense <;> cases filedWithLocalWaterAuthority <;>
    simp_all [explorationFormalities, closureRequired]

example : explorationFormalities true true = true ∧ closureRequired true false = true := by decide
example : explorationFormalities true false = false ∧ closureRequired true true = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市延河泉域和三姑泉域水资源保护条例»
