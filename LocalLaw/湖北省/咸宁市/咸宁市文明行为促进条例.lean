import Std

/- 《咸宁市文明行为促进条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2022-04-26，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市文明行为促进条例»

/- 原文
第十三条　公民应当遵守下列乡村行为规范：
（一）维护村容村貌，保持房前屋后环境整洁；
（二）圈养家畜家禽，保持卫生清洁，不影响周边生活环境；
（三）不占用道路打场晒粮；
（四）妥善处理农用薄膜、化肥和农药包装废弃物等农业固体废物，防止污染环境；
（五）保护古民居、古桥、古树名木等人文和自然资源；
（六）其他乡村行为规范。
-/

/- 第三项。不得占用道路打场晒粮 -/
def ViolatesRoadUse (occupiesRoad handlesGrain : Bool) : Bool :=
  occupiesRoad && handlesGrain

theorem roadGrainUseViolation : ViolatesRoadUse true true = true := rfl

example : ViolatesRoadUse true true = true := by decide
example : ViolatesRoadUse false true = false := by decide

/- 原文
第二十一条　商品经营者和服务提供者应当依法经营、诚实守信、公平竞争、文明服务，不占道经营、出店经营和违反规定摆摊设点，不销售假冒伪劣、侵权商品，不擅自向他人拨打商业电话、发送商业信息。
-/

/- 占道经营、出店经营和摆摊设点。存在任一禁止的经营情形即违反该部分规定 -/
def ViolatesTradingLocationRule
    (occupiesRoad tradesOutsideShop unauthorizedStall : Bool) : Bool :=
  occupiesRoad || tradesOutsideShop || unauthorizedStall

theorem unauthorizedStallViolates :
    ViolatesTradingLocationRule false false true = true := rfl

example : ViolatesTradingLocationRule false true false = true := by decide
example : ViolatesTradingLocationRule false false false = false := by decide

/- 原文
第四十三条　单位和个人有权劝阻、制止、投诉、举报不文明行为，对文明行为促进工作提出意见和建议。
市、县（市、区）人民政府应当建立健全文明行为促进工作投诉、举报制度。有关单位接到投诉、举报应当及时处理，反馈处理情况，并为投诉人、举报人保密。
-/

/- 第二款有关单位收到投诉、举报后的义务。收到投诉或举报后须及时处理、反馈处理情况并保密 -/
def MeetsIntakeDuties
    (complaint report handledPromptly feedback confidential : Bool) : Bool :=
  !(complaint || report) || (handledPromptly && feedback && confidential)

theorem reportWithoutConfidentialityFails :
    MeetsIntakeDuties false true true true false = false := rfl

example : MeetsIntakeDuties true false true true true = true := by decide
example : MeetsIntakeDuties true false true false true = false := by decide

end LocalLaw.«湖北省».«咸宁市».«咸宁市文明行为促进条例»


/- 《咸宁市文明行为促进条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2022-04-26，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市文明行为促进条例».Extra26

/- 原文
第二十六条　鼓励公民无偿献血和自愿捐献人体细胞、组织、器官、遗体，尊重捐献者的捐献意愿、捐献行为和人格尊严，捐献者及其配偶等近亲属依法享受优待或者礼遇。
-/

/- 节选建模：捐献者的意愿、行为及人格尊严，以及捐献者和近亲属的法定待遇。对捐献者的尊重同时涵盖捐献意愿、捐献行为及人格尊严。捐献者及配偶等近亲属依适用法律享受优待或者礼遇，具体待遇及其条件由适用法律确定。 -/
def article26RespectsDonor (respectsWishes respectsAction respectsDignity : Bool) : Bool :=
  respectsWishes && respectsAction && respectsDignity

def article26EnjoysBenefit (isDonor isCloseRelative statutoryPreference statutoryCourtesy : Bool) : Bool :=
  (isDonor || isCloseRelative) && (statutoryPreference || statutoryCourtesy)

theorem article26RespectRequiresAllThree (wishes action dignity : Bool) :
    article26RespectsDonor wishes action dignity = true ↔
      wishes = true ∧ action = true ∧ dignity = true := by
  cases wishes <;> cases action <;> cases dignity <;> decide

theorem article26BenefitRequiresCoveredPerson
    (isDonor isCloseRelative statutoryPreference statutoryCourtesy : Bool) :
    article26EnjoysBenefit isDonor isCloseRelative statutoryPreference statutoryCourtesy = true ↔
      (isDonor = true ∨ isCloseRelative = true) ∧
      (statutoryPreference = true ∨ statutoryCourtesy = true) := by
  cases isDonor <;> cases isCloseRelative <;>
    cases statutoryPreference <;> cases statutoryCourtesy <;> decide

example : article26RespectsDonor true true true = true := by decide
example : article26RespectsDonor true true false = false := by decide
example : article26EnjoysBenefit true false true false = true := by decide
example : article26EnjoysBenefit false true false true = true := by decide
example : article26EnjoysBenefit false false true true = false := by decide
example : article26EnjoysBenefit true true false false = false := by decide

end LocalLaw.«湖北省».«咸宁市».«咸宁市文明行为促进条例».Extra26
