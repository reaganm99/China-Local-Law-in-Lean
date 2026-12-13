import Std

/- 《辽宁省司法鉴定条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省司法鉴定条例»

/- 原文
第二十一条　人民法院、人民检察院、公安机关等办案机关（以下简称委托人）应当完善鉴定机构选择和委托程序。对本条例规定的司法鉴定事项有争议，委托人需要委托司法鉴定的，应当在纳入司法行政部门编制的鉴定机构、鉴定人名册中进行选择。
-/

/- 第二句名册选择义务。条例规定的鉴定事项有争议且需要委托鉴定时，应从名册中选择。 -/
def meetsRosterRequirement (disputedCoveredItem needsCommission listed : Bool) : Bool :=
  !(disputedCoveredItem && needsCommission) || listed

theorem activeRosterRequirement (listed : Bool) :
    meetsRosterRequirement true true listed = listed := rfl

example : meetsRosterRequirement true true true = true := by decide
example : meetsRosterRequirement true true false = false := by decide
example : meetsRosterRequirement true false false = true := by decide

/- 原文
第二十九条　有下列情形之一的，鉴定机构可以根据委托人的要求进行补充鉴定:\
（一）原委托鉴定事项有遗漏；\
（二）委托人就原委托鉴定事项提供新的鉴定材料；\
（三）需要补充鉴定的其他情形。\
补充鉴定是原委托鉴定的组成部分，一般应当由原鉴定人进行。
-/

/- 第一款补充鉴定条件。有委托人要求且存在遗漏、新材料或其他需要补充鉴定的情形时，可以补充鉴定。 -/
def maySupplement (requested omitted newMaterial otherGround : Bool) : Bool :=
  requested && (omitted || newMaterial || otherGround)

theorem omissionAllowsSupplement (newMaterial otherGround : Bool) :
    maySupplement true true newMaterial otherGround = true := rfl

example : maySupplement true false true false = true := by decide
example : maySupplement false true false false = false := by decide
example : maySupplement true false false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省司法鉴定条例»
