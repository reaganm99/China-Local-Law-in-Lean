import Std

/- 《淮安市优化营商环境条例》
淮安市人民代表大会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市优化营商环境条例»

/- 原文
第六条　依法保障市场主体在经济活动中的权利平等、机会平等、规则平等。
市、县（区）人民政府以及有关部门对市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及市场主体经济活动的规章、规范性文件和其他政策措施，应当进行公平竞争审查。
规范市政公用事业特许经营活动，未经公平竞争不得授予经营者特许经营权。
-/

/- 市政公用事业特许经营权。市政公用事业特许经营活动，未经公平竞争不得授予经营者特许经营权。 -/
def concessionGrantBarred (municipalPublicUtility competitiveProcess : Bool) : Bool :=
  municipalPublicUtility && !competitiveProcess

theorem uncompetedMunicipalConcessionIsBarred
    (municipalPublicUtility competitiveProcess : Bool)
    (hUtility : municipalPublicUtility = true) (hProcess : competitiveProcess = false) :
    concessionGrantBarred municipalPublicUtility competitiveProcess = true := by
  simp [concessionGrantBarred, hUtility, hProcess]

example : concessionGrantBarred true false = true := by decide
example : concessionGrantBarred true true = false := by decide
example : concessionGrantBarred false false = false := by decide

/- 原文
第二十六条　建立覆盖市、县（区）、镇（街）、村（社区）四级的政务服务体系，科学规划设置政务服务场所，形成办事服务网络。
市、县（区）政务服务场所应当设置综合服务窗口，提供咨询、引导、绿色通道等服务，解决市场主体和社会公众办事过程中遇到的疑难复杂问题；设置办不成事反映窗口，建立办不成事项会商审查机制，按照统一受理、分类处置、办结回访、分析总结的工作流程闭环管理，对办不成事项，由相关政务服务单位签字确认。
-/

/- 市、县（区）政务服务场所的窗口设置。市、县（区）政务服务场所须同时设置综合服务窗口和办不成事反映窗口。 -/
inductive ServiceLevel where
  | city
  | countyOrDistrict
  | townOrSubdistrict
  | villageOrCommunity

def windowSetupMeetsArticle (level : ServiceLevel) (generalWindow issueWindow : Bool) : Bool :=
  match level with
  | .city | .countyOrDistrict => generalWindow && issueWindow
  | .townOrSubdistrict | .villageOrCommunity => true

theorem generalWindowAloneInsufficient :
    windowSetupMeetsArticle .city true false = false ∧
    windowSetupMeetsArticle .countyOrDistrict true false = false := by decide

example : windowSetupMeetsArticle .countyOrDistrict true true = true := by decide
example : windowSetupMeetsArticle .city false true = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市优化营商环境条例»
