import Std

/- 《绍兴黄酒保护和发展条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2021-08-09，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴黄酒保护和发展条例»

/- 原文
第十四条　从事绍兴黄酒生产经营活动，禁止下列行为:
（一）在地理标志产品绍兴酒酿制中添加工业酶制剂的；
（二）冒用或者伪造地理标志专用标志的；
（三）未经许可在产品包装上使用与证明商标相同或近似的商标的；
（四）违反食品标识管理规定，以虚标酒龄、冒用绍兴黄酒酿制技艺等方式欺骗、误导消费者的；
（五）其他违反法律、法规的行为。
-/

/- 第三项包装商标。绍兴黄酒生产经营活动中，禁止未经许可在产品包装上使用与证明商标相同或近似的商标 -/
def packagingMarkProhibited
    (inShaoxingWineBusiness onPackaging licensed identical similar : Bool) : Bool :=
  inShaoxingWineBusiness && onPackaging && !licensed && (identical || similar)

theorem unlicensedPackagingMarkProhibited (identical similar : Bool) :
    packagingMarkProhibited true true false identical similar =
      (identical || similar) := by
  cases identical <;> cases similar <;> decide

example : packagingMarkProhibited true true false false true = true := by decide
example : packagingMarkProhibited true true true true false = false := by decide
example : packagingMarkProhibited true false false true false = false := by decide

/- 原文
第二十五条　市场监督管理部门对地理标志产品绍兴酒的产地范围、产品名称、产品质量特色、产品的标准符合性、专用标志使用等方面进行日常监督管理。
获准使用地理标志专用标志的绍兴黄酒生产企业，有以下情形之一的，市场监督管理部门应当依法提请停止其专用标志使用资格，并予以公告:
（一）未按照相应标准、管理规范组织生产的；
（二）存在制假、售假等重大违法行为的；
（三）企业因解散、宣告破产等情形终止的；
（四）两年内未在受保护的地理标志产品上使用专用标志的；
（五）其他依法应当停止其使用资格的情形。
-/

/- 第二款提请停止资格并公告。获准使用专用标志的绍兴黄酒生产企业满足五类触发情形中任一项时，市场监督管理部门应当依法提请停止资格并公告 -/
def mustRequestStopAndAnnounce
    (authorizedProducer noncompliantProduction seriousViolation enterpriseEnded
      unusedWithinTwoYears otherStatutoryGround : Bool) : Bool :=
  authorizedProducer &&
    (noncompliantProduction || seriousViolation || enterpriseEnded ||
      unusedWithinTwoYears || otherStatutoryGround)

theorem twoYearNonuseSufficesForRequestAndNotice :
    mustRequestStopAndAnnounce true false false false true false = true := by
  decide

example : mustRequestStopAndAnnounce true false false true false false = true := by decide
example : mustRequestStopAndAnnounce true false false false false false = false := by decide
example : mustRequestStopAndAnnounce false false false false true false = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴黄酒保护和发展条例»
