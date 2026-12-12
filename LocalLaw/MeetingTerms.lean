import Std

namespace LocalLaw.MeetingTerms

structure Rule where
  office : String
  years : Nat
  body : String

/-- 只核对明示的每届名义年数与两届第一次会议之间的时段。
    相同序号按相同事件点处理。不得用加上名义年数推算实际换届时刻。 -/
structure Record where
  nominalYears : Nat
  firstMeeting : Nat
  nextFirstMeeting : Nat
  atTime : Nat

inductive Result where
  | inconsistent | differentTerm | before | current | succeeded
  deriving DecidableEq

def review (r : Rule) (x : Record) : Result :=
  if x.nextFirstMeeting ≤ x.firstMeeting then .inconsistent
  else if x.nominalYears ≠ r.years then .differentTerm
  else if x.atTime < x.firstMeeting then .before
  else if x.atTime < x.nextFirstMeeting then .current
  else .succeeded

theorem current_iff (r : Rule) (x : Record) :
    review r x = .current ↔ x.nominalYears = r.years ∧
      x.firstMeeting ≤ x.atTime ∧ x.atTime < x.nextFirstMeeting := by
  unfold review
  split
  · simp <;> omega
  · split
    · simp <;> omega
    · split
      · simp <;> omega
      · split <;> simp <;> omega

def tests (r : Rule) : List Result :=
  let f := fun n t => review r ⟨n,10,30,t⟩
  [f r.years 9, f r.years 10, f r.years 29, f r.years 30,
   f (r.years-1) 18, f (r.years+1) 18, review r ⟨r.years,30,30,30⟩]

example : review ⟨"本届代表", 5, "本级人民代表大会"⟩ ⟨5,1,5,5⟩ = .succeeded := rfl
end LocalLaw.MeetingTerms
