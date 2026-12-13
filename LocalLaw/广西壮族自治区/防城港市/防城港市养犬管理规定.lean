import Std

/- 《防城港市养犬管理规定》
防城港市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市养犬管理规定»

/- 原文
第五条　公安机关负责养犬管理工作，建立全市统一的养犬管理信息系统，负责重点管理区的犬只准养登记和狂犬控制、处置，依法查处违法违规养犬行为。
农业农村主管部门负责犬只免疫和一般管理区的养犬信息采集，指导和监督犬只尸体无害化处理以及犬只经营、收容救助等场所的防疫工作。
城市管理综合执法部门负责犬只收容场所的监督管理工作，查处养犬影响市容环境卫生的行为，控制、处置重点管理区的流浪犬。
卫生健康主管部门负责预防狂犬病健康教育、人患狂犬病疫情监测，做好人用狂犬病疫苗接种以及狂犬病人救治的监督管理工作。
发展改革、教育、财政、自然资源、住房城乡建设、市场监督管理、文化旅游等部门在各自职责范围内做好养犬监督管理工作。
-/

/- 公安机关养犬行政职责。公安机关建立全市统一的养犬管理信息系统，并负责重点管理区的犬只准养登记。 -/
def policeAdministrativeDutiesMetCheck (establishedCitywideSystem handledKeyZoneRegistration : Bool) : Bool :=
  establishedCitywideSystem && handledKeyZoneRegistration

theorem policeAdministrativeDutiesMet (establishedCitywideSystem handledKeyZoneRegistration : Bool) :
    policeAdministrativeDutiesMetCheck establishedCitywideSystem handledKeyZoneRegistration = true ↔ establishedCitywideSystem = true ∧ handledKeyZoneRegistration = true := by
  simp [policeAdministrativeDutiesMetCheck, Bool.and_eq_true]

example : policeAdministrativeDutiesMetCheck true true = true := by decide
example : policeAdministrativeDutiesMetCheck true false = false := by decide

/- 原文
第八条　本市对犬只实施狂犬病全面免疫。
饲养犬只的，应当自犬只出生满九十日起十五日内或者犬只狂犬病免疫有效期届满前，到农业农村主管部门确定的接种狂犬病疫苗的动物诊疗机构或者站点为犬只接种疫苗，并领取犬只狂犬病免疫证明。狂犬病疫苗接种费用由养犬人承担。
农业农村主管部门应当定期向社会公布接种狂犬病疫苗的机构或者站点，根据实际情况组织动物防疫员等进村入户为犬只接种狂犬病疫苗。
-/

/- 接种机构或者站点的公告职责。农业农村主管部门应当定期向社会公布相应机构或者站点。 -/
inductive SiteNotice where
  | absent
  | internal
  | oneTimePublic
  | periodicPublic
  deriving DecidableEq

def satisfiesSiteNotice (notice : SiteNotice) : Bool :=
  match notice with
  | .periodicPublic => true
  | _ => false

theorem periodicPublicationRequired (notice : SiteNotice) :
    satisfiesSiteNotice notice = true ↔ notice = .periodicPublic := by
  cases notice <;> simp [satisfiesSiteNotice]

example : satisfiesSiteNotice .periodicPublic = true := by decide
example : satisfiesSiteNotice .oneTimePublic = false := by decide

/- 原文
第十条　一般管理区实行养犬信息管理制度。农业农村主管部门可以委托疫苗接种机构、接种点或者动物防疫员承担一般管理区养犬信息采集工作。
承担养犬信息采集的机构或者人员应当在向养犬人发放犬只狂犬病免疫证明时，将犬只相关信息纳入养犬管理信息系统，发放犬只标识牌，养犬人应当予以配合，并为犬只佩戴犬只标识牌。
-/

/- 一般管理区信息采集程序。发放证明时，采集方应同步录入信息并发放标识牌。 -/
def collectionAtCertificateIssuanceCheck (informationEnteredAtIssuance tagIssuedAtIssuance : Bool) : Bool :=
  informationEnteredAtIssuance && tagIssuedAtIssuance

theorem collectionAtCertificateIssuance (informationEnteredAtIssuance tagIssuedAtIssuance : Bool) :
    collectionAtCertificateIssuanceCheck informationEnteredAtIssuance tagIssuedAtIssuance = true ↔ informationEnteredAtIssuance = true ∧ tagIssuedAtIssuance = true := by
  simp [collectionAtCertificateIssuanceCheck, Bool.and_eq_true]

example : collectionAtCertificateIssuanceCheck true true = true := by decide
example : collectionAtCertificateIssuanceCheck true false = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市养犬管理规定»
