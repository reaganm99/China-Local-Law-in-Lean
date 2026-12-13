import Std

/- 《中卫市养犬管理条例》
中卫市人民代表大会常务委员会 · 索引公布日 2022-11-09，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
-/

namespace LocalLaw.«宁夏回族自治区».«中卫市».«中卫市养犬管理条例»

/- 原文
第二条　在本市行政区域内的养犬、犬只经营及其相关管理活动，适用本条例。
军用、警用和其他特种犬只的管理不适用本条例。
-/

/- 民用养犬活动范围。本市养犬、犬只经营和相关管理适用，军用、警用和其他特种犬管理排除。 -/
def dogOrdinanceScope (inCity coveredActivity specialDogManagement : Bool) : Bool :=
  inCity && coveredActivity && !specialDogManagement

theorem dogOrdinanceScopeBoundary : dogOrdinanceScope true true false = true ∧ dogOrdinanceScope true true true = false := by decide

example : dogOrdinanceScope true true false = true := dogOrdinanceScopeBoundary.1
example : dogOrdinanceScope true true true = false := dogOrdinanceScopeBoundary.2

/- 原文
第四条　市、县（区）人民政府应当建立养犬管理协调工作机制，管理经费列入本级财政预算。
市人民政府公安机关是养犬管理工作的行政主管部门，负责组织、指导、监督养犬管理工作，建立养犬信息管理系统。
县（区）人民政府公安机关负责养犬的登记、犬只电子标识植入，查处犬只伤人、违法养犬等行为。
综合执法部门负责犬类收容场所的建设、管理，对流浪犬的捕捉、收容、处置，查处影响市容环境卫生等行为。
农业农村部门负责犬只免疫、检疫和疫情监测处置及疫病防控知识的宣传教育，发放犬只免疫证，对犬只诊疗、规模养殖等活动实施监督管理，对犬只尸体进行无害化处理。
卫生健康部门负责狂犬病等人畜共患病预防，人患狂犬病等疫情的监测，狂犬病疫苗供应、接种和犬伤患者诊治的监督管理。
市场监管部门负责犬只经营活动的监督管理。
住房城乡建设、交通运输、旅游和文体广电、生态环境等部门按照各自职责做好犬只监督管理工作。
-/

/- 政府统筹和财政保障。市、县区人民政府承担建立协调机制和将经费列入本级预算两项职责。 -/
def dogManagementCoordinationDutiesMet (mechanismEstablished budgetIncluded : Bool) : Bool :=
  mechanismEstablished && budgetIncluded

theorem dogManagementCoordinationDutiesMetBoundary : dogManagementCoordinationDutiesMet true true = true ∧ dogManagementCoordinationDutiesMet true false = false := by decide

example : dogManagementCoordinationDutiesMet true true = true := dogManagementCoordinationDutiesMetBoundary.1
example : dogManagementCoordinationDutiesMet true false = false := dogManagementCoordinationDutiesMetBoundary.2

/- 原文
第十条　犬只犬龄满三个月或者免疫间隔期限届满前，养犬人应当在农业农村部门依法许可设立的动物诊疗机构为犬只接种狂犬病疫苗，取得犬只免疫证。免疫证应当有犬只的照片、犬主姓名，并载明犬只品种、年龄、毛色特征和免疫情况等信息。
禁止转让、伪造、变造或者买卖犬只免疫证。
-/

/- 免疫证照片姓名字段。免疫证应载有犬只照片和犬主姓名，单独检查这两项字段。 -/
def dogCertificateIdentityFields (dogPhoto ownerName : Bool) : Bool :=
  dogPhoto && ownerName

theorem dogCertificateIdentityFieldsBoundary : dogCertificateIdentityFields true true = true ∧ dogCertificateIdentityFields true false = false := by decide

example : dogCertificateIdentityFields true true = true := dogCertificateIdentityFieldsBoundary.1
example : dogCertificateIdentityFields true false = false := dogCertificateIdentityFieldsBoundary.2

/- 原文
第十七条　养犬人应当依法、文明养犬，遵守下列规定：
（一）不得干扰他人正常生活，犬吠影响他人正常工作和休息的，应当采取有效措施予以制止；
（二）按照规定为犬只接种预防狂犬病疫苗；
（三）不得在住宅公共区间设置犬舍、搭晒犬具；
（四）饲养烈性犬应当拴养、圈养，不在公共场所遛犬；
（五）携犬出户时，使用1.5米范围以内的束犬链牵领，并为犬只佩戴嘴罩，主动避让他人；
（六）不得携犬乘坐公共交通工具，携犬乘坐小型出租汽车时，应当征得驾驶员同意，并为犬只佩戴嘴罩，或者将犬只装入犬袋、犬笼，或者怀抱；
（七）携犬出入楼道、乘坐电梯的，应当主动避让他人或者采取必要安全措施；
（八）及时清除犬只粪便；
（九）不得虐待、遗弃所养犬只；
（十）犬只死亡，及时送至无害化处理场处理；
（十一）法律、法规的其他有关规定。
盲人携带导盲犬或者残疾人携带助残犬，不适用前款第（六）项至第（八）项的规定。
-/

/- 携犬乘坐小型出租车。普通携犬人乘坐小型出租车时，须经司机同意并采取嘴罩、犬袋、犬笼或怀抱措施之一。 -/
def ordinaryDogTaxiRequirementsMet (driverAgrees muzzle bag cage held : Bool) : Bool :=
  driverAgrees && (muzzle || bag || cage || held)

theorem ordinaryDogTaxiRequirementsMetBoundary : ordinaryDogTaxiRequirementsMet true false false true false = true ∧ ordinaryDogTaxiRequirementsMet true false false false false = false := by decide

example : ordinaryDogTaxiRequirementsMet true false false true false = true := ordinaryDogTaxiRequirementsMetBoundary.1
example : ordinaryDogTaxiRequirementsMet true false false false false = false := ordinaryDogTaxiRequirementsMetBoundary.2

/- 原文
第十八条　禁止携带犬只进入机关、学校、医院、幼儿园、影剧院、博物馆、展览馆、图书馆、体育馆、公园、火车站、汽车站、机场以及商场、宾馆、餐饮等公共场所。盲人携带导盲犬或者残疾人携带助残犬除外。
前款以外其他场所的管理者可以决定其管理场所禁止携犬进入。禁止犬只进入的，应当设置明显的禁入标识。
-/

/- 其他场所禁入标识。其他场所管理者决定禁止犬只进入时，应设置明显禁入标识。 -/
def otherVenueDogSignMissing (managerProhibits obviousSign : Bool) : Bool :=
  managerProhibits && !obviousSign

theorem otherVenueDogSignMissingBoundary : otherVenueDogSignMissing true false = true ∧ otherVenueDogSignMissing true true = false := by decide

example : otherVenueDogSignMissing true false = true := otherVenueDogSignMissingBoundary.1
example : otherVenueDogSignMissing true true = false := otherVenueDogSignMissingBoundary.2

/- 原文
第二十六条　从事犬只养殖、销售、诊疗、美容等经营活动的，应当符合有关法律法规规定的动物防疫条件，依法取得经营许可，如实记录犬只的品种、数量和流向，采取措施防止犬只扰民，保护环境卫生，向公安、综合执法、农业农村等有关部门报备并接受监督检查。
-/

/- 犬只经营行政报备。犬只经营者须向有关部门报备并接受监督检查。 -/
def dogBusinessReportingDutiesMet (reported acceptsInspection : Bool) : Bool :=
  reported && acceptsInspection

theorem dogBusinessReportingDutiesMetBoundary : dogBusinessReportingDutiesMet true true = true ∧ dogBusinessReportingDutiesMet true false = false := by decide

example : dogBusinessReportingDutiesMet true true = true := dogBusinessReportingDutiesMetBoundary.1
example : dogBusinessReportingDutiesMet true false = false := dogBusinessReportingDutiesMetBoundary.2

end LocalLaw.«宁夏回族自治区».«中卫市».«中卫市养犬管理条例»
