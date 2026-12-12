import Std

/- 《连云港市养老服务促进条例》
连云港市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市养老服务促进条例»

/- 原文
第二十二条　对于重点独居老年人，所在社区或者政府购买服务的中标养老服务组织应当无偿提供下列服务：
采取上门探视、电话询问或者视频通话方式对其生活状况进行定期巡访；
上门或者通过视频协助老年人进行生存认证；
提供身体健康状况远程监测服务；
定期提供理发、助浴、家政保洁等上门服务。
-/

/- 定期巡访和生存认证两项。对重点独居老年人提供的两项无偿服务中，定期巡访可以采取上门、电话或视频方式，生存认证协助可以采取上门或视频方式 -/
def freeVisitAndCertificationMet
    (free regular visitingInPerson visitingByPhone visitingByVideo
      certifyingInPerson certifyingByVideo : Bool) : Bool :=
  free && regular && (visitingInPerson || visitingByPhone || visitingByVideo) &&
    (certifyingInPerson || certifyingByVideo)

theorem phoneVisitStillRequiresCertificationSupport (inPerson video : Bool) :
    freeVisitAndCertificationMet true true false true false inPerson video =
      (inPerson || video) := rfl

example : freeVisitAndCertificationMet true true false true false false true = true :=
  by decide
example : freeVisitAndCertificationMet true true false true false false false = false :=
  by decide

/- 原文
第二十七条　市、县（区）人民政府确定的住宅小区配套养老服务用房接收单位或者其委托的基层管理单位，应当通过公开招标、竞争性谈判等方式，将住宅小区的部分配套养老服务用房提供给中央厨房、社区食堂等经营主体使用，免收租金。中央厨房、社区食堂等经营主体应当按照招标文件或者合同约定为老年人提供优质、低价的就餐、送餐、助餐服务。
-/

/- 第一句。配套养老服务用房接收单位或者受托基层管理单位应当通过公开招标、竞争性谈判等方式向中央厨房、社区食堂等经营主体提供住宅小区的部分配套用房，并免收租金 -/
def cateringSpaceOfferCompliant
    (publicTender competitiveNegotiation otherQualifyingProcedure rentFree : Bool) :
      Bool :=
  (publicTender || competitiveNegotiation || otherQualifyingProcedure) && rentFree

theorem selectionProcedureDoesNotExcuseRent
    (tender negotiation other : Bool) :
    cateringSpaceOfferCompliant tender negotiation other false = false := by
  cases tender <;> cases negotiation <;> cases other <;> decide

example : cateringSpaceOfferCompliant false true false true = true := by decide
example : cateringSpaceOfferCompliant true false false false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市养老服务促进条例»
