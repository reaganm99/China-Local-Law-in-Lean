import Std

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2026-05-28，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国红十字会法》办法»

/- 原文
第二十条　县级以上红十字会应当建立健全信息公开制度，规范信息发布，通过统一的信息公开平台，及时向社会公布捐赠款物的收入和使用等情况，接受捐赠人和社会监督。
涉及国家秘密、商业秘密、个人隐私的信息以及捐赠人、慈善信托的委托人不同意公开的姓名、名称、住所、通讯方式等信息，不得公开。
-/

/- 县级以上红十字会信息公开的禁止情形。国家秘密、商业秘密、个人隐私不得公开；捐赠人或慈善信托委托人不同意公开的姓名、名称、住所、通讯方式等信息也不得公开。 -/
def barredFromDisclosure
    (stateSecret tradeSecret privateInfo donorContact donorObjects trustSettlorContact settlorObjects : Prop) :
    Prop :=
  stateSecret ∨ tradeSecret ∨ privateInfo ∨
    (donorContact ∧ donorObjects) ∨ (trustSettlorContact ∧ settlorObjects)

theorem consentDoesNotRemoveTradeSecretBar
    (stateSecret tradeSecret privateInfo trustContact settlorObjects : Prop)
    (secret : tradeSecret) :
    barredFromDisclosure stateSecret tradeSecret privateInfo True False trustContact settlorObjects :=
  Or.inr (Or.inl secret)

example : barredFromDisclosure False False False False False True True :=
  Or.inr (Or.inr (Or.inr (Or.inr ⟨True.intro, True.intro⟩)))

example : ¬ barredFromDisclosure False False False True False False False := by
  intro h
  rcases h with h | h | h | h | h
  · exact h
  · exact h
  · exact h
  · exact h.2
  · exact h.1

/- 原文
第二十二条　县级以上人民政府及其市场监督管理等有关主管部门应当在各自职责范围内，对红十字标志和名称的使用实施监督管理。
任何组织或者个人未按规定经红十字会授权不得使用红十字标志、名称以及相近似的标志、名称。
-/

/- 红十字标志和名称以及近似标志和名称的使用。组织或者个人使用红十字标志、名称或近似标志、名称，须按规定经红十字会授权。 -/
def barredUse (emblem name similarEmblem similarName authorized : Prop) : Prop :=
  (emblem ∨ name ∨ similarEmblem ∨ similarName) ∧ ¬ authorized

theorem unauthorizedSimilarNameIsBarred (emblem name similarEmblem similarName authorized : Prop)
    (usesSimilarName : similarName) (noAuthorization : ¬ authorized) :
    barredUse emblem name similarEmblem similarName authorized :=
  ⟨Or.inr (Or.inr (Or.inr usesSimilarName)), noAuthorization⟩

example : barredUse False False False True False :=
  unauthorizedSimilarNameIsBarred False False False True False True.intro id

example : ¬ barredUse False False False True True := by
  intro h
  exact h.2 True.intro

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国红十字会法》办法»
