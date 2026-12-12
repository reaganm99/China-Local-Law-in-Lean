import Std

/- 《常州市网络餐饮服务食品安全管理若干规定》
常州市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
-/

namespace LocalLaw.«江苏省».«常州市».«常州市网络餐饮服务食品安全管理若干规定»

/- 原文
第二条　本市行政区域内，网络餐饮服务第三方平台提供者（以下简称第三方平台提供者）和入网餐饮服务提供者，利用互联网提供餐饮服务及其监督管理，应当遵守法律、法规、规章和本规定。
本规定所称入网餐饮服务提供者，是指通过第三方平台、自建网站提供餐饮服务的餐饮服务经营者。
-/

/- 常州市行政区域内网络餐饮服务及其监督管理。本市范围内利用互联网提供餐饮服务的第三方平台提供者及入网餐饮服务提供者受本规定调整。餐饮服务经营者可通过第三方平台或自建网站入网。 -/
def onlineFoodOperator (foodOperator thirdPartyPlatform ownWebsite : Bool) : Prop :=
  foodOperator = true ∧ (thirdPartyPlatform = true ∨ ownWebsite = true)

def operatorInScope (inCity foodOperator thirdPartyPlatform ownWebsite : Bool) : Prop :=
  inCity = true ∧ onlineFoodOperator foodOperator thirdPartyPlatform ownWebsite

theorem selfHostedOperatorInScope (thirdPartyPlatform : Bool) :
    operatorInScope true true thirdPartyPlatform true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : operatorInScope true true true false := by
  unfold operatorInScope onlineFoodOperator
  decide

example : ¬ operatorInScope true true false false := by
  unfold operatorInScope onlineFoodOperator
  decide

/- 原文
第八条　入网餐饮服务提供者应当按照产品标识的注意事项或者警示信息等要求，使用符合食品安全标准的容器、餐具、饮具、包装材料；采取防尘遮盖等方式予以妥善贮存，防止污染，确保清洁。
使用一次性容器、餐具、饮具、包装材料的，推行使用可降解产品。
-/

/- 入网餐饮服务提供者使用和贮存容器、餐具、饮具及包装材料。使用时应符合产品标识的相关要求及食品安全标准，并应妥善贮存以防污染、确保清洁。一次性用品另有使用可降解产品的倡导。 -/
def packagingRequirements (followsLabel foodSafe properlyStored : Bool) : Prop :=
  followsLabel = true ∧ foodSafe = true ∧ properlyStored = true

def degradableProductEncouraged (singleUse : Bool) : Prop :=
  singleUse = true

theorem unsafeMaterialsFailRequirements (followsLabel properlyStored : Bool) :
    ¬ packagingRequirements followsLabel false properlyStored := by
  intro h
  cases h.2.1

example : packagingRequirements true true true := by
  unfold packagingRequirements
  decide

example : ¬ packagingRequirements true true false := by
  unfold packagingRequirements
  decide

end LocalLaw.«江苏省».«常州市».«常州市网络餐饮服务食品安全管理若干规定»
