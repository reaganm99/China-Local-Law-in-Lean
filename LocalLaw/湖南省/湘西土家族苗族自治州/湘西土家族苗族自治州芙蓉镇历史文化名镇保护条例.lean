import Std

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例»

/- 原文
第四条　县人民政府负责组织编制芙蓉镇历史文化名镇保护规划（以下简称保护规划），报省人民政府审批。
县人民政府负责芙蓉镇历史文化名镇保护规划的实施。
任何单位和个人不得擅自修改、变更或者不执行已通过的保护规划，确需调整或者变更的，应当按照原批准程序报批。
-/

/- 已通过的芙蓉镇历史文化名镇保护规划。确需调整或者变更时，应按原批准程序报批。 -/
def meetsPlanRevisionProcedure (revisionNecessary submitted originalProcedure : Bool) : Bool :=
  !revisionNecessary || (submitted && originalProcedure)

theorem originalApprovalProcedureRequired :
    meetsPlanRevisionProcedure true true false = false := by decide

example : meetsPlanRevisionProcedure true true true = true := by decide
example : meetsPlanRevisionProcedure true false true = false := by decide

/- 原文
第七条　建设控制地带内实行以下保护措施：
（一）新建建筑、改建建筑建筑形式应当严格按照保护规划要求进行新建、改建，与传统建筑的风貌相协调，并依法履行报批手续；
（二）新建、改建建筑高度、层数应当符合保护规划的要求，与传统风貌不协调的建筑，应当改造外观与历史风貌相协调，与核心保护范围有对景关系的建筑，应当控制其体量、色彩、材质，保证景观连续性；
（三）保护规划规定的其它保护措施。
-/

/- 建设控制地带内新建、改建建筑的第一项及第二项风貌措施。建筑形式、高度、层数应符合保护规划，并依法报批。传统风貌协调要求与对景建筑的体量、色彩、材质及景观连续性要求共同适用。 -/
def meetsConstructionControlMeasures
    (formConforms approvalFiled heightConforms floorCountConforms
      initiallyCompatible exteriorMadeCompatible facesCoreArea
      volumeControlled colorControlled materialsControlled landscapeContinuous : Bool) : Bool :=
  formConforms && approvalFiled && heightConforms && floorCountConforms &&
    (initiallyCompatible || exteriorMadeCompatible) &&
    (!facesCoreArea ||
      (volumeControlled && colorControlled && materialsControlled && landscapeContinuous))

theorem viewControlsRequiredForFacingBuildings :
    meetsConstructionControlMeasures
      true true true true true false true true true false true = false := by decide

example : meetsConstructionControlMeasures
    true true true true false true true true true true true = true := by decide
example : meetsConstructionControlMeasures
    true true true true false false false false false false false = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例»
