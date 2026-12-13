import Std

/- 《商洛市养犬管理条例》
商洛市人民代表大会常务委员会 · 索引公布日 2023-01-17，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
-/

namespace LocalLaw.«陕西省».«商洛市».«商洛市养犬管理条例»

/- 原文
第四条　市、县（区）人民政府应当加强对养犬管理工作的领导，建立由公安、城管、农业农村、卫健、住建、市场监管、宣传等相关部门参与的养犬管理工作协调机制，明确责任分工，加强协作配合，及时解决养犬管理工作中的问题。将养犬管理工作经费纳入本级财政预算。
县级以上人民政府有关行政主管部门按照职责分工做好养犬管理工作：
（一）公安机关是养犬管理工作的行政主管部门，对养犬管理工作实施统一监督管理。负责养犬登记管理，捕杀狂犬、野犬，收容救助犬只，查处违法养犬行为等工作;
（二）城市管理部门负责查处管辖区域内因养犬影响公共环境卫生的行为，监督指导公共场所犬只禁入标志的设置;
（三）农业农村部门负责犬只免疫、检疫、疫情处置、犬尸无害化处理等工作，对犬只诊疗机构、犬只经营活动机构进行监管;
（四）卫生健康部门负责犬伤病人处置，患者救治、人用狂犬疫苗注射、人类狂犬病预防、疫情监测及宣传教育工作；
（五）住房和城乡建设部门负责监督指导物业服务企业做好养犬管理工作；
（六）市场监管部门依照职责对涉犬经营单位进行监督管理，对违法违规经营行为进行查处；
（七）发改、财政、教育、宣传等有关行政主管部门在职责范围内做好养犬管理工作。
镇人民政府和街道办事处应当依法落实属地管理职责，做好辖区内养犬管理工作。
-/

/- 协调和财政预算。市、县（区）人民政府应建立养犬管理协调机制、明确分工，并把经费纳入本级财政预算。 -/
def coordinationDutiesMet (mechanism responsibilities localBudget : Bool) : Bool :=
  mechanism && responsibilities && localBudget

theorem coordination_duties_require_budget (mechanism responsibilities : Bool) :
    coordinationDutiesMet mechanism responsibilities false = false := by
  cases mechanism <;> cases responsibilities <;> decide
example : coordinationDutiesMet true true true = true := by decide
example : coordinationDutiesMet true false true = false := by decide

/- 原文
第七条　 **任何单位和个人有权举报、投诉违反本条例规定的行为。养犬管理相关部门应当公布举报投诉电话、信箱、网络平台、电子邮箱等受理途径，接到举报或者投诉后按照职责划分及时处理，对举报人的相关信息予以保密，并将处理情况反馈举报人。
-/

/- 举报投诉处理。相关部门应公布受理途径。接到举报或投诉后应按职责及时处理、保密并反馈。 -/
def complaintHandled (channelsPublished received timely confidential feedback : Bool) : Bool :=
  channelsPublished && (!received || (timely && confidential && feedback))

theorem received_report_requires_feedback (channels timely confidential : Bool) :
    complaintHandled channels true timely confidential false = false := by
  cases channels <;> cases timely <;> cases confidential <;> decide
example : complaintHandled true true true true true = true := by decide
example : complaintHandled true true true false true = false := by decide

/- 原文
第十三条　养犬人申请养犬登记的，应当填写养犬登记申请表，并递交下列材料：
（一）养犬人的身份证明;
（二）养犬场所证明;
（三）有效的犬只免疫证明;
（四）符合规定的犬只照片；
饲养从境外进口的犬只，应当提供出入境检验检疫机构出具的入境检疫证明。
-/

/- 登记申请材料。登记须提交申请表、身份证明、场所证明、有效的犬只免疫证明及符合规定的照片。进口犬只须另交入境检疫证明。 -/
def registrationPapersComplete (form identity premises validImmunizationCertificate photo imported entryCertificate : Bool) : Bool :=
  form && identity && premises && validImmunizationCertificate && photo && (!imported || entryCertificate)

theorem imported_dog_requires_entry_certificate :
    registrationPapersComplete true true true true true true false = false := by decide
example : registrationPapersComplete true true true true true false false = true := by decide
example : registrationPapersComplete true true false true true true true = false := by decide

/- 原文
第十六条　经登记的犬只，因搬迁、出售、赠与等原因发生变更的，养犬、购犬和受赠的个人或单位应当在十五日内到公安机关办理变更登记手续。
犬只死亡、失踪或放弃饲养的，养犬人应当在十五日内持养犬登记证到原受理公安机关办理注销手续。
-/

/- 变更和注销登记。变更及注销均须于十五日内办理。注销须持登记证向原受理公安机关办理。 -/
def timelyRegistrationChange (elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ 15)

def cancellationRequirementsMet (elapsedDays : Nat) (certificate originalOffice : Bool) : Bool :=
  timelyRegistrationChange elapsedDays && certificate && originalOffice

theorem cancellation_on_day_fifteen_is_timely :
    cancellationRequirementsMet 15 true true = true := by decide
example : cancellationRequirementsMet 16 true true = false := by decide
example : cancellationRequirementsMet 14 true false = false := by decide

/- 原文
第二十一条　开办犬只诊疗机构，应当取得动物诊疗许可证，办理营业执照，依法开展诊疗活动，合理收取犬只诊疗费用。
从事犬只养殖、销售、美容、寄养等经营活动的机构，应当具有专门场所，具备法律法规规定的动物防疫、注册登记和环境卫生条件，建立犬只经营台账。销售犬只的，应当如实记录购买人信息和销售犬只的品种、数量等信息，告知购买人养犬管理的相关规定。
经营、运输犬只的，以及将犬只用于科研、展示、演出和比赛等用途的单位和个人，应当向当地动物卫生监督机构申报检疫，取得检疫证明。
从事犬只相关经营活动，应当远离居民生活区和学校、幼儿园等区域，防止犬只扰民和破坏环境卫生。
-/

/- 销售记录和告知。销售犬只须如实记录购买人信息、犬只品种及数量等信息，并告知养犬管理规定。 -/
def saleRequirementsMet (buyerRecorded breedRecorded quantityRecorded informedBuyer : Bool) : Bool :=
  buyerRecorded && breedRecorded && quantityRecorded && informedBuyer

theorem sale_requires_notice :
    saleRequirementsMet true true true false = false := by decide
example : saleRequirementsMet true true true true = true := by decide
example : saleRequirementsMet true false true true = false := by decide

end LocalLaw.«陕西省».«商洛市».«商洛市养犬管理条例»
