import Std

/- 《桂林市养犬管理条例》
桂林市人民代表大会常务委员会 · 索引公布日 2022-04-01，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市养犬管理条例»

/- 原文
第一条　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会秩序和环境卫生，根据《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》等法律法规，结合本市实际，制定本条例。
-/

/- 条例目的。同时列出人身安全健康与社会秩序环境卫生两组目的，可用于核验目的覆盖。 -/
def purposeCoverageRule (safetyHealth orderSanitation : Bool) : Bool :=
  safetyHealth && orderSanitation
theorem purposeCoverage (safetyHealth : Bool) : purposeCoverageRule safetyHealth false = false := by
  cases safetyHealth <;> rfl
example : purposeCoverageRule true true = true := by decide
example : purposeCoverageRule true false = false := by decide

/- 原文
第三条　本市养犬管理遵循禁限结合、养犬人自律、政府监管、社会参与、公众监督的原则。
-/

/- 养犬管理原则。禁限结合、养犬人自律、政府监管、社会参与和公众监督为并列原则。 -/
def principlesCoverageRule (combined keeper government participation oversight : Bool) : Bool :=
  combined && keeper && government && participation && oversight
theorem principlesCoverage (participation : Bool) : principlesCoverageRule true true true participation false = false := by
  cases participation <;> rfl
example : principlesCoverageRule true true true true true = true := by decide
example : principlesCoverageRule true true false true true = false := by decide

/- 原文
第五条　公安机关是养犬管理工作的主管部门，负责限制养犬区内养犬登记，发放犬牌，建立养犬信息管理系统，管理犬只收容救助场所；做好禁止养犬区和限制养犬区狂犬、流浪犬控制和处置，受理违法养犬行为的举报，依法查处违法违规养犬行为。
城市管理部门负责查处因养犬破坏市容环境卫生的行为，配合查处无证养犬、违法携犬出户等行为。
农业农村部门负责犬只狂犬病认定、防疫、疫情监测，对动物诊疗机构犬类免疫接种狂犬病疫苗和出具免疫证明进行监督，并对饲养犬只的单位和个人履行免疫义务的情况进行监督检查，指导犬只无害化处理，会同公安机关确定烈性犬和大型犬犬只品种。
卫生健康部门负责人类狂犬病疫情监测、人用狂犬病疫苗注射和狂犬病人救治工作。
市场监督管理部门负责对涉犬经营单位依法进行登记和监督管理，将相关登记信息通报公安机关，对违法违规经营行为进行查处。
发展和改革、教育、财政、自然资源、住房和城乡建设、文化广电和旅游、林业和园林等有关行政主管部门在职责范围内协助做好养犬管理工作。
-/

/- 市场监管部门行政职责。涉犬经营单位登记监督及违法违规经营查处，均属于市场监管部门职责。 -/
def marketOversightRule (businessRegistrationOversight unlawfulBusinessEnforcement : Bool) : Bool :=
  businessRegistrationOversight || unlawfulBusinessEnforcement
theorem marketOversight (unlawfulBusinessEnforcement : Bool) : marketOversightRule true unlawfulBusinessEnforcement = true := by
  rfl
example : marketOversightRule false true = true := by decide
example : marketOversightRule false false = false := by decide

/- 原文
第二十一条　携带犬只出户应当采取措施防止犬只伤人、疫病传播，并遵守下列规定：
（一）在限制养犬区内，犬只应当佩戴犬牌，并由具有完全民事行为能力的人牵引，主动避让老年人、残疾人、孕妇和儿童；
（二）在限制养犬区内，用长度为1.5米以下的犬绳（链）牵引，使犬只保持在可控范围；
（三）携犬乘坐电梯或者通过狭窄通道，应当避让他人，并为犬只佩戴嘴套或者将犬只装入犬袋（笼）；
（四）不得组织斗犬活动或者放任犬只互斗；
（五）即时清除犬只粪便；
（六）不得放任犬只恐吓他人、驱使犬只伤害他人；
（七）携犬乘坐小型出租汽车，应当征得驾驶人同意，并为犬只佩戴嘴套或者将犬只装入犬袋（笼）。
-/

/- 携犬乘小型出租汽车。携犬乘小型出租车应征得司机同意，并使用嘴套或者犬袋、犬笼。 -/
def dogTaxiCompliantRule (consent muzzle carrier : Bool) : Bool :=
  consent && (muzzle || carrier)
theorem dogTaxiCompliant (muzzle carrier : Bool) : dogTaxiCompliantRule false muzzle carrier = false := by
  rfl
example : dogTaxiCompliantRule true false true = true := by decide
example : dogTaxiCompliantRule false true true = false := by decide

/- 原文
第二十四条　从事犬只养殖、交易等生产经营活动的，应当符合法律法规规定的经营条件，并遵守下列规定：
（一）对养殖的犬只按照规定定期免疫接种狂犬病疫苗并申请登记；
（二）有效制止犬吠，不得影响他人正常工作和休息；
（三）犬只养殖、交易场所符合国家规定的防疫条件，并做好免疫、消毒等防疫工作；
（四）进行犬只交易时，向购买者提供合法有效的动物检疫合格证明或者养犬登记证、犬牌。
限制养犬区内禁止从事犬只经营性养殖活动。
-/

/- 限制养犬区经营性养殖限制。在限制养犬区从事经营性养殖属于禁止行为。 -/
def commercialBreedingProhibitedRule (restrictedZone commercialBreeding : Bool) : Bool :=
  restrictedZone && commercialBreeding
theorem commercialBreedingProhibited (restrictedZone : Bool) : commercialBreedingProhibitedRule restrictedZone false = false := by
  cases restrictedZone <;> rfl
example : commercialBreedingProhibitedRule true true = true := by decide
example : commercialBreedingProhibitedRule true false = false := by decide

/- 原文
第三十三条　违反本条例第二十八条第一款规定，犬只收容救助场所收容救助犬只，不依法办理养犬登记的，由公安机关责令限期改正，处每只五百元罚款；逾期不改正的，没收犬只。
-/

/- 未登记救助犬只的罚款及没收。未登记时按犬只数每只五百元罚款，逾期不改正的没收。 -/
def shelterFine (unregistered : Bool) (dogs : Nat) : Nat :=
  if unregistered then dogs * 500 else 0
def shelterConfiscation (unregistered overdueUncorrected : Bool) : Bool :=
  unregistered && overdueUncorrected
theorem shelterFinePerDog (dogs : Nat) : shelterFine true (dogs + 1) = shelterFine true dogs + 500 := by
  simp [shelterFine, Nat.add_mul]
example : shelterFine true 3 = 1500 ∧ shelterConfiscation true true = true := by decide
example : shelterFine false 3 = 0 ∧ shelterConfiscation true false = false := by decide

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市养犬管理条例»
