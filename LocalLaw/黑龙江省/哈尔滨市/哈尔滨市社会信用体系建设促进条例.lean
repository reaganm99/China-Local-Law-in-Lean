import Std

/- 《哈尔滨市社会信用体系建设促进条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-12-25，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市社会信用体系建设促进条例»

/- 原文
第三十条　对信用状况良好的社会信用主体，有关部门在法定权限范围内采取下列激励措施：
（一）在政府采购、招标投标、财政性资金项目安排、公共资源配置、荣誉评选等活动中，同等条件下列为优先选择对象；
（二）在日常监管中，合理降低抽查比例和频次；
（三）对于从事非营利性的民生工程项目，根据有关规定给予政策支持；
（四）在信用门户网站等媒体宣传推介；
（五）国家、省和市规定的其他激励措施。
-/

/- 各项适用条件。信用良好主体在所列活动中同等条件优先，在法定权限内可获其他激励。 -/
def goodCreditPreference30 (goodCredit competentDepartment statutoryAuthority coveredSelection equalConditions : Bool) : Bool := goodCredit && competentDepartment && statutoryAuthority && coveredSelection && equalConditions
theorem goodCreditPreference30Positive : goodCreditPreference30 true true true true true = true := rfl
example : goodCreditPreference30 true true true true true = true := rfl
example : goodCreditPreference30 true true true true false = false := rfl
def creditSupport30 (goodCredit statutoryAuthority nonprofit livelihood accordingToRules : Bool) : Bool :=
  goodCredit && statutoryAuthority && nonprofit && livelihood && accordingToRules
def generalCreditIncentive30 (goodCredit lawfulAuthority reducedInspection mediaPromotion otherwisePrescribed : Bool) : Bool :=
  goodCredit && lawfulAuthority && (reducedInspection || mediaPromotion || otherwisePrescribed)
example : creditSupport30 true true true true true = true := rfl
example : creditSupport30 true true false true true = false := rfl
example : generalCreditIncentive30 true true true false false = true := rfl
example : generalCreditIncentive30 false true true false false = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市社会信用体系建设促进条例»
