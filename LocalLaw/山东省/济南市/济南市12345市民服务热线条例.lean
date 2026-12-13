import Std

/- 《济南市12345市民服务热线条例》
济南市人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
-/

namespace LocalLaw.«山东省».«济南市».«济南市12345市民服务热线条例»

/- 原文
第三条　自然人、法人或者其他组织使用12345市民服务热线，对涉及本市行政区域内的社会治理和公共服务提出咨询、求助、建议、投诉、举报等事项（以下称热线事项），依法由有关机关和单位处理的活动以及相关热线管理工作，适用本条例。
-/

/- 热线事项处理活动。通过热线提出涉及本市社会治理或公共服务的事项，由有关机关和单位依法处理的活动适用本条例。 -/
def hotlineHandlingCovered (viaHotline localMatter governance publicService lawfulHandling : Bool) : Bool :=
  viaHotline && localMatter && (governance || publicService) && lawfulHandling

theorem coveredHotlineHandling (governance publicService : Bool) :
    hotlineHandlingCovered true true governance publicService true =
      (governance || publicService) := by
  cases governance <;> cases publicService <;> decide

example : hotlineHandlingCovered true true false true true = true := by decide
example : hotlineHandlingCovered true false true true true = false := by decide

/- 原文
第十条　对市民服务热线工作中涉及的国家秘密、商业秘密、个人隐私及有关个人信息，有关单位和人员应当履行保密义务，不得泄露。
-/

/- 热线工作保密义务。有关单位和人员应对热线工作涉及的国家秘密、商业秘密、个人隐私及有关个人信息保密。 -/
def hotlineConfidential (inHotlineWork stateSecret tradeSecret privacy personalInfo : Bool) : Bool :=
  inHotlineWork && (stateSecret || tradeSecret || privacy || personalInfo)

theorem tradeSecretProtected : hotlineConfidential true false true false false = true := by
  decide

example : hotlineConfidential true false false false true = true := by decide
example : hotlineConfidential true false false false false = false := by decide

/- 原文
第三十条　经市人民政府办公厅协调仍不能解决或者反复提出、久拖不决的热线事项，应当提交市人民政府常务会议研究处理。
-/

/- 提交市政府常务会议。经市政府办公厅协调仍不能解决，或者反复提出且久拖不决的热线事项应提交常务会议。 -/
def mustSubmitHotlineMatter (officeCoordinated unresolved repeatedlyRaised longPending : Bool) : Bool :=
  (officeCoordinated && unresolved) || (repeatedlyRaised && longPending)

theorem unresolvedAfterCoordinationSuffices (repeatedlyRaised longPending : Bool) :
    mustSubmitHotlineMatter true true repeatedlyRaised longPending = true := by
  rfl

example : mustSubmitHotlineMatter false true true true = true := by decide
example : mustSubmitHotlineMatter false true true false = false := by decide

end LocalLaw.«山东省».«济南市».«济南市12345市民服务热线条例»


/- 《济南市12345市民服务热线条例》
济南市人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
-/

namespace LocalLaw.«山东省».«济南市».«济南市12345市民服务热线条例».Extra15

/- 原文
第十五条　来电人对其提出的热线事项的办理进度和办理结果享有知情权，但依照法律规定涉及国家秘密、商业秘密、他人隐私的除外。
-/

/- 全文。来电人有权知道自己事项进展结果，国家秘密、商业秘密、他人隐私除外。 -/
def hotlineKnowledgeRight15 (caller ownHotlineMatter progress result stateSecret tradeSecret anotherPersonPrivacy : Bool) : Bool := caller && ownHotlineMatter && (progress || result) && !(stateSecret || tradeSecret || anotherPersonPrivacy)
theorem hotlineKnowledgeRight15Positive : hotlineKnowledgeRight15 true true false true false false false = true := rfl
example : hotlineKnowledgeRight15 true true false true false false false = true := rfl
example : hotlineKnowledgeRight15 true true false true false false true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市12345市民服务热线条例».Extra15
