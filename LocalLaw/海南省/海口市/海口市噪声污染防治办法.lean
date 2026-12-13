import Std

/- 《海口市噪声污染防治办法》
海口市人民代表大会常务委员会 · 索引公布日 2024-12-06，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
-/

namespace LocalLaw.«海南省».«海口市».«海口市噪声污染防治办法»

/- 原文
第十一条　生态环境行政主管部门会同公安机关根据声环境保护的需要，依法划定禁止机动车行驶和使用喇叭等声响装置的路段和时间，向社会公告，并由公安机关交通管理部门依法设置相关标志、标线。
-/

/- 声环境保护所需的机动车禁行和声响装置禁用管理。生态环境行政主管部门会同公安机关依法划定禁行和禁用的路段、时间并公告，依法设置相关标志及标线由公安机关交通管理部门负责。 -/
def noiseControlProcedureComplete
    (jointLawfulDesignation publicNotice trafficPoliceSigns trafficPoliceMarkings : Bool) :
    Bool :=
  jointLawfulDesignation && publicNotice && trafficPoliceSigns && trafficPoliceMarkings

theorem noise_control_requires_public_notice
    (designation signs markings : Bool) :
    noiseControlProcedureComplete designation false signs markings = false := by
  simp [noiseControlProcedureComplete]

example : noiseControlProcedureComplete true true true true = true := rfl
example : noiseControlProcedureComplete true true true false = false := rfl

end LocalLaw.«海南省».«海口市».«海口市噪声污染防治办法»
