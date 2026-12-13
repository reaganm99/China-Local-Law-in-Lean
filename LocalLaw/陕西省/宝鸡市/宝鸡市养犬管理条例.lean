import Std

/- 《宝鸡市养犬管理条例》
宝鸡市人民代表大会常务委员会 · 索引公布日 2021-05-12，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
-/

namespace LocalLaw.«陕西省».«宝鸡市».«宝鸡市养犬管理条例»

/- 原文
第五条　市、县（区）公安机关负责犬只的登记和年检，捕捉流浪犬，捕杀狂犬，查处相关违法行为等工作。
城市管理执法部门负责查处犬只影响市容环境卫生的行为，指导、监督公共场所禁止犬只进入的标志设置等工作。
农业农村部门负责犬只的免疫、检疫，流浪犬只的收容管理，犬只尸体的无害化处理，犬类狂犬病疫情监测等工作。
卫生健康部门负责对人患狂犬病的防治和疫情监测、健康教育等工作。
市场监督管理部门负责犬只经营活动的监督管理。
住房和城乡建设部门负责督促物业服务企业或者其他管理人做好管理区域内违法养犬行为的劝阻、报告等工作。
-/

/- 养犬登记和年检。市、县（区）公安机关负责犬只登记和年检。 -/
inductive DogAdministration where
  | registration | annualReview | businessSupervision
def responsibleOrgan : DogAdministration → String
  | .registration | .annualReview => "公安机关"
  | .businessSupervision => "市场监督管理部门"
theorem registrationAndReview :
    responsibleOrgan .registration = responsibleOrgan .annualReview := rfl
example : responsibleOrgan .annualReview = "公安机关" := by decide
example : responsibleOrgan .businessSupervision ≠ "公安机关" := by decide

/- 原文
第六条　社区居民委员会、村民委员会应当协助相关部门做好本辖区犬只登记、防疫以及养犬纠纷调解等管理工作，开展依法养犬、文明养犬宣传活动，引导、督促养犬人遵守养犬行为规范。
业主大会可以将有关养犬事项纳入管理规约，并监督实施。
物业服务企业或者其他管理人应当开展依法文明养犬的宣传教育，对违法养犬行为进行劝阻，并向有关行政管理部门报告。
-/

/- 物业管理人对违法养犬的处置。物业服务企业或者其他管理人应当劝阻并向有关行政管理部门报告。 -/
def managerResponse (unlawful warned reported : Bool) : Bool :=
  !unlawful || (warned && reported)
theorem warningAloneInsufficient : managerResponse true true false = false := by decide
example : managerResponse true true true = true := by decide
example : managerResponse false false false = true := by decide

/- 原文
第十三条　重点管理区内申请养犬登记，应具备下列条件：
（一）具有完全民事行为能力；
（二）具有本市户籍或者居住证；
（三）已为犬只接种狂犬病疫苗；
（四）无遗弃、虐待犬只的处罚记录；
（五）三年内无犬只被没收的记录；
（六）饲养犬只未列入禁养名录，养犬数量符合规定。
鼓励养犬人对饲养的犬只实施绝育，对绝育的犬只登记或年检时可以适当减免限制养犬管理费用。
-/

/- 重点管理区养犬登记的民事能力与身份条件。申请人须具有完全民事行为能力，并具有本市户籍或者居住证。 -/
def applicantCapacityAndResidence (fullCapacity localHousehold permit : Bool) : Bool :=
  fullCapacity && (localHousehold || permit)
theorem residencePermitSufficesForIdentity :
    applicantCapacityAndResidence true false true = true := by decide
example : applicantCapacityAndResidence true true false = true := by decide
example : applicantCapacityAndResidence false true true = false := by decide

/- 原文
第二十二条　禁止携犬进入下列场所：
（一）党政机关、医疗机构、教育机构、公共服务办事大厅等；
（二）影剧院、博物馆、图书馆、美术馆、文化馆、科技馆、体育场馆、档案馆、纪念馆、城市展览馆等；
（三）宾馆、商场、餐饮场所；
（四）风景名胜区、文物保护单位；
（五）公共交通工具；
（六）法律、法规规定的其他公共场所。
前款规定以外的场所，禁止携犬进入的，应当设置明显标识。
-/

/- 禁入场所及标识。列举场所禁止携犬进入，列举外实行禁入的场所应当设置明显标识。 -/
def entryRule (listed otherwiseProhibited : Bool) : Bool × Bool :=
  (listed || otherwiseProhibited, !listed && otherwiseProhibited)
theorem otherProhibitionNeedsSign : entryRule false true = (true, true) := by decide
example : entryRule true false = (true, false) := by decide
example : entryRule false false = (false, false) := by decide

/- 原文
第二十三条　重点管理区内个人携犬外出，应当遵守下列规范：
（1） 为犬只佩戴有效犬牌，由完全民事行为能力人使用牵引带牵领；牵引带不得超过1.5米，在行人拥挤时自觉收紧牵引带；
（二）为犬只佩戴嘴套；
（三）主动避让老年人、残疾人、孕妇和未成年人；
（四）携犬乘坐电梯时，应避开电梯运行的高峰时间，并采取有效管控措施，主动避让他人；
（五）即时清理犬只排泄物。
-/

/- 重点管理区牵引带长度及拥挤情形。牵引带不得超过一百五十厘米，行人拥挤时应当收紧。 -/
def leashRule (lengthCm : Nat) (crowded tightened : Bool) : Bool :=
  decide (lengthCm ≤ 150) && (!crowded || tightened)
theorem crowdedRequiresTightening : leashRule 150 true false = false := by decide
example : leashRule 150 true true = true := by decide
example : leashRule 151 false true = false := by decide

/- 原文
第二十四条　一般管理区内，为犬只佩戴有效免疫牌。烈性犬、大型犬因免疫、诊疗等原因确需外出的，养犬人应当使用牵引带牵领，并为犬只带上嘴套或将其装入犬笼。
-/

/- 一般管理区烈性犬和大型犬确需外出的牵领约束。确需外出时须使用牵引带，并带上嘴套或装入犬笼。 -/
def necessaryOutingRestraints (leashed muzzled caged : Bool) : Bool :=
  leashed && (muzzled || caged)
theorem cageDoesNotReplaceLeash : necessaryOutingRestraints false false true = false := by decide
example : necessaryOutingRestraints true false true = true := by decide
example : necessaryOutingRestraints true false false = false := by decide

/- 原文
第二十七条　从事犬只养殖、销售和犬只诊疗、美容、寄养等经营活动的，应当具备法律规定的动物防疫条件，依法办理相关许可证件。
-/

/- 犬只经营活动的许可证件。从事列举的犬只经营活动，应当依法办理相关许可证件。 -/
inductive DogBusiness where
  | breeding | sales | treatment | grooming | boarding | unrelated
def licenseRequired : DogBusiness → Bool
  | .unrelated => false
  | _ => true
theorem boardingRequiresLicensing : licenseRequired .boarding = true := by decide
example : licenseRequired .sales = true := by decide
example : licenseRequired .unrelated = false := by decide

/- 原文
第三十一条　市、县（区）人民政府应当设立犬只收容场所，接收、检验、处理流浪犬和没收的犬只，设置无害化处理场所。
犬只收容场所应当符合动物防疫条件，制定专门工作规范，采取措施防止犬只繁殖。
-/

/- 犬只收容场所设置责任。市、县（区）人民政府应当设立犬只收容场所。 -/
inductive GovernmentLevel where
  | municipal | county | district | township
def mustEstablishShelter : GovernmentLevel → Bool
  | .municipal | .county | .district => true
  | .township => false
theorem districtMustEstablishShelter : mustEstablishShelter .district = true := by decide
example : mustEstablishShelter .county = true := by decide
example : mustEstablishShelter .township = false := by decide

/- 原文
第四十九条　阻碍养犬管理工作人员依法执行职务的，由公安机关依法处理。
-/

/- 阻碍依法执行养犬管理职务的处理。阻碍养犬管理工作人员依法执行职务的，由公安机关依法处理。 -/
def publicSecurityHandles (obstructed lawfulDuty : Bool) : Bool :=
  obstructed && lawfulDuty
theorem lawfulDutyObstructionHandled : publicSecurityHandles true true = true := by decide
example : publicSecurityHandles true false = false := by decide
example : publicSecurityHandles false true = false := by decide

end LocalLaw.«陕西省».«宝鸡市».«宝鸡市养犬管理条例»


/- 《宝鸡市养犬管理条例》
宝鸡市人民代表大会常务委员会 · 索引公布日 2021-05-12，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
-/

namespace LocalLaw.«陕西省».«宝鸡市».«宝鸡市养犬管理条例».Extra18

/- 原文
第十八条　养犬人发现饲养的犬只疑似感染狂犬病或者其他严重人畜共患传染性疫病的，应当立即向所在地农业农村部门或者动物疫病预防控制机构报告，并迅速采取隔离等控制措施，防止动物疫情扩散。
发生狂犬病疫情时，市、县（区）人民政府及有关部门应当根据疫情划定疫点、疫区，并依法采取紧急防控措施，养犬人应当无条件予以配合。
-/

/- 养犬人发现疑似动物疫病时立即报告。养犬人发现饲养犬只疑似狂犬病或其他严重人畜共患传染性疫病，立即报所在地农业农村部门或动物疫病防控机构 -/
def suspectedZoonosisReporting (keeper suspectedRabies suspectedSeriousZoonosis reportedImmediately localAgricultureAuthority localAnimalDiseaseAgency : Bool) : Bool :=
  keeper && (suspectedRabies || suspectedSeriousZoonosis) && reportedImmediately && (localAgricultureAuthority || localAnimalDiseaseAgency)

theorem suspectedZoonosisReportingBoundary :
    suspectedZoonosisReporting true true true true true true = true ∧ suspectedZoonosisReporting true true true false true true = false := by decide

example : suspectedZoonosisReporting true true true true true true = true := by decide
example : suspectedZoonosisReporting true true true false true true = false := by decide

end LocalLaw.«陕西省».«宝鸡市».«宝鸡市养犬管理条例».Extra18
