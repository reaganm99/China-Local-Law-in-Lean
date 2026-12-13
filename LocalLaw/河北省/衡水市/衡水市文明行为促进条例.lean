import Std

/- 《衡水市文明行为促进条例》
衡水市人民代表大会常务委员会 · 索引公布日 2023-06-08，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市文明行为促进条例»

/- 原文
第七条　文明行为促进是全社会的共同责任。
国家机关应当在文明行为促进工作中发挥示范作用。
企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、制止、投诉和举报。
国家工作人员、人大代表、政协委员、先进模范人物以及其他社会公众人物应当在文明行为促进工作中发挥表率作用。
-/

/- 文明行为促进参与和意见建议。列举的组织和个人有权提出意见和建议。 -/
inductive Participant where
  | enterpriseOrInstitution | socialGroup | otherOrganization | individual | stateOrgan
  deriving DecidableEq

def listedForSuggestions : Participant → Bool
  | .stateOrgan => false
  | _ => true

theorem listedParticipantsMayOfferSuggestions (p : Participant) (h : p ≠ .stateOrgan) :
    listedForSuggestions p = true := by
  cases p <;> simp_all [listedForSuggestions]

example : listedForSuggestions .socialGroup = true := rfl
example : listedForSuggestions .stateOrgan = false := rfl

/- 原文
第十四条　村民应当遵守村规民约，培育文明乡风，传承优秀乡土文化，养成文明健康生活方式，自觉遵守下列文明行为规范：
（一）勤俭持家，反对铺张浪费，革除陈规陋习；
（二）保持街道和庭院干净整洁，不随意堆放杂物；
（三）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；
（四）遵守道路安全规定，不在公路打场晒粮；
（五）不乱丢弃农药、化肥、兽药等包装物及农用塑料薄膜等农业生产废弃物；
（六）其他文明乡村建设行为规范。
-/

/- 村民文明乡风规范。列举的村民行为规范涵盖街道和庭院清洁、堆放杂物以及家禽家畜圈养卫生。 -/
def villageCleanlinessAndKeeping (cleanStreet cleanYard noArbitraryPiles penned
    cleanPens surroundingsUnaffected : Bool) : Bool :=
  cleanStreet && cleanYard && noArbitraryPiles && penned && cleanPens && surroundingsUnaffected

theorem cleanlinessAndAnimalKeepingRequireEveryCondition
    (street yard piles penned pens surroundings : Bool)
    (h : villageCleanlinessAndKeeping street yard piles penned pens surroundings = true) :
    street = true ∧ yard = true ∧ piles = true ∧ penned = true ∧ pens = true ∧
      surroundings = true := by
  simpa [villageCleanlinessAndKeeping, Bool.and_eq_true, and_assoc] using h

example : villageCleanlinessAndKeeping true true true true true true = true := rfl
example : villageCleanlinessAndKeeping true false true true true true = false := rfl

end LocalLaw.«河北省».«衡水市».«衡水市文明行为促进条例»


/- 《衡水市文明行为促进条例》
衡水市人民代表大会常务委员会 · 索引公布日 2023-06-08，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市文明行为促进条例».Extra23

/- 原文
第二十三条　鼓励和支持公民无偿献血和自愿捐献造血干细胞、人体器官（组织）、遗体，依法保障捐献者本人及其配偶和直系亲属的合法权益。
-/

/- 捐献者及其亲属权益保障。依法保障捐献者本人、配偶及直系亲属的合法权益。 -/
inductive Relationship where
  | donor | spouse | linealRelative | other
  deriving DecidableEq

def protectedRight (relationship : Relationship) (lawful : Bool) : Bool :=
  lawful && match relationship with
    | .donor | .spouse | .linealRelative => true
    | .other => false

theorem spouseInProtectedScope :
    protectedRight .spouse true = true := by decide

example : protectedRight .linealRelative true = true := by decide
example : protectedRight .other true = false := by decide
example : protectedRight .donor false = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市文明行为促进条例».Extra23
