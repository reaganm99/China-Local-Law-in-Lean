import Std

/- 《武汉市遗体捐献条例》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市遗体捐献条例»

/- 原文
第二十二条　遗体捐献登记表、遗体捐献卡和遗体捐献纪念证书由市红十字会统一印制。
-/

/- 遗体捐献行政凭证印制机关。遗体捐献登记表、捐献卡及纪念证书由市红十字会统一印制 -/
def bodyDonationDocumentPrintingAuthority (municipalRedCross registrationForm donationCard commemorativeCertificate : Bool) : Bool :=
  municipalRedCross && (registrationForm || donationCard || commemorativeCertificate)

theorem bodyDonationDocumentPrintingAuthorityBoundary :
    bodyDonationDocumentPrintingAuthority true true true true = true ∧ bodyDonationDocumentPrintingAuthority false true true true = false := by decide

example : bodyDonationDocumentPrintingAuthority true true true true = true := by decide
example : bodyDonationDocumentPrintingAuthority false true true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市遗体捐献条例»
