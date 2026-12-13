import Std

/- 《武威市献血条例》
武威市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
-/

namespace LocalLaw.«甘肃省».«武威市».«武威市献血条例»

/- 原文
第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，规范和推动献血事业健康发展，弘扬社会主义核心价值观，根据《中华人民共和国献血法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。选取规范并推动献血事业发展的目的，将规范与推动分别作为该项立法目标的要素。 -/
def art1Requirements (regulatesDonation promotesDevelopment : Bool) : Bool :=
  regulatesDonation && promotesDevelopment

theorem developmentAloneDoesNotCoverRegulation (promotesDevelopment : Bool) :
    art1Requirements false promotesDevelopment = false := by
  simp [art1Requirements]

example : art1Requirements true true = true := by decide
example : art1Requirements false true = false := by decide

/- 原文
第二条　本市行政区域内的献血、采血、供血、临床用血及其监督管理活动，适用本条例。
法律、法规对献血、采血、供血、临床用血及其监督管理活动已有规定的，依照其规定执行。
-/

/- 地域范围与既有规定的衔接。以市域内列举活动且法律、法规未已有规定界定可直接适用本条例所选规则的情形。 -/
def art2Requirements (inCity listedActivity noExistingRule : Bool) : Bool :=
  inCity && listedActivity && noExistingRule

theorem outOfCityActivityOutsideDirectScope (listedActivity noExistingRule : Bool) :
    art2Requirements false listedActivity noExistingRule = false := by
  simp [art2Requirements]

example : art2Requirements true true true = true := by decide
example : art2Requirements false true true = false := by decide

/- 原文
第三条　献血工作坚持政府主导、多方协同、社会参与、公民自愿的原则。
-/

/- 工作原则。将政府主导、多方协同、社会参与与公民自愿作为工作原则的并列要素。 -/
def art3Requirements (governmentLed coordinated publicParticipates voluntary : Bool) : Bool :=
  governmentLed && coordinated && publicParticipates && voluntary

theorem participatoryProcessStillNeedsGovernmentLeadership (coordinated publicParticipates voluntary : Bool) :
    art3Requirements false coordinated publicParticipates voluntary = false := by
  simp [art3Requirements]

example : art3Requirements true true true true = true := by decide
example : art3Requirements false true true true = false := by decide

/- 原文
第十三条　市中心血站应当严格遵守相关法律、法规和操作规程，依法执业，为献血者提供安全、卫生、便利的条件和良好的献血服务，公开固定献血屋（点）、流动献血车的服务时间、地址和联系方式等信息，方便公民献血。
-/

/- 献血服务信息公开。固定献血屋（点）和流动献血车均应公开服务时间、地址和联系方式。 -/
def art13Requirements (siteSchedule siteAddress siteContact vehicleSchedule vehicleAddress vehicleContact : Bool) : Bool :=
  siteSchedule && siteAddress && siteContact && vehicleSchedule && vehicleAddress && vehicleContact

theorem missingScheduleLeavesDisclosureIncomplete (siteAddress siteContact vehicleSchedule vehicleAddress vehicleContact : Bool) :
    art13Requirements false siteAddress siteContact vehicleSchedule vehicleAddress vehicleContact = false := by
  simp [art13Requirements]

example : art13Requirements true true true true true true = true := by decide
example : art13Requirements false true true true true true = false := by decide

/- 原文
第十五条　全血献血者每次可以选择捐献全血二百毫升、三百毫升或者四百毫升血液，两次间隔时间不少于六个月；单采血小板献血者每次可以捐献一至两个治疗单位，两次间隔时间不少于两周；其他有关献血量和间隔时间按照国家规定执行。
严格禁止血站违反前款规定对献血者超量、频繁采集血液。
-/

/- 末分句的转引范围。对本条未列明的其他献血量和间隔时间事项转引国家规定。前两分句的具体条件及所引文件内容另核。 -/
inductive DonationQuestion where
  | amount | interval | other
  deriving DecidableEq

def nationalReference (q : DonationQuestion) (expresslyCovered : Bool) : Bool :=
  !expresslyCovered && (decide (q = .amount) || decide (q = .interval))

theorem otherIntervalReferred : nationalReference .interval false = true := rfl
example : nationalReference .amount false = true := rfl
example : nationalReference .amount true = false := rfl
example : nationalReference .other false = false := rfl

/- 原文
第十八条　对献血者及其配偶、直系亲属，医疗机构按照有关规定优先安排临床用血。
-/

/- 用血优先安排的人员范围。献血者、其配偶和直系亲属属于条文明列的优先安排对象，具体安排按有关规定。 -/
inductive BloodPriorityRelationship where
  | donor | spouse | linealRelative | collateralRelative | other

def listedForBloodPriority : BloodPriorityRelationship → Bool
  | .donor | .spouse | .linealRelative => true
  | .collateralRelative | .other => false

theorem collateralRelativeNotListed : listedForBloodPriority .collateralRelative = false := by decide

example : listedForBloodPriority .donor = true := by decide
example : listedForBloodPriority .linealRelative = true := by decide
example : listedForBloodPriority .other = false := by decide

/- 原文
第二十条　荣获无偿献血奉献奖、无偿捐献造血干细胞奖的献血者在本市行政区域内免费游览政府投资主办的景区、免费乘坐城市公交、免交公立医疗机构普通门诊诊察费。
-/

/- 免费乘坐城市公交。取得条文所列任一奖项的献血者在本市行政区域内免费乘坐城市公交。 -/
def freeCityBus (inCity donationAward stemCellDonationAward : Bool) : Bool :=
  inCity && (donationAward || stemCellDonationAward)

theorem eitherAwardSufficesForLocalBus :
    freeCityBus true true false = true ∧ freeCityBus true false true = true := by decide

example : freeCityBus true false true = true := by decide
example : freeCityBus false true true = false := by decide
example : freeCityBus true false false = false := by decide

end LocalLaw.«甘肃省».«武威市».«武威市献血条例»
