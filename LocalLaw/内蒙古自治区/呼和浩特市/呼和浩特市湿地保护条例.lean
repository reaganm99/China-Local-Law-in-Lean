import Std

/- 《呼和浩特市湿地保护条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-06-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市湿地保护条例»

/- 原文
第二条　本市行政区域内湿地的保护、利用、修复及相关管理活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
-/

/- 第二条第二款。区分显著生态功能、积水类型以及水田和人工养殖水域、滩涂等除外情形 -/
inductive WetlandSurface where
  | waterloggedLand | waters | tidalFlat | paddy | other
  deriving DecidableEq

def isWetland (surface : WetlandSurface)
    (significantEcology artificial usedForAquaculture perennial seasonal : Bool) : Bool :=
  let isWaterArea := match surface with
    | .waters | .tidalFlat => true
    | _ => false
  let isWetGround := surface == .waterloggedLand || isWaterArea
  significantEcology && (perennial || seasonal) && isWetGround &&
    !(artificial && isWaterArea && usedForAquaculture)

theorem artificialAquacultureWaterExcluded :
    isWetland .waters true true true true false = false := by decide

example : isWetland .waters true true false false true = true := by decide
example : isWetland .paddy true true false true true = false := by decide

/- 原文
第八条　湿地实行分级管理和名录制度。按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地。本市范围内一般湿地分为市级湿地和其他一般湿地。
国家重要湿地、自治区级重要湿地名录的确定和调整，依照国家、自治区有关规定执行。
市级湿地和其他一般湿地名录的确定及调整，分别由市、旗县区人民政府林业草原主管部门会同有关部门提出，经本级人民政府批准后发布，并报自治区人民政府林业草原主管部门备案。
-/

/- 第八条第三款。区分市级湿地与其他一般湿地名录的提出机关及本级批准，并核验发布及备案 -/
inductive GeneralWetlandList where
  | municipal | other

def generalListProcedureComplete (kind : GeneralWetlandList)
    (cityDepartmentProposed countyDepartmentProposed jointlyProposed
     cityApproved countyApproved releasedAfterApproval regionalFiled : Bool) : Bool :=
  let proposed := match kind with
    | .municipal => cityDepartmentProposed
    | .other => countyDepartmentProposed
  let approved := match kind with
    | .municipal => cityApproved
    | .other => countyApproved
  proposed && jointlyProposed && approved && releasedAfterApproval && regionalFiled

theorem countyApprovalRequired :
    generalListProcedureComplete .other true true true true false true true = false := by
  decide

example : generalListProcedureComplete .other false true true false true true true = true := by decide
example : generalListProcedureComplete .municipal true false true true false true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市湿地保护条例»
