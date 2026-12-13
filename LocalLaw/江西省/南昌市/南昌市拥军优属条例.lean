import Std

/- 《南昌市拥军优属条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128756498334d
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市拥军优属条例»

/- 原文
第一条　为了做好拥军优属工作，加强军政、军民团结，促进国防建设，根据《中华人民共和国国防法》《中华人民共和国兵役法》《军人抚恤优待条例》等有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 优抚相关立法目的。做好拥军优属工作以及加强军政军民团结属于立法目的 -/
def supportPurpose (supportsServiceFamilies supportsCivilRelations : Bool) : Bool :=
  supportsServiceFamilies && supportsCivilRelations
theorem supportPurposeCriterion : supportPurpose false true = false := by
  decide
example : supportPurpose true true = true := by decide
example : supportPurpose false true = false := by decide

/- 原文
第三条　本条例所称优抚对象，是指中国人民解放军和中国人民武装警察部队现役军人（以下简称现役军人）、服现役或者退出现役的残疾军人以及复员军人、退伍军人、烈士遗属、因公牺牲军人遗属、病故军人遗属、现役军人家属。
-/

/- 优抚对象的军人家属类别。烈士、因公牺牲军人和病故军人的遗属以及现役军人家属属于优抚对象 -/
def eligibleServiceFamily (martyrSurvivor dutyDeathSurvivor illnessDeathSurvivor activeServiceFamily : Bool) : Bool :=
  martyrSurvivor || dutyDeathSurvivor || illnessDeathSurvivor || activeServiceFamily
theorem eligibleServiceFamilyCriterion (a b c : Bool) : eligibleServiceFamily a b c true = true := by
  cases a <;> cases b <;> cases c <;> rfl
example : eligibleServiceFamily false false true false = true := by decide
example : eligibleServiceFamily false false false false = false := by decide

/- 原文
第十条　各级人民政府、有关单位和公民应当支持和配合部队完成军事训练、防卫作战、战备勤务、科研试验、国防施工、抢险救灾等任务，帮助部队解决实际问题。
-/

/- 抢险救灾事项的支持和配合。条文列明各级人民政府、有关单位和公民在抢险救灾任务中的支持及配合义务 -/
def disasterReliefCooperation (listedActor disasterReliefTask : Bool) : Bool :=
  listedActor && disasterReliefTask
theorem disasterReliefCooperationCriterion : disasterReliefCooperation false true = false := by
  decide
example : disasterReliefCooperation true true = true := by decide
example : disasterReliefCooperation false true = false := by decide

/- 原文
第十四条　部队因国防建设需要征用土地或者临时使用土地，市和县、区人民政府及其国土资源主管部门应当依法优先办理。
部队用国防经费和地方政府拨给的经费建造营房及其他军事设施，除法律、法规规定的税费外，不得收取其他费用。
-/

/- 建造营房及其他设施的收费限制。以所列国防经费和地方拨款建造时，仅能收取法律、法规规定的税费 -/
def constructionChargeBarred (specifiedConstruction coveredFunding statutoryCharge : Bool) : Bool :=
  specifiedConstruction && coveredFunding && !statutoryCharge
theorem constructionChargeBarredCriterion (construction funding : Bool) : constructionChargeBarred construction funding true = false := by
  cases construction <;> cases funding <;> rfl
example : constructionChargeBarred true true false = true := by decide
example : constructionChargeBarred true true true = false := by decide

/- 原文
第十六条　本市行政区域内的公路、桥梁、渡口、隧道、城市道路和公共停车场对军用机动车辆免收通行费和停车费。
-/

/- 通行费和停车费减免。本市所列交通设施对军用机动车免收通行费和停车费 -/
def vehicleFeeExemption (insideCity listedFacility militaryMotorVehicle : Bool) : Bool :=
  insideCity && listedFacility && militaryMotorVehicle
theorem vehicleFeeExemptionCriterion : vehicleFeeExemption false true true = false := by
  decide
example : vehicleFeeExemption true true true = true := by decide
example : vehicleFeeExemption false true true = false := by decide

/- 原文
第十八条　残疾军人凭《中华人民共和国残疾军人证》、义务兵凭《中国人民解放军士兵证》免费乘坐市内公共汽车、电车和轨道交通工具。其他现役军人和军队退休人员免费乘坐市内公共汽车、电车和轨道交通工具，具体办法由市人民政府制定。
残疾军人乘坐火车、轮船、国内客机、长途汽车，按照有关规定享受票价减价优待。
-/

/- 凭证免费乘坐市内公共交通。残疾军人和义务兵凭对应证件免费乘坐列明市内交通工具 -/
def freeLocalTransitWithCredential (listedTransit disabledWithCredential conscriptWithCredential : Bool) : Bool :=
  listedTransit && (disabledWithCredential || conscriptWithCredential)
theorem freeLocalTransitWithCredentialCriterion (disabledWithCredential conscriptWithCredential : Bool) : freeLocalTransitWithCredential false disabledWithCredential conscriptWithCredential = false := by
  rfl
example : freeLocalTransitWithCredential true false true = true := by decide
example : freeLocalTransitWithCredential true false false = false := by decide

/- 原文
第十九条　现役军人、残疾军人、军队离退休人员持有效证件参观纪念馆、博物馆、国防和爱国主义教育基地，游览公园、动物园、旅游景点免购门票；在公共停车场临时停放自行车、摩托车，免缴停车费。
-/

/- 证件与门票减免。条文所列人员持有效证件进入所列场所时免购门票 -/
def admissionExemption (eligiblePerson validCredential listedVenue : Bool) : Bool :=
  eligiblePerson && validCredential && listedVenue
theorem admissionExemptionCriterion : admissionExemption false true true = false := by
  decide
example : admissionExemption true true true = true := by decide
example : admissionExemption false true true = false := by decide

/- 原文
第二十三条　符合安置条件的退伍军人待安置期间，由安置退伍军人所在的县、区人民政府按照不低于当地最低生活水平的原则发给生活补助费。
-/

/- 待安置期间生活补助。符合安置条件的退伍军人待安置时，生活补助不低于当地最低生活水平 -/
def placementAllowanceDue (eligible awaitingPlacement : Bool) (localMinimum allowance : Nat) : Bool :=
  eligible && awaitingPlacement && decide (localMinimum ≤ allowance)
theorem placementAllowanceDueCriterion (localMinimum allowance : Nat) : placementAllowanceDue true true localMinimum allowance = true ↔ localMinimum ≤ allowance := by
  simp [placementAllowanceDue]
example : placementAllowanceDue true true 500 500 = true := by decide
example : placementAllowanceDue true true 500 499 = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市拥军优属条例»
