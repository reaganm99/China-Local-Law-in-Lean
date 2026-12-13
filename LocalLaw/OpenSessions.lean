import Std

namespace LocalLaw.OpenSessions

structure Rule where
  meeting : String
  periodListed : Bool
  deferralListed : Bool

inductive Agenda where
  | publicNow | relevantPartDelayed | withheld

structure Evidence where
  sameSession : Bool
  meetingOpen : Bool
  periodPublished : Bool
  agenda : Agenda
  timetablePublished : Bool
  proceedingsPublished : Bool
  necessary : Bool
  directorsDecided : Bool
  restPublic : Bool

def agendaOK (r : Rule) (e : Evidence) : Bool :=
  match e.agenda with
  | .publicNow => true
  | .relevantPartDelayed =>
    r.deferralListed && e.necessary && e.directorsDecided && e.restPublic
  | .withheld => false

def review (r : Rule) (e : Evidence) : Bool :=
  e.sameSession && e.meetingOpen && (!r.periodListed || e.periodPublished) &&
    e.timetablePublished && e.proceedingsPublished && agendaOK r e

theorem delayed_iff (r : Rule) (e : Evidence) :
    review r {e with agenda := .relevantPartDelayed} = true ↔
      e.sameSession = true ∧ e.meetingOpen = true ∧
      (r.periodListed = false ∨ e.periodPublished = true) ∧
      e.timetablePublished = true ∧ e.proceedingsPublished = true ∧
      r.deferralListed = true ∧ e.necessary = true ∧ e.directorsDecided = true ∧
      e.restPublic = true := by
  simp [review, agendaOK, and_assoc]

def tests (r : Rule) : List Bool :=
  let e : Evidence := ⟨true, true, true, .publicNow, true, true, true, true, true⟩
  let t := {e with agenda := .relevantPartDelayed}
  [review r e, review r {e with sameSession := false}, review r {e with meetingOpen := false},
   review r {e with periodPublished := false}, review r {e with timetablePublished := false},
   review r {e with proceedingsPublished := false}, review r {e with agenda := .withheld},
   review r t, review r {t with necessary := false}, review r {t with directorsDecided := false},
   review r {t with restPublic := false}, review r {t with timetablePublished := false},
   review r {t with meetingOpen := false}, review r {t with proceedingsPublished := false}]

end LocalLaw.OpenSessions
