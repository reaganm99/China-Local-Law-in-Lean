import Std

/- 《广西壮族自治区烟草专卖管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-03-31，施行日 2016-03-31
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区烟草专卖管理条例»

/- 原文
第二十六条　准运证或者供货发票有下列情况之一的无效：
（一）复印、涂改、伪造或者重复使用的；
（二）其核定的调入、调出单位、运达地点与实际不符的；
（三）超过核定有效期的；
（四）超过核定数量的；
（五）未随货同行的。
-/

/- 准运证或供货发票无效情形。证件经复印、涂改、伪造或重复使用，核定事项与实际不符，超期、超量或未随货同行，任一情形均足以使证件无效。 -/
def transportDocumentInvalid
    (copied altered forged reused particularsMismatch expired overQuantity accompaniesGoods : Bool) : Bool :=
  copied || altered || forged || reused || particularsMismatch || expired || overQuantity ||
    !accompaniesGoods

theorem missing_accompaniment_invalidates_document
    (copied altered forged reused particularsMismatch expired overQuantity : Bool) :
    transportDocumentInvalid copied altered forged reused particularsMismatch expired overQuantity false =
      true := by
  simp [transportDocumentInvalid]

example : transportDocumentInvalid false false false false false false true true = true := by decide
example : transportDocumentInvalid false false false false false false false true = false := by decide

/- 原文
第二十七条　由国务院烟草专卖行政主管部门发放的烟草专卖许可证，其发放和管理办法按照国务院烟草专卖行政主管部门的规定执行。
由本自治区烟草专卖行政主管部门发放的许可证，烟草专卖行政主管部门对符合许可证发放条件的，应当自收到申请之日起二十日内及时发放许可证；对不符合许可证发放条件的，书面通知申请人并说明理由。
-/

/- 自治区发放许可证的申请处理。自治区发放的许可证，申请符合条件时应在收到申请后二十日内发放；不符合条件时应书面通知并说明理由。 -/
def regionalLicenseResponseComplies
    (eligible issued writtenNotice reasonsGiven : Bool) (elapsedDays : Nat) : Bool :=
  if eligible then issued && decide (elapsedDays ≤ 20) else writtenNotice && reasonsGiven

theorem day_twenty_one_exceeds_issuance_deadline
    (writtenNotice reasonsGiven : Bool) :
    regionalLicenseResponseComplies true true writtenNotice reasonsGiven 21 = false := by
  simp [regionalLicenseResponseComplies]

example : regionalLicenseResponseComplies true true false false 20 = true := by decide
example : regionalLicenseResponseComplies false false true false 0 = false := by decide
example : regionalLicenseResponseComplies false false true true 0 = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区烟草专卖管理条例»
