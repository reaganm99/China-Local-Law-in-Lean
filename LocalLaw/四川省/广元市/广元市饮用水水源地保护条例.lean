import Std

/- 《广元市饮用水水源地保护条例》
广元市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
-/

namespace LocalLaw.«四川省».«广元市».«广元市饮用水水源地保护条例»

/- 原文
第十五条　地表水型饮用水水源一级保护区水质，适用国家《地表水环境质量标准》Ⅱ类标准；二级保护区和准保护区水质，适用国家《地表水环境质量标准》Ⅲ类水质标准。
地下水型饮用水水源一级保护区、二级保护区和准保护区水质，适用国家《地下水质量标准》Ⅲ类水质标准。
-/

/- 各类水源保护区适用的水质标准。地表水型一级适用地表水Ⅱ类，二级和准保护区适用地表水Ⅲ类，地下水型各区划适用地下水Ⅲ类 -/
inductive ProtectionZone where
  | primary | secondary | buffer

inductive QualityStandard where
  | surfaceII | surfaceIII | groundwaterIII
  deriving DecidableEq

def applicableQualityStandard (groundwater : Bool) (zone : ProtectionZone) : QualityStandard :=
  if groundwater then .groundwaterIII
  else match zone with
    | .primary => .surfaceII
    | .secondary | .buffer => .surfaceIII

theorem groundwaterQualityStandard (zone : ProtectionZone) :
    applicableQualityStandard true zone = .groundwaterIII := rfl

example : applicableQualityStandard false .primary = .surfaceII := by decide
example : applicableQualityStandard false .buffer ≠ .surfaceII := by decide

/- 原文
第十九条　地表水饮用水水源准保护区内，应当遵守下列规定：
（一）禁止新建和扩建对水体污染严重的建设项目，改建建设项目不得增加排污量；
（二）禁止破坏湿地、毁林开荒以及非更新性、非抚育性砍伐和破坏饮用水水源涵养林、护岸林和其他植被；
（三）禁止使用动植物、畜禽粪便等窝料诱饵进行垂钓活动；
（四）禁止使用炸药、毒药、电具等捕杀各种水生动物；
（五）禁止使用农药；
（六）禁止丢弃农药、农药包装物或者清洗施药器械；
（七）禁止建设规模化畜禽养殖场（小区）；
（八）法律、法规禁止的其他行为。
-/

/- 地表水饮用水水源准保护区的建设项目。禁止新建、扩建严重污染水体的项目，改建项目不得增加排污量 -/
def bufferProjectProhibited (newOrExpanded seriousPollution reconstructed moreDischarge : Bool) : Bool := (newOrExpanded && seriousPollution) || (reconstructed && moreDischarge)

theorem bufferProjectProhibitedConditions (newOrExpanded seriousPollution reconstructed moreDischarge : Bool) :
    bufferProjectProhibited newOrExpanded seriousPollution reconstructed moreDischarge = ((newOrExpanded && seriousPollution) || (reconstructed && moreDischarge)) := rfl

example : bufferProjectProhibited false false true true = true := by decide
example : bufferProjectProhibited true false false false = false := by decide

/- 原文
第四十四条　负责饮用水水源地保护的部门或者机构以及其他有关部门不依法履行本条例规定的职责，对直接负责的主管人员和其他直接责任人员依法予以处理。
-/

/- 保护水源地相关部门不依法履职的处理。相关部门不依法履职时，依法处理直接负责的主管人员及其他直接责任人员 -/
def protectionAccountability (coveredUnit failedDuty directSupervisor otherDirectlyResponsible : Bool) : Bool := coveredUnit && failedDuty && (directSupervisor || otherDirectlyResponsible)

theorem protectionAccountabilityConditions (coveredUnit failedDuty directSupervisor otherDirectlyResponsible : Bool) :
    protectionAccountability coveredUnit failedDuty directSupervisor otherDirectlyResponsible = (coveredUnit && failedDuty && (directSupervisor || otherDirectlyResponsible)) := rfl

example : protectionAccountability true true false true = true := by decide
example : protectionAccountability true true false false = false := by decide

end LocalLaw.«四川省».«广元市».«广元市饮用水水源地保护条例»
