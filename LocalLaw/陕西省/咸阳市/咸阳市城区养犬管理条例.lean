import Std

/- 《咸阳市城区养犬管理条例》
咸阳市人民代表大会常务委员会 · 索引公布日 2021-08-17，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
-/

namespace LocalLaw.«陕西省».«咸阳市».«咸阳市城区养犬管理条例»

/- 原文
第五条　公安机关是城区养犬管理工作的行政主管部门，负责办理养犬登记；受理和处理违法养犬行为的投诉、举报；收容禁养犬、无证犬；捕捉无主犬、捕杀狂犬；查处犬只扰民、伤人引起的治安案件；建立犬只管理信息系统和养犬管理电子档案等工作。
农业农村主管部门负责犬只的检疫免疫、犬狂犬病疫情监测和犬只的无害化处理等工作。
卫生健康主管部门负责[预防狂犬病等疾病教育、]{.mark}人患狂犬病疫情的防控防治和疫情监测等工作。
城市管理综合执法主管部门负责查处因饲养、经营犬只影响市容环境卫生的行为。
[住房和城乡建设主管部门负责监督管理物业服务企业或者其他管理人做好管理区域内违法养犬行为的劝阻、报告等工作。]{.mark}
财政、行政审批、民政、市场监管、自然资源等相关部门按照各自职责共同做好城区养犬管理工作。
-/

/- 养犬登记及投诉处理。公安机关负责养犬登记及违法养犬的投诉、举报。 -/
def policeDogAdministration (registration unlawfulComplaint unlawfulReport : Bool) : Bool :=
  registration || unlawfulComplaint || unlawfulReport

theorem policeDogAdministrationWhenTriggered (registration unlawfulComplaint unlawfulReport : Bool) (h : registration = true) :
    policeDogAdministration registration unlawfulComplaint unlawfulReport = true := by
  simp [policeDogAdministration, *]

example : policeDogAdministration true false false = true := by decide
example : policeDogAdministration false false false = false := by decide

/- 原文
第十二条　饲养犬只实行强制免疫。
养犬人应当按照本条例规定，[将犬只送至免疫点进行犬狂犬病免疫，取得犬只免疫证明]{.mark}。
犬狂犬病免疫接种应当按照疫苗有效保护期定期进行。
-/

/- 养犬凭证。养犬人须取得犬只免疫证明。 -/
def dogCertificateDeficient (dogKeepingRecord hasCertificate : Bool) : Bool :=
  dogKeepingRecord && !hasCertificate

theorem dogCertificateDeficientWhenMissing (dogKeepingRecord hasCertificate : Bool)
    (h : dogKeepingRecord = true) (hc : hasCertificate = false) :
    dogCertificateDeficient dogKeepingRecord hasCertificate = true := by
  simp [dogCertificateDeficient, h, hc]

example : dogCertificateDeficient true false = true := by decide
example : dogCertificateDeficient true true = false := by decide

/- 原文
第三十四条　从境外进口的犬只，应当有出入境检验检疫机构出具的入境动物检验检疫证明。引进后，应当至少隔离观察三十天，期间发现异常时，应当及时向农业农村主管部门报告。
-/

/- 境外进口犬只的入境证明。境外进口犬只须有出入境检验检疫机构出具的入境动物检验检疫证明。 -/
def entryCertificateSatisfied (importedFromAbroad hasCertificate issuedByBorderAuthority : Bool) : Bool :=
  !importedFromAbroad || (hasCertificate && issuedByBorderAuthority)

theorem entryCertificateSatisfiedWithIssuer (importedFromAbroad hasCertificate issuedByBorderAuthority : Bool)
    (hc : hasCertificate = true) (hi : issuedByBorderAuthority = true) :
    entryCertificateSatisfied importedFromAbroad hasCertificate issuedByBorderAuthority = true := by
  simp [entryCertificateSatisfied, hc, hi]

example : entryCertificateSatisfied true true true = true := by decide
example : entryCertificateSatisfied true true false = false := by decide

/- 原文
第三十五条　[举办犬只展览、演出、比赛等大型活动的，应当附有犬只检疫证明。]{.mark}
-/

/- 大型涉犬活动。犬只展览、演出或比赛属于大型活动时要求附检疫证明。 -/
def eventCertificateRequired (large dogExhibition dogPerformance dogCompetition : Bool) : Bool :=
  large && (dogExhibition || dogPerformance || dogCompetition)

theorem eventCertificateRequiredWhenTriggered (large dogExhibition dogPerformance dogCompetition : Bool) (h : large = true) (he : dogExhibition = true) :
    eventCertificateRequired large dogExhibition dogPerformance dogCompetition = true := by
  simp [eventCertificateRequired, *]

example : eventCertificateRequired true false false true = true := by decide
example : eventCertificateRequired false true false false = false := by decide

end LocalLaw.«陕西省».«咸阳市».«咸阳市城区养犬管理条例»
