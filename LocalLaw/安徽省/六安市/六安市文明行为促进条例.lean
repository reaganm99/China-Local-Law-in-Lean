import Std

/- 《六安市文明行为促进条例》
六安市人民代表大会常务委员会 · 索引公布日 2020-10-26，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
-/

namespace LocalLaw.«安徽省».«六安市».«六安市文明行为促进条例»

/- 原文
第二十五条　禁止在医疗服务场所、教育教学活动场所、公共交通工具、公共电梯间和其他禁止吸烟的场所吸烟。
禁止吸烟场所的经营管理单位，应当设置醒目的禁止吸烟标志，对吸烟行为予以劝阻。
-/

/- 禁烟场所经营管理单位的标志设置和劝阻义务。场所属于法定禁烟场所且主体为经营管理单位时，应设置醒目的禁烟标志，并在发生吸烟行为时予以劝阻。 -/
def smokingManagementCompliant
    (prohibitedSite isOperator smokingIncident visibleSign deterred : Bool) : Prop :=
  (prohibitedSite = true ∧ isOperator = true) →
    visibleSign = true ∧ (smokingIncident = true → deterred = true)

theorem smokingIncident_requires_sign_and_deterrence
    {prohibitedSite isOperator smokingIncident visibleSign deterred : Bool}
    (h : smokingManagementCompliant prohibitedSite isOperator smokingIncident visibleSign deterred)
    (hs : prohibitedSite = true) (ho : isOperator = true) (hi : smokingIncident = true) :
    visibleSign = true ∧ deterred = true :=
  ⟨(h ⟨hs, ho⟩).1, (h ⟨hs, ho⟩).2 hi⟩

example : smokingManagementCompliant true true false true false := by
  unfold smokingManagementCompliant
  decide

example : ¬ smokingManagementCompliant true true true true false := by
  unfold smokingManagementCompliant
  decide

end LocalLaw.«安徽省».«六安市».«六安市文明行为促进条例»


/- 《六安市文明行为促进条例》
六安市人民代表大会常务委员会 · 索引公布日 2020-10-26，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
-/

namespace LocalLaw.«安徽省».«六安市».«六安市文明行为促进条例».Extra10

/- 原文
第十条　鼓励单位和个人开展爱国主义、革命传统教育和拥军优属等活动，营造爱护红色文化遗存、尊崇革命英雄人物、传承红色基因的社会氛围，弘扬"坚贞忠诚、牺牲奉献、一心为民、永跟党走"的大别山精神。
-/

/- 全条。鼓励单位和个人开展列举活动，营造保护红色文化遗存、尊崇革命英雄、传承红色基因的社会氛围，并弘扬大别山精神。 -/
inductive CivicActor where
  | organization | individual | unidentified

inductive CivicActivity where
  | patrioticEducation | revolutionaryTraditionEducation | militaryAndFamilySupport
  | similarActivity | other

def article10Encourages : CivicActor → CivicActivity → Bool
  | .organization, .patrioticEducation | .individual, .patrioticEducation
  | .organization, .revolutionaryTraditionEducation | .individual, .revolutionaryTraditionEducation
  | .organization, .militaryAndFamilySupport | .individual, .militaryAndFamilySupport
  | .organization, .similarActivity | .individual, .similarActivity => true
  | _, _ => false

def article10Aims : List String :=
  ["爱护红色文化遗存", "尊崇革命英雄人物", "传承红色基因",
   "弘扬坚贞忠诚、牺牲奉献、一心为民、永跟党走的大别山精神"]

theorem patrioticEducationAndMilitarySupportEncouraged :
    article10Encourages .organization .patrioticEducation = true ∧
    article10Encourages .individual .militaryAndFamilySupport = true :=
  ⟨rfl, rfl⟩

example : article10Encourages .individual .revolutionaryTraditionEducation = true := rfl
example : article10Encourages .organization .other = false := rfl

/- 原文
第十五条　提倡绿色环保生活，节约水、电、气等公共资源，合理点餐、践行"光盘行动"，优先选择步行、骑车或者乘坐公共交通工具出行。
-/

/- 全条。提倡节约公共资源、合理点餐和践行光盘行动，并优先选择步行、骑车或者乘坐公共交通工具。 -/
inductive TravelMode where
  | walking | cycling | publicTransit | privateCar

def article15PrefersTravel : TravelMode → Bool
  | .walking | .cycling | .publicTransit => true
  | .privateCar => false

def article15GreenPractices : List String :=
  ["节约水、电、气等公共资源", "合理点餐", "践行光盘行动"]

theorem cyclingAndTransitHavePriority :
    article15PrefersTravel .cycling = true ∧ article15PrefersTravel .publicTransit = true :=
  ⟨rfl, rfl⟩

example : article15PrefersTravel .walking = true := rfl
example : article15PrefersTravel .privateCar = false := rfl

end LocalLaw.«安徽省».«六安市».«六安市文明行为促进条例».Extra10
