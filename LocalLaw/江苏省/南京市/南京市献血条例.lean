import Std

/- 《南京市献血条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-08-08
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
-/

namespace LocalLaw.«江苏省».«南京市».«南京市献血条例»

/- 原文
第四条　医疗临床用血除按照国家规定标准收取血液采集、储存、分离、检验等费用（以下称临床用血费用）以外，不得收取其他任何费用。
-/

/- 临床用血收费。仅允许按国家规定标准收取规定项目费用，禁止其他费用。 -/
def bloodFeeComplies (listedFee chargedAtNationalStandard otherFee : Bool) : Bool :=
  (!listedFee || chargedAtNationalStandard) && !otherFee

theorem additionalFeeDisallowed (listedFee chargedAtNationalStandard : Bool) :
    bloodFeeComplies listedFee chargedAtNationalStandard true = false := by
  simp [bloodFeeComplies]

example : bloodFeeComplies true true false = true := by decide
example : bloodFeeComplies true false false = false := by decide
example : bloodFeeComplies false false false = true := by decide

/- 原文
第十八条　血站应当建立采供血信息公示制度，定期向社会公布下列信息：
（一）采血量、供血量和血液库存量；
（二）临床用血费用免交数额；
（三）采血点服务时间、地址和联系方式；
（四）举报投诉受理方式及其程序。
-/

/- 血站定期公示。定期公示须包含采血量、供血量及库存量，费用免交数额，服务时间、地址及联系方式，以及举报投诉受理方式及程序。 -/
def bloodStationDisclosureComplete
    (periodic collectionVolume supplyVolume inventory waivedAmount serviceTime
      address contact complaintMethod complaintProcedure : Bool) : Bool :=
  periodic && collectionVolume && supplyVolume && inventory && waivedAmount &&
    serviceTime && address && contact && complaintMethod && complaintProcedure

theorem missingComplaintProcedure :
    bloodStationDisclosureComplete true true true true true true true true true false =
      false := by decide

example : bloodStationDisclosureComplete true true true true true true true true true true =
    true := by decide
example : bloodStationDisclosureComplete false true true true true true true true true true =
    false := by decide

end LocalLaw.«江苏省».«南京市».«南京市献血条例»
