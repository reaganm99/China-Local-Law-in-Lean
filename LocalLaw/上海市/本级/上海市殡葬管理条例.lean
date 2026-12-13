import Std

/- 《上海市殡葬管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-08-22，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
-/

namespace LocalLaw.«上海市».«本级».«上海市殡葬管理条例»

/- 原文
第三条　本市殡葬活动及其管理的原则是：实行火葬，节约殡葬用地，保护环境，公益惠民，弘扬中华民族美德，革除殡葬陋俗，维护逝者尊严，提倡文明节俭办丧事。
-/

/- 管理原则节选。本市殡葬活动及其管理应体现节约用地、环境保护、公益惠民和维护逝者尊严。 -/
def meetsSelectedPrinciples3 (localActivity savesLand protectsEnvironment servesPublic preservesDignity : Bool) : Bool :=
  localActivity && savesLand && protectsEnvironment && servesPublic && preservesDignity

theorem meetsSelectedPrinciples3Positive : meetsSelectedPrinciples3 true true true true true = true := rfl
example : meetsSelectedPrinciples3 true true true true true = true := rfl
example : meetsSelectedPrinciples3 true true false true true = false := rfl

/- 原文
第三十三条　对于违反本条例规定的行为，除依法追究相应的法律责任外，有关部门还应当按照规定将有关失信信息归集至市公共信用信息服务平台，并依法实施信用惩戒措施。
-/

/- 信用信息和信用惩戒。有关部门须按规定归集失信信息至市公共信用信息服务平台并依法实施信用惩戒。 -/
def creditTreatmentComplies33 (violation relevantDepartment lawfulCollection cityPlatform lawfulDiscipline : Bool) : Bool :=
  violation && relevantDepartment && lawfulCollection && cityPlatform && lawfulDiscipline

theorem creditTreatmentComplies33Positive : creditTreatmentComplies33 true true true true true = true := rfl
example : creditTreatmentComplies33 true true true true true = true := rfl
example : creditTreatmentComplies33 true true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市殡葬管理条例»
