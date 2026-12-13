import Std

/- 《辽宁省节约能源条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省节约能源条例»

/- 原文
第八条　对政府投资固定资产项目的，建设单位在报送项目可行性研究报告前，需取得节能审查机关出具的节能审查意见。对企业投资固定资产项目的，建设单位需在开工建设前取得节能审查机关出具的节能审查意见。
未按国家规定进行节能审查，或者节能审查未通过的项目，建设单位不得开工建设，已经建成的不得投入生产、使用。
-/

/- 固定资产项目开工和建成后投入生产、使用。项目未按国家规定审查或者审查未通过时不得开工，建成时不得投入生产、使用 -/
def startBarred (reviewCompliant passed : Bool) : Bool :=
  !reviewCompliant || !passed

def operationBarred (completed reviewCompliant passed : Bool) : Bool :=
  completed && startBarred reviewCompliant passed

theorem completedProjectCannotEnterUseAfterFailedReview (reviewCompliant : Bool) :
    operationBarred true reviewCompliant false = true := by
  simp [operationBarred, startBarred]

example : operationBarred true false true = true := by decide
example : operationBarred true true true = false := by decide

/- 原文
第十条　省人民政府发展和改革部门会同有关部门根据国家公布的主要用能设备能效指标和单位产品能耗指标，制定我省主要用能设备能效指标和单位产品能耗指标，并根据科学技术发展水平适时进行调整。
企业生产的用能产品达不到国家强制性能效标准和单位产品能耗超过国家、省规定的限额指标的；或者生产过程中单位产品能耗超过国家、省规定的限额指标的，应当责令限期治理。限期治理由县级以上人民政府管理节能工作部门按照国务院规定的权限决定。
-/

/- 第二款限期治理的触发条件。企业生产的用能产品同时不达强制能效标准且超单位产品能耗限额，或生产过程单位产品超限时责令限期治理 -/
def correctionDue (productBelowEfficiency productAboveLimit processAboveLimit : Bool) : Bool :=
  (productBelowEfficiency && productAboveLimit) || processAboveLimit

theorem processOverageTriggersCorrection (productBelowEfficiency productAboveLimit : Bool) :
    correctionDue productBelowEfficiency productAboveLimit true = true := by
  simp [correctionDue]

example : correctionDue false false true = true := by decide
example : correctionDue true false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省节约能源条例»
