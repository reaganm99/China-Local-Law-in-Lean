import Std

/- 《孝感市人民代表大会及其常务委员会立法条例》
孝感市人民代表大会 · 索引公布日 2025-12-04，施行日 2025-12-04
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市人民代表大会及其常务委员会立法条例»

/- 原文
第五十二条　向市人民代表大会或者常务委员会提出的法规案，在列入会议议程前，提案人有权撤回，但应当以书面形式提出。
-/

/- 法规案撤回。向市人民代表大会或其常务委员会提出的法规案，提案人可在列入会议议程前以书面形式撤回。 -/
inductive Recipient
  | municipalCongress
  | standingCommittee
  | other

def withdrawalPermitted (recipient : Recipient)
    (byProposer alreadyOnAgenda written : Bool) : Bool :=
  match recipient with
  | .municipalCongress | .standingCommittee => byProposer && !alreadyOnAgenda && written
  | .other => false

theorem agendaEntryPrecludesWithdrawalUnderArticle
    (recipient : Recipient) (byProposer written : Bool) :
    withdrawalPermitted recipient byProposer true written = false := by
  cases recipient <;> simp [withdrawalPermitted]

example : withdrawalPermitted .standingCommittee true false true = true := by decide
example : withdrawalPermitted .municipalCongress true false false = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市人民代表大会及其常务委员会立法条例»
