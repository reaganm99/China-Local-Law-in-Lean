import Std

/- 《浙江省全民健身条例》
浙江省人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
-/

namespace LocalLaw.«浙江省».«本级».«浙江省全民健身条例»

/- 原文
第三十一条　公共体育设施除赛事、维修、保养外，应当全年向公众开放。开放时间，不得少于省体育行政部门规定的最低时限。在法定节假日和学校寒假、暑假期间，应当适当延长开放时间，并增设适合学生特点的健身项目。
具体开放时间应当向公众公示。
-/

/- 公共体育设施。以赛事、维修、保养标记全年开放义务的例外，并核对最低时限、假期安排和公示。 -/
def publicSportOpeningOK (event repair maintenance holiday winter summer : Bool)
    (hours minimum : Nat) (openToPublic extended studentActivities publicized : Bool) : Prop :=
  publicized = true ∧
    ((event = false ∧ repair = false ∧ maintenance = false) →
      openToPublic = true ∧ minimum ≤ hours ∧
        ((holiday = true ∨ winter = true ∨ summer = true) →
          extended = true ∧ studentActivities = true))

theorem holiday_opening_requires_both (hours minimum : Nat)
    (openToPublic extended studentActivities publicized : Bool)
    (h : publicSportOpeningOK false false false true false false hours minimum
      openToPublic extended studentActivities publicized) :
    extended = true ∧ studentActivities = true :=
  (h.2 ⟨rfl, rfl, rfl⟩).2.2 (Or.inl rfl)

example : publicSportOpeningOK false false false false true false 8 8 true true true true := by
  unfold publicSportOpeningOK
  decide

example : ¬ publicSportOpeningOK false false false false false true 8 8 true true false true := by
  unfold publicSportOpeningOK
  decide

/- 原文
第三十四条　学校的体育健身设施，在法定节假日、寒假、暑假和其他适当的时间，应当向公众开放。具体办法由省教育行政部门会同省体育行政部门制定。
-/

/- 学校体育健身设施。按法定节假日、寒假、暑假或者其他适当时间判断是否负有公开义务，具体办法不在模型内。 -/
def schoolSportOpeningOK (holiday winter summer appropriateTime openToPublic : Bool) : Prop :=
  (holiday = true ∨ winter = true ∨ summer = true ∨ appropriateTime = true) →
    openToPublic = true

theorem appropriate_time_requires_school_opening (holiday winter summer openToPublic : Bool)
    (h : schoolSportOpeningOK holiday winter summer true openToPublic) : openToPublic = true :=
  h (Or.inr (Or.inr (Or.inr rfl)))

example : schoolSportOpeningOK false false true false true := by
  unfold schoolSportOpeningOK
  decide

example : ¬ schoolSportOpeningOK false true false false false := by
  unfold schoolSportOpeningOK
  decide

end LocalLaw.«浙江省».«本级».«浙江省全民健身条例»
