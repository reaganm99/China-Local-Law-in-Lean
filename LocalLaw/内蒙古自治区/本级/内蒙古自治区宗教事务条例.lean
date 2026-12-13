import Std

/- 《内蒙古自治区宗教事务条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2019-11-28，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区宗教事务条例»

/- 原文
第十一条　自治区宗教团体可以根据本宗教的需要或者全国性宗教团体的安排，按照规定选派和接收宗教留学人员，其他任何组织或者个人不得选派和接收宗教留学人员。
-/

/- 宗教留学人员的选派和接收。以自治区宗教团体、符合规定及宗教需要或全国性团体安排为条件。 -/
def eligibleForReligiousStudyExchange
    (regionalGroup complies religiousNeed nationalArrangement : Bool) : Bool :=
  regionalGroup && complies && (religiousNeed || nationalArrangement)

theorem nationalArrangementQualifies (religiousNeed : Bool) :
    eligibleForReligiousStudyExchange true true religiousNeed true = true := by
  cases religiousNeed <;> decide

example : eligibleForReligiousStudyExchange true true true false = true := by decide
example : eligibleForReligiousStudyExchange false true true true = false := by decide

/- 原文
第四十七条　宗教活动场所可以为信教公民举行法会、道场、洗礼、婚礼、追思等宗教仪式。
宗教活动场所为信教公民举行宗教婚礼仪式的，结婚双方必须已在婚姻登记机关办理结婚登记。
-/

/- 为信教公民举行宗教婚礼仪式。宗教活动场所举行该仪式须核验结婚双方均已在婚姻登记机关登记。 -/
def weddingRegistrationCondition (firstRegistered secondRegistered : Bool) : Bool :=
  firstRegistered && secondRegistered

theorem unregisteredSpouseFailsWeddingCondition (firstRegistered : Bool) :
    weddingRegistrationCondition firstRegistered false = false := by
  cases firstRegistered <;> decide

example : weddingRegistrationCondition true true = true := by decide
example : weddingRegistrationCondition false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区宗教事务条例»
