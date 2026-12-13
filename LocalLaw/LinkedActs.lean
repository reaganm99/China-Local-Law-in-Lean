import LocalLaw.Conditional

namespace LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | option

structure Rule where
  passage : String
  mode : Mode
  first : String
  second : String

structure Evidence where
  scope : String → Fact
  sameMatter : Fact
  recorded : String → Fact

inductive Finding where
  | outside | unrelated | pending | both | optionTaken
  | firstMissing | secondMissing | neither | partialOption | notTaken
  deriving DecidableEq

def result (r : Rule) (e : Evidence) : Finding :=
  match e.scope r.passage, e.sameMatter with
  | .no, _ => .outside
  | .yes, .no => .unrelated
  | .yes, .yes =>
    match e.recorded r.first, e.recorded r.second, r.mode with
    | .yes, .yes, .duty => .both
    | .yes, .yes, .option => .optionTaken
    | .no, .yes, .duty => .firstMissing
    | .yes, .no, .duty => .secondMissing
    | .no, .no, .duty => .neither
    | .no, .no, .option => .notTaken
    | .yes, .no, .option | .no, .yes, .option => .partialOption
    | _, _, _ => .pending
  | _, _ => .pending

def complete : Mode → Finding
  | .duty => .both
  | .option => .optionTaken

theorem complete_iff (r : Rule) (e : Evidence)
    (hs : e.scope r.passage = .yes) (hm : e.sameMatter = .yes) :
    result r e = complete r.mode ↔ e.recorded r.first = .yes ∧ e.recorded r.second = .yes := by
  cases ha : e.recorded r.first <;> cases hb : e.recorded r.second <;>
    cases hk : r.mode <;> simp [result, hs, hm, ha, hb, hk, complete]

def tests (r : Rule) : List Finding :=
  let build := fun (a b : Fact) => Evidence.mk (fun _ => .yes) .yes
    (fun k => if k == r.first then a else b)
  let e := build .yes .yes
  let t := fun a b => result r (build a b)
  [t .yes .yes, t .yes .no, t .no .yes, t .no .no, t .unknown .no, t .no .unknown,
   t .yes .unknown, t .unknown .yes, t .unknown .unknown, result r {e with scope := fun _ => .no},
   result r {e with sameMatter := .no}, result r {e with scope := fun _ => .unknown},
   result r {e with sameMatter := .unknown}]

end LocalLaw.LinkedActs
