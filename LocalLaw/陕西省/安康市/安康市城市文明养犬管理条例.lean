import Std

/- 《安康市城市文明养犬管理条例》
安康市人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
-/

namespace LocalLaw.«陕西省».«安康市».«安康市城市文明养犬管理条例»

/- 原文
第二条　本条例适用于本市城市建成区、县城建成区和市、县（市、区）人民政府确定实行城镇化管理的其他区域，具体范围由市、县（市、区）人民政府划定并向社会公布。
军用、警用、应急救援、科研、残疾人辅助、演出单位表演等特定用途犬只的管理，按照国家和省有关规定执行。
-/

/- 第一款的地域适用。建成区或政府确定实行城镇化管理的其他区域属于范围，范围由政府划定公布 -/
def dogArea (cityBuilt countyBuilt otherDesignated : Bool) : Bool :=
  cityBuilt || countyBuilt || otherDesignated

def dogScopePublication (governmentDelineated publicized : Bool) : Bool :=
  governmentDelineated && publicized

theorem dogTerritorialScope : dogArea false false false = false := by decide

example : dogArea false false true = true := by decide
example : dogScopePublication true false = false := by decide

/- 原文
第五条　市、县（市、区）人民政府有关行政主管部门按照职责分工做好养犬管理工作：
公安机关负责统筹协调养犬管理工作，依法开展养犬管理登记、年检，捕杀狂犬，查处违法养犬行为，配合有关部门开展相关养犬执法、应急处置等工作。
市容环境卫生行政主管部门负责查处养犬影响城市市容和环境卫生的违法行为。
农业农村行政主管部门负责犬只免疫登记、检疫管理、疫病监测和诊疗管理，以及犬只收容留检场所疫病防控和犬只尸体无害化处理的指导。
卫生健康行政主管部门负责人类狂犬病疫情监测、健康教育和犬伤规范化处置，做好人用狂犬病疫苗接种及狂犬病病人救治工作。
市场监管行政主管部门负责对犬只交易活动进行监督管理，对违法经营行为进行查处。
住房和城乡建设行政主管部门负责监督指导物业服务企业做好小区养犬管理工作。
财政部门负责将养犬管理工作经费纳入本级财政预算予以保障。
其他有关行政主管部门应当按照各自职责做好养犬管理相关工作。
-/

/- 部门分工中的市场监管、住建和财政职责。市场监管部门监督犬只交易和查处违法经营，住建部门指导监督物业企业，财政部门纳入预算 -/
def dogCivilDepartmentsCheck (marketSupervision unlawfulTradeEnforcement propertySupervision budgetSupport : Bool) : Bool :=
  marketSupervision && unlawfulTradeEnforcement && propertySupervision && budgetSupport

theorem dogCivilDepartments : dogCivilDepartmentsCheck true true true true = true ∧
    dogCivilDepartmentsCheck true true true false = false := by decide

example : dogCivilDepartmentsCheck true true true true = true := by decide
example : dogCivilDepartmentsCheck true true true false = false := by decide

/- 原文
第十四条　养犬人应当自养犬登记证有效期满前三十日内，按照规定进行犬只狂犬病免疫接种，并办理年检。
-/

/- 年检时间。按登记证有效期届满前三十日检验年检时间，采用距届满剩余天数 -/
def annualReviewWindow (daysUntilExpiration : Int) : Bool :=
  decide (0 < daysUntilExpiration ∧ daysUntilExpiration ≤ 30)

theorem dogAnnualCheck : annualReviewWindow 30 = true ∧ annualReviewWindow 31 = false := by decide

example : annualReviewWindow 1 = true := by decide
example : annualReviewWindow (-1) = false := by decide

/- 原文
第十五条　养犬人姓名、地址、联系方式等登记信息有变更的，养犬人应当在三十日内到公安机关或者通过养犬管理信息系统办理变更。
自愿将犬只送交收容留检场所或者犬只死亡的，养犬人应当在三十日内到公安机关办理注销手续。
-/

/- 变更及注销的期限和渠道。登记信息变更后三十日内向公安机关或信息系统办理，送交收容场所或犬只死亡后三十日内向公安机关注销 -/
inductive DogFilingChannel where
  | police
  | online
  deriving DecidableEq

def dogChange (elapsed : Nat) (_channel : DogFilingChannel) : Bool :=
  decide (elapsed ≤ 30)

def dogCancellation (elapsed : Nat) (channel : DogFilingChannel) : Bool :=
  decide (elapsed ≤ 30 ∧ channel = .police)

theorem dogRegistrationChannels :
    dogChange 30 .online = true ∧ dogCancellation 30 .online = false := by decide

example : dogCancellation 30 .police = true := by decide
example : dogChange 31 .police = false := by decide

/- 原文
第十七条　养犬人应当依法养犬、文明养犬，尊重社会公德，遵守公共秩序，不得损害公共利益，不得妨碍他人生活。
-/

/- 文明养犬义务。核查依法文明养犬、尊重公德、遵守公共秩序，以及保护公共利益和避免妨碍他人生活 -/
def civilDogKeepingCheck (lawful civil morals order preservesPublicInterest respectsNeighbors : Bool) : Bool :=
  lawful && civil && morals && order && preservesPublicInterest && respectsNeighbors

theorem civilDogKeeping : civilDogKeepingCheck true true true true true true = true ∧
    civilDogKeepingCheck true true true true true false = false := by decide

example : civilDogKeepingCheck true true true true true true = true := by decide
example : civilDogKeepingCheck true true true true true false = false := by decide

/- 原文
第二十八条　市、县（市、区）人民政府根据本地实际，在城市建成区、县城建成区和实行城镇化管理区以外的区域设置犬只收容留检场所。
犬只收容留检场所负责流浪犬、无证犬、暂扣和没收犬等犬只的收容、认领和处置等管理工作，应当对收容犬只登记造册，采取免疫、诊疗措施，制定犬只防疫、领养等制度。收容犬只不得用于繁殖、交易等活动。禁止宰杀收容救助的犬只。
鼓励有条件的动物保护组织、单位或者个人在城市建成区、县城建成区和实行城镇化管理区以外的区域设立犬只收容留检场所。设立的收容留检场所应当符合动物防疫条件，接受相关部门监督。
-/

/- 场所选址及登记造册。所列三类城镇区域之外可设收容场所，场所应登记收容犬只 -/
def shelterOutsideUrbanArea (cityBuilt countyBuilt urbanManagement : Bool) : Bool :=
  !(cityBuilt || countyBuilt || urbanManagement)

def shelterRegistration (admitted registered : Bool) : Bool :=
  !admitted || registered

theorem dogShelterSiting : shelterOutsideUrbanArea false false true = false := by decide

example : shelterOutsideUrbanArea false false false = true := by decide
example : shelterRegistration true false = false := by decide

/- 原文
第三十二条　违反本条例第八条第一款规定，饲养烈性犬、大型犬的，由公安机关按照《中华人民共和国治安管理处罚法》等法律法规进行处理。
-/

/- 处罚分工。违反第八条第一款饲养烈性犬或大型犬的由公安机关依法处理 -/
def dogEnforcementCheck (violatedArticle8 aggressiveOrLarge policeHandling legalBasis : Bool) : Bool :=
  !(violatedArticle8 && aggressiveOrLarge) || (policeHandling && legalBasis)

theorem dogEnforcement : dogEnforcementCheck true true false true = false := by decide

example : dogEnforcementCheck true true true true = true := by decide
example : dogEnforcementCheck true true false true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市城市文明养犬管理条例»


/- 《安康市城市文明养犬管理条例》
安康市人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
-/

namespace LocalLaw.«陕西省».«安康市».«安康市城市文明养犬管理条例».Extra7

/- 原文
第七条　养犬人应当按照犬只狂犬病免疫规定，定期到动物诊疗机构或者免疫接种点对饲养的犬只进行狂犬病免疫接种，取得犬只免疫证明。
-/

/- 养犬人凭证取得义务。养犬人依规到动物诊疗机构或免疫接种点取得犬只免疫证明 -/
def dogImmunizationProofDuty (dogKeeper veterinaryInstitution immunizationSite receivedDogImmunizationCertificate : Bool) : Bool :=
  dogKeeper && (veterinaryInstitution || immunizationSite) && receivedDogImmunizationCertificate

theorem dogImmunizationProofDutyBoundary :
    dogImmunizationProofDuty true true true true = true ∧ dogImmunizationProofDuty true true true false = false := by decide

example : dogImmunizationProofDuty true true true true = true := by decide
example : dogImmunizationProofDuty true true true false = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市城市文明养犬管理条例».Extra7
