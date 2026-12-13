import Std

/- 《长春市保护老年人合法权益条例》
长春市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282258096443
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
-/

namespace LocalLaw.«吉林省».«长春市».«长春市保护老年人合法权益条例»

/- 原文
第十二条　保护老年人的房产所有权、租赁权、居住权。
（一）子女和亲属不得强行挤占老年人的住房；未经老年人同意，子女和亲属不得将产权属于老年人的房屋出卖、出租或者拆除；
（二）住房发生拆迁、对换、翻建、变更租赁关系等情况时，子女和亲属不得趁机改变老年人应有的居住条件；
（三）城镇小区开发和房屋改造，对属于社会救济户的老年人，应免收房屋扩大面积款等费用，并在楼层、朝向上给予照顾；
（四）赡养人不得以任何借口强迫老年人夫妇分居。
-/

/- 第一项后半句。子女或亲属未经同意不得出卖、出租或拆除老年人产权房屋 -/
inductive HousingAct where
  | sell | rent | demolish | other
  deriving DecidableEq

def housingDispositionProhibited
    (childOrRelative elderOwned consent : Bool) (action : HousingAct) : Prop :=
  childOrRelative = true ∧ elderOwned = true ∧ consent = false ∧
    (action = .sell ∨ action = .rent ∨ action = .demolish)

theorem unconsented_lease_prohibited (childOrRelative elderOwned consent : Bool)
    (hRelation : childOrRelative = true) (hTitle : elderOwned = true)
    (hConsent : consent = false) :
    housingDispositionProhibited childOrRelative elderOwned consent .rent :=
  ⟨hRelation, hTitle, hConsent, Or.inr (Or.inl rfl)⟩

example : housingDispositionProhibited true true false .rent := by
  unfold housingDispositionProhibited
  decide

example : ¬ housingDispositionProhibited true true true .rent := by
  unfold housingDispositionProhibited
  decide

/- 原文
第二十七条　本条例的下列用语含义是：
（一）本条例所指老年人，是指六十周岁以上（含六十周岁）的公民；
（二）子女系指婚生子女、非婚生子女、养子女和受老年人抚养教育过的继子女；
（三）赡养人系指老年人的子女和子女已经死亡的有负担能力的孙子女、外孙子女。
-/

/- 第三项孙子女、外孙子女分支。在子女已经死亡时，有负担能力的孙子女、外孙子女属于赡养人 -/
def grandchildSupporter (grandchild childrenDeceased hasCapacity : Bool) : Bool :=
  grandchild && childrenDeceased && hasCapacity

theorem capable_grandchild_when_children_deceased
    (grandchild childrenDeceased hasCapacity : Bool)
    (hRelation : grandchild = true) (hDeath : childrenDeceased = true)
    (hCapacity : hasCapacity = true) :
    grandchildSupporter grandchild childrenDeceased hasCapacity = true := by
  simp [grandchildSupporter, hRelation, hDeath, hCapacity]

example : grandchildSupporter true true true = true := by decide

example : grandchildSupporter true true false = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市保护老年人合法权益条例»


/- 《长春市保护老年人合法权益条例》
长春市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282258096443
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
-/

namespace LocalLaw.«吉林省».«长春市».«长春市保护老年人合法权益条例».Extra5

/- 原文
第五条　每年公历九月一日为长春市老年节。
-/

/- 全文。每年公历9月1日为市老年节。 -/
def seniorDay5 (month day : Nat) : Bool := decide (month = 9 ∧ day = 1)
theorem seniorDayDate5 : seniorDay5 9 1 = true := by decide
example : seniorDay5 8 31 = false := by decide
example : seniorDay5 9 2 = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市保护老年人合法权益条例».Extra5
