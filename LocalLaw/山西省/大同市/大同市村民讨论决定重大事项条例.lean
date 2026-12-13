import Std

/- 《大同市村民讨论决定重大事项条例》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280674f34827
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
-/

namespace LocalLaw.«山西省».«大同市».«大同市村民讨论决定重大事项条例»

/- 原文
第七条　召开村民代表会议，村民委员会应当在会议3日前将议题通知村民代表，广泛征求村民意见。
-/

/- 村民代表会议议题预告和征求意见。召开村民代表会议时，村民委员会应至少提前三天通知村民代表议题，并广泛征求村民意见。 -/
def representativeMeetingPreparation (noticeDays : Nat) (broadConsultation : Bool) : Prop :=
  3 ≤ noticeDays ∧ broadConsultation = true

theorem adequateNoticeStillRequiresConsultation (days : Nat) (consulted : Bool)
    (h : representativeMeetingPreparation days consulted) : consulted = true := h.2

example : representativeMeetingPreparation 3 true := by
  unfold representativeMeetingPreparation
  decide
example : ¬ representativeMeetingPreparation 2 true := by
  unfold representativeMeetingPreparation
  decide
example : ¬ representativeMeetingPreparation 3 false := by
  unfold representativeMeetingPreparation
  decide

/- 原文
第十二条　村民会议或者村民代表会议依法形成的决定、决议不得随意更改，因情况发生变化确需更改的，应当通过村民会议或者村民代表会议讨论决定。
-/

/- 依法形成的决定、决议的更改。因情况变化确需更改依法形成的决定、决议的，由村民会议或村民代表会议讨论决定。 -/
def lawfulResolutionChange (changedFacts necessaryChange villageMeeting representativeMeeting : Bool) :
    Bool :=
  changedFacts && necessaryChange && (villageMeeting || representativeMeeting)

theorem eitherMeetingCanDecideNecessaryChange (village representative : Bool)
    (h : village || representative = true) :
    lawfulResolutionChange true true village representative = true := by
  cases village <;> cases representative <;> simp_all [lawfulResolutionChange]

example : lawfulResolutionChange true true false true = true := rfl
example : lawfulResolutionChange true true false false = false := rfl
example : lawfulResolutionChange true false true false = false := rfl

end LocalLaw.«山西省».«大同市».«大同市村民讨论决定重大事项条例»
