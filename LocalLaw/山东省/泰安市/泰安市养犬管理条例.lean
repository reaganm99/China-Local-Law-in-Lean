import Std

/- 《泰安市养犬管理条例》
泰安市人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市养犬管理条例»

/- 原文
第三条　养犬管理遵循政府部门监管、基层组织参与、养犬人自律、社会公众监督相结合的原则。
-/

/- 管理原则。基层组织参与与社会公众监督均是相结合原则的组成部分。 -/
def communityParticipationAndOversight (grassrootsParticipation publicOversight : Bool) : Bool :=
  grassrootsParticipation && publicOversight

theorem communityParticipationAndOversight_rule (grassrootsParticipation publicOversight : Bool) (h₁ : grassrootsParticipation = true) (h₂ : publicOversight = true) :
    communityParticipationAndOversight grassrootsParticipation publicOversight = true := by
  simp [communityParticipationAndOversight, h₁, h₂]

example : communityParticipationAndOversight true true = true := by decide
example : communityParticipationAndOversight true false = false := by decide

/- 原文
第四条　市、县（市、区）人民政府应当把养犬管理纳入市（县）域社会治理，建立工作协调机制，组织协调解决养犬管理工作中的重大问题，对犬只防疫、收容救助工作实行统一领导，并将养犬管理所需经费纳入本级财政预算。
乡镇人民政府、街道办事处应当将养犬管理纳入基层社会治理，做好本辖区内的狂犬病等与犬只有关的疫病预防与控制工作，组织协调居民委员会、村民委员会做好本辖区流浪犬的控制和处置，组织、协助做好犬只免疫、登记等工作。
居民委员会、村民委员会、业主委员会或者物业服务企业应当依法调解在本辖区内因养犬引起的纠纷，劝阻、制止不文明养犬行为，及时向有关部门报告，并配合做好相关监督管理工作；可以组织制定并监督实施文明养犬规约，引导、督促养犬人依法、文明养犬。
-/

/- 县级以上治理。市县政府应建立养犬工作协调机制并将经费纳入本级财政预算。 -/
def dogGovernanceDutiesMet (coordinationMechanism budgetIncludesCosts : Bool) : Bool :=
  coordinationMechanism && budgetIncludesCosts

theorem dogGovernanceDutiesMet_rule (coordinationMechanism budgetIncludesCosts : Bool) (h₁ : coordinationMechanism = true) (h₂ : budgetIncludesCosts = true) :
    dogGovernanceDutiesMet coordinationMechanism budgetIncludesCosts = true := by
  simp [dogGovernanceDutiesMet, h₁, h₂]

example : dogGovernanceDutiesMet true true = true := by decide
example : dogGovernanceDutiesMet true false = false := by decide

/- 原文
第五条　公安机关主管养犬管理工作，负责犬只登记管理、犬只扰民伤人事件处置等工作，并依法查处相关违法行为。
住房城乡建设部门负责指导业主委员会、物业服务企业等参与养犬管理工作。
城市管理（综合行政执法）部门负责对因养犬影响市容环境卫生等进行监督管理，并依法查处相关违法行为。
农业农村部门负责对犬只检疫、诊疗、免疫等进行监督管理，指导死亡犬只无害化处理，并依法查处相关违法行为。
卫生健康部门负责犬伤处置、狂犬病人救治、人用狂犬病疫苗供应及接种、人类狂犬病疫情监测等工作。
市场监督管理部门负责对犬只交易活动进行监督管理。
精神文明建设委员会办公室以及发展改革、教育、民政、财政、自然资源和规划、文化和旅游、行政审批服务等部门按照各自职责，做好养犬管理相关工作。
-/

/- 登记管理。公安机关负责犬只登记管理。 -/
def dogRegistrationDuty (publicSecurity dogRegistration : Bool) : Bool :=
  publicSecurity && dogRegistration

theorem dogRegistrationDuty_rule (publicSecurity dogRegistration : Bool) (h₁ : publicSecurity = true) (h₂ : dogRegistration = true) :
    dogRegistrationDuty publicSecurity dogRegistration = true := by
  simp [dogRegistrationDuty, h₁, h₂]

example : dogRegistrationDuty true true = true := by decide
example : dogRegistrationDuty true false = false := by decide

/- 原文
第十二条　在重点管理区内，禁止饲养、销售大型犬或者烈性犬，但盲人饲养导盲犬、肢体重残的残疾人饲养扶助犬的除外。
在一般管理区内，饲养烈性犬应当实行拴养或者圈养；除免疫、诊疗外，不得携带外出；因免疫、诊疗携带外出的，应当装入犬笼。
本市大型犬的身高体长标准及烈性犬的禁养品种名录，由市农业农村部门会同市公安机关确定，并向社会公布。相关标准及名录需要调整的，应当及时公布。
-/

/- 标准发布。大型犬标准及烈性犬名录由市农业农村部门会同市公安机关确定并向社会公布。 -/
def dogStandardsPublication (jointDetermination publiclyAnnounced : Bool) : Bool :=
  jointDetermination && publiclyAnnounced

theorem dogStandardsPublication_rule (jointDetermination publiclyAnnounced : Bool) (h₁ : jointDetermination = true) (h₂ : publiclyAnnounced = true) :
    dogStandardsPublication jointDetermination publiclyAnnounced = true := by
  simp [dogStandardsPublication, h₁, h₂]

example : dogStandardsPublication true true = true := by decide
example : dogStandardsPublication true false = false := by decide

/- 原文
第二十条　养犬人应当遵守有关法律、法规，遵守社会公德，自觉维护公共秩序，不得损害公共利益和他人合法权益，做到依法、文明养犬，并遵守下列规定：
（一）在本户住（居）所或者单位内部饲养，不得侵占楼顶、楼道、绿地等公共区域；
（二）不得损坏公共设施；
（三）不得干扰他人正常生活，犬吠干扰他人正常生活的，应当采取有效措施即时制止；
（四）不得放任、驱使犬只恐吓、伤害他人；
（五）不得放任犬只自行出户；
（六）不得组织、参与斗犬活动；
（七）不得遗弃犬只，任何人不得虐待犬只；
（八）法律、法规规定的其他事项。
-/

/- 公共区域。不得在养犬时侵占楼顶、楼道、绿地等公共区域。 -/
def publicSpaceEncroachmentProhibited (keepingDog occupiesPublicSpace : Bool) : Bool :=
  keepingDog && occupiesPublicSpace

theorem publicSpaceEncroachmentProhibited_rule (keepingDog occupiesPublicSpace : Bool) (h₁ : keepingDog = true) (h₂ : occupiesPublicSpace = true) :
    publicSpaceEncroachmentProhibited keepingDog occupiesPublicSpace = true := by
  simp [publicSpaceEncroachmentProhibited, h₁, h₂]

example : publicSpaceEncroachmentProhibited true true = true := by decide
example : publicSpaceEncroachmentProhibited true false = false := by decide

/- 原文
第二十二条　下列单位和场所，除专门为犬只提供服务的区域外，禁止饲养犬只和携犬进入：
（一）国家机关和企事业单位等办公场所、政务便民服务场所、医疗机构、教育教学机构、金融机构；
（二）图书馆、博物馆、纪念馆、科技馆、美术馆、少年宫、文化宫、影剧院、会展中心、体育场馆等公共文化体育场所以及大型商场、超市、酒店、餐厅、集贸市场等人群密集的公共场所；
（三）风景名胜区核心区域、烈士陵园；
（四）公共交通工具以及候车（机、船）室。
盲人饲养导盲犬、肢体重残的残疾人饲养扶助犬的，不受前款限制。
-/

/- 出入限制。列举场所限制携犬进入，但专门为犬只服务的区域及法定辅助犬例外。 -/
def dogEntryProhibited (listed dogServiceZone protectedAssistanceDog : Bool) : Bool :=
  listed && !dogServiceZone && !protectedAssistanceDog

theorem dogEntryProhibited_rule (listed dogServiceZone protectedAssistanceDog : Bool) (h₁ : listed = true) (h₂ : dogServiceZone = false) (h₃ : protectedAssistanceDog = false) :
    dogEntryProhibited listed dogServiceZone protectedAssistanceDog = true := by
  simp [dogEntryProhibited, h₁, h₂, h₃]

example : dogEntryProhibited true false false = true := by decide
example : dogEntryProhibited true true false = false := by decide

/- 原文
第三十七条　违反本条例规定，有下列行为之一的，由农业农村部门依照《中华人民共和国动物防疫法》《山东省动物防疫条例》等法律、法规的规定予以处罚：
（一）违反本条例第九条、第十六条第一款规定，未为犬只进行免疫或者犬只免疫证损毁、遗失未及时补办的；
（二）违反本条例第二十七条规定，未对患有或者疑似患有狂犬病的犬只采取隔离控制措施或者未及时向农业农村部门报告的；
（三）违反本条例第二十八条规定，未按照规定处理或者随意弃置犬只尸体的。
违反本条例第十条第二款、第十六条第一款规定，在重点管理区内，未为犬只植入电子标识或者损毁、遗失电子标识未补植的，由农业农村部门责令限期改正；逾期不改正的，处二百元的罚款。
-/

/- 电子标识限期改正。重点管理区电子标识未植入或损毁遗失后未补植，由农业农村部门责令限期改正。 -/
def electronicIdentifierCorrection (priorityManagementZone requiredIdentifierMissing : Bool) : Bool :=
  priorityManagementZone && requiredIdentifierMissing

theorem electronicIdentifierCorrection_rule (priorityManagementZone requiredIdentifierMissing : Bool) (h₁ : priorityManagementZone = true) (h₂ : requiredIdentifierMissing = true) :
    electronicIdentifierCorrection priorityManagementZone requiredIdentifierMissing = true := by
  simp [electronicIdentifierCorrection, h₁, h₂]

example : electronicIdentifierCorrection true true = true := by decide
example : electronicIdentifierCorrection true false = false := by decide

end LocalLaw.«山东省».«泰安市».«泰安市养犬管理条例»
