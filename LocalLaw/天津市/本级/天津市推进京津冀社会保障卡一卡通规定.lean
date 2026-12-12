import Std

/- 《天津市推进京津冀社会保障卡一卡通规定》
天津市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-09-27
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
-/

namespace LocalLaw.«天津市».«天津市推进京津冀社会保障卡一卡通规定»

/- 原文
第八条　本市与北京市、河北省共同编制京津冀一卡通应用项目清单并实行动态调整，及时向社会公布。
应用项目清单应当包括应用事项、业务场景说明、应用场所、用卡形式等内容。
-/

/- 应用项目清单列明的四类内容。应用项目清单列明应用事项、业务场景说明、应用场所及用卡形式。 -/
def hasRequiredListContents (applicationItem scenarioDescription venue cardForm : Bool) : Bool :=
  applicationItem && scenarioDescription && venue && cardForm

theorem missingCardFormFailsListRequirements :
    hasRequiredListContents true true true false = false := by
  decide

example : hasRequiredListContents true true true true = true := by decide
example : hasRequiredListContents true false true true = false := by decide

/- 原文
第十三条　京津冀社会保障卡持卡人可以凭社会保障卡，在纳入应用项目清单的图书馆、博物馆、旅游景区、公园等文化和旅游场所入馆借阅、入馆参观、入园游览。
-/

/- 凭卡进入列入清单的文化、旅游场所办理所述活动。京津冀社会保障卡持卡人可以凭卡在列入清单的文化和旅游场所入馆借阅、参观或者入园游览。 -/
def meetsCulturalCardAccessConditions (regionalCardPresented venueListed : Bool) : Bool :=
  regionalCardPresented && venueListed

theorem unlistedVenueFailsCardAccessConditions (regionalCardPresented : Bool) :
    meetsCulturalCardAccessConditions regionalCardPresented false = false := by
  cases regionalCardPresented <;> decide

example : meetsCulturalCardAccessConditions true true = true := by decide
example : meetsCulturalCardAccessConditions false true = false := by decide

end LocalLaw.«天津市».«天津市推进京津冀社会保障卡一卡通规定»
