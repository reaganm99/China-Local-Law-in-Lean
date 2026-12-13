import Std

/- 《天津市城市道路管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
-/

namespace LocalLaw.«天津市».«本级».«天津市城市道路管理条例»

/- 原文
第十一条　城市道路建设资金采取政府和社会投资、国内外贷款、国有土地使用权有偿出让、发行债券等多种渠道筹措。
-/

/- 城市道路筹资渠道。城市道路建设资金可经投资、贷款、土地使用权有偿出让、债券等筹集 -/
def urbanRoadFundingChannels (urbanRoadConstruction governmentOrSocialInvestment loan paidLandUseGrant bond : Bool) : Bool :=
  urbanRoadConstruction && (governmentOrSocialInvestment || loan || paidLandUseGrant || bond)

theorem urbanRoadFundingChannelsBoundary :
    urbanRoadFundingChannels true true true true true = true ∧ urbanRoadFundingChannels false true true true true = false := by decide

example : urbanRoadFundingChannels true true true true true = true := by decide
example : urbanRoadFundingChannels false true true true true = false := by decide

/- 原文
第二十一条　城市道路管理部门设置监察管理队伍，依法行使道路设施、桥梁设施管理职能。
-/

/- 道路管理部门的监察职责。设置监察队伍并依法履行道路桥梁设施管理 -/
def urbanRoadInspectionMandate (urbanRoadAuthority inspectorateEstablished roadFacility bridgeFacility lawfulManagement : Bool) : Bool :=
  urbanRoadAuthority && inspectorateEstablished && (roadFacility || bridgeFacility) && lawfulManagement

theorem urbanRoadInspectionMandateBoundary :
    urbanRoadInspectionMandate true true true true true = true ∧ urbanRoadInspectionMandate true true true true false = false := by decide

example : urbanRoadInspectionMandate true true true true true = true := by decide
example : urbanRoadInspectionMandate true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市城市道路管理条例»
