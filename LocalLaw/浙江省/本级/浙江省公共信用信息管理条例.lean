import Std

/- 《浙江省公共信用信息管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2017-09-30，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
-/

namespace LocalLaw.«浙江省».«本级».«浙江省公共信用信息管理条例»

/- 原文
第十条　信息主体的下列信息应当作为基础信息记入其信用档案：
（一）法人和非法人组织（包括个体经济组织）在有关国家机关登记或者注册事项；自然人的姓名、身份证号码、出入境证件号码等身份识别信息；
（二）行政许可信息；
（三）法律、法规、规章规定应当作为基础信息予以归集的其他信息。
-/

/- 基础信用信息归档。分别核对身份登记、行政许可和依法规定的其他基础信息。 -/
def basicEntryRequired (identityRegistration permit otherRequiredByLaw : Bool) : Bool :=
  identityRegistration || permit || otherRequiredByLaw

theorem permitRequiresBasicEntry (identityRegistration otherRequiredByLaw : Bool) :
    basicEntryRequired identityRegistration true otherRequiredByLaw = true := by
  cases identityRegistration <;> rfl

example : basicEntryRequired false false true = true := by decide
example : basicEntryRequired false false false = false := by decide

/- 原文
第二十九条　禁止伪造、变造公共信用信息，禁止违反国家规定获取或者出售公共信用信息。
-/

/- 伪造、变造与违规获取或出售。造假和变造直接落入禁止行为，获取和出售须违反国家规定。 -/
def creditConductProhibited (fabricates alters obtains sells violatesNationalRules : Bool) : Bool :=
  fabricates || alters || ((obtains || sells) && violatesNationalRules)

theorem unlawfulSaleIsProhibited (obtains : Bool) :
    creditConductProhibited false false obtains true true = true := by
  cases obtains <;> rfl

example : creditConductProhibited false true false false false = true := by decide
example : creditConductProhibited false false true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省公共信用信息管理条例»
