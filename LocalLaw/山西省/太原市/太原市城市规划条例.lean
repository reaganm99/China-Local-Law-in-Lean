import Std

/- 《太原市城市规划条例》
太原市人民代表大会常务委员会 · 施行日 2004-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市规划条例»

/- 原文
第十五条　按照城市规划建成的地区，未经规划调整，不得插建、改建和扩建。
-/

/- 依城市规划建成地区的建设活动。在此类地区未经规划调整，不得插建、改建或扩建 -/
def plannedAreaWorkProhibited (builtAsPlanned adjusted infill remodel extend : Bool) : Bool :=
  builtAsPlanned && !adjusted && (infill || remodel || extend)

theorem unadjustedPlannedAreaAnyCoveredWork (infill remodel extend : Bool) :
    plannedAreaWorkProhibited true false infill remodel extend =
      (infill || remodel || extend) := by
  rfl

example : plannedAreaWorkProhibited true false false true false = true := by decide
example : plannedAreaWorkProhibited true true false true false = false := by decide

/- 原文
第三十五条　建设单位或者个人在取得建设工程规划许可证和有关批准文件后，方可按照批准内容申请办理工程招投标和施工许可手续。
-/

/- 按批准内容申请工程招投标或施工许可手续的证件前提。建设工程规划许可证和有关批准文件均须取得 -/
def applicationDocumentsReady (planningPermit otherApprovals : Bool) : Bool :=
  planningPermit && otherApprovals

theorem eitherDocumentAloneInsufficient :
    applicationDocumentsReady true false = false ∧
      applicationDocumentsReady false true = false := by decide

example : applicationDocumentsReady true true = true := by decide
example : applicationDocumentsReady false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市城市规划条例»


/- 《太原市城市规划条例》
太原市人民代表大会常务委员会 · 施行日 2004-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市规划条例».Extra48

/- 原文
第四十八条　擅自改变临时建设使用性质和进行出租、转让、交换、买卖、赠与的，其建筑物、构筑物或者其他设施予以拆除。
-/

/- 全文。临时建设擅改使用性质并实施出租、转让、交换、买卖或赠与的，设施予以拆除。 -/
def temporaryDevelopmentRemoval48 (temporaryBuildingOrFacility unauthorizedUseChange rental transfer exchange sale gift : Bool) : Bool := temporaryBuildingOrFacility && unauthorizedUseChange && (rental || transfer || exchange || sale || gift)
theorem temporaryDevelopmentRemoval48Positive : temporaryDevelopmentRemoval48 true true false false false true false = true := rfl
example : temporaryDevelopmentRemoval48 true true false false false true false = true := rfl
example : temporaryDevelopmentRemoval48 false true false false false true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市城市规划条例».Extra48
