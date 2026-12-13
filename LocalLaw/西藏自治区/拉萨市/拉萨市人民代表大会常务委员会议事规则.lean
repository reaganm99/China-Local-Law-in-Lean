import Std

/- 《拉萨市人民代表大会常务委员会议事规则》
拉萨市人民代表大会常务委员会 · 索引公布日 2021-04-02，施行日 2021-04-02
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市人民代表大会常务委员会议事规则»

/- 原文
第五条　常务委员会举行会议，同时使用国家通用语言文字和藏语言文字，或者其中一种语言文字。
-/

/- 会议使用语言文字。以国家通用语言文字与藏语言文字为条文明列选项，允许两者同时使用或仅使用其中一种。 -/
def meetingLanguagesAllowed (standard tibetan : Bool) : Bool :=
  standard || tibetan

theorem tibetanAlonePermitted : meetingLanguagesAllowed false true = true := rfl

example : meetingLanguagesAllowed true true = true := rfl
example : meetingLanguagesAllowed false false = false := rfl

/- 原文
第四十条　常务委员会表决法规案时，有修正案的，先表决修正案。
-/

/- 表决顺序。存在修正案时，其表决顺序应早于法规案。 -/
def amendmentVoteOrder (amendmentPosition : Option Nat) (billPosition : Nat) : Bool :=
  match amendmentPosition with
  | none => true
  | some position => decide (position < billPosition)

theorem amendmentCannotShareVotePosition (position : Nat) :
    amendmentVoteOrder (some position) position = false := by
  simp [amendmentVoteOrder]

example : amendmentVoteOrder (some 1) 2 = true := rfl
example : amendmentVoteOrder (some 2) 1 = false := rfl

/- 原文
第四十八条　本规则解释权属于拉萨市人民代表大会常务委员会。
-/

/- 规则解释权归属。以请求行使规则解释权的机关为输入，核对其是否属于市人大常委会。 -/
inductive RuleAuthority where
  | municipalStandingCommittee | municipalCongress | municipalGovernment | other

def mayInterpretRules : RuleAuthority → Bool
  | .municipalStandingCommittee => true
  | _ => false

theorem municipalCongressIsNotInterpreter :
    mayInterpretRules .municipalCongress = false := rfl

example : mayInterpretRules .municipalStandingCommittee = true := rfl
example : mayInterpretRules .municipalGovernment = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市人民代表大会常务委员会议事规则»
