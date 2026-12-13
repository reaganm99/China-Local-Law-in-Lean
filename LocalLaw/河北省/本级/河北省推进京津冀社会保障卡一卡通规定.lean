import Std

/- 《河北省推进京津冀社会保障卡一卡通规定》
河北省人民代表大会常务委员会 · 索引公布日 2024-09-25，施行日 2024-09-25
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
-/

namespace LocalLaw.«河北省».«本级».«河北省推进京津冀社会保障卡一卡通规定»

/- 原文
第十三条　京津冀社会保障卡持卡人可以凭社会保障卡，在纳入应用项目清单的图书馆、博物馆、旅游景区、公园等文化和旅游场所入馆借阅、入馆参观、入园游览。
-/

/- 凭卡使用清单内的文化和旅游场所服务。京津冀社会保障卡持卡人须凭卡，场所须纳入应用项目清单，方可适用本条所列文化和旅游服务 -/
def canUseVenueService (regionalCardholder cardPresented venueListed : Bool) : Bool :=
  regionalCardholder && cardPresented && venueListed

theorem presentedCardStillRequiresListedVenue (venueListed : Bool) :
    canUseVenueService true true venueListed = venueListed := rfl

example : canUseVenueService true true true = true := rfl
example : canUseVenueService true true false = false := rfl
example : canUseVenueService true false true = false := rfl

/- 原文
第十七条　国家和本省确定应当使用社会保障卡的领域，不再发放功能重复的民生服务卡（码）。国家另有发卡（码）要求的，按照规定实现融合使用，推动多卡集成、多码融合、一码通用。
-/

/- 停止重复发卡和国家另有发卡要求时的处理。在确定使用社会保障卡的领域，不再发放功能重复的民生服务卡或码。有国家另行发卡或发码要求时，按规定融合使用 -/
inductive IssuanceRule where
  | integrateAsPrescribed
  | discontinueDuplicate
  | neitherSpecified
  deriving DecidableEq

def article17Rule (designatedField duplicateFunctions nationalIssuanceRequired : Bool) :
    IssuanceRule :=
  if nationalIssuanceRequired then .integrateAsPrescribed
  else if designatedField && duplicateFunctions then .discontinueDuplicate
  else .neitherSpecified

theorem nationalRequirementTakesPrecedenceForDuplicateFunctions (designatedField : Bool) :
    article17Rule designatedField true true = .integrateAsPrescribed := rfl

example : article17Rule true true false = .discontinueDuplicate := rfl
example : article17Rule true true true = .integrateAsPrescribed := rfl
example : article17Rule true false false = .neitherSpecified := rfl
example : article17Rule false true false = .neitherSpecified := rfl

end LocalLaw.«河北省».«本级».«河北省推进京津冀社会保障卡一卡通规定»
