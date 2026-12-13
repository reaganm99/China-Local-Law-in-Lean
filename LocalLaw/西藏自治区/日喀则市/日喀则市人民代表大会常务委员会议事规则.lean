import Std

/- 《日喀则市人民代表大会常务委员会议事规则》
日喀则市人民代表大会常务委员会 · 索引公布日 2023-06-01，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市人民代表大会常务委员会议事规则»

/- 原文
第二十条　常务委员会全体会议听取议案说明后，召开分组会议进行审议；必要时，召开联组会议进行审议。
-/

/- 听取议案说明后的审议。全体会议听取说明后应召开分组会议审议。需要联组审议时，还应召开联组会议。 -/
def article20Deliberation (heard group jointNeeded joint : Bool) : Bool :=
  !heard || (group && (!jointNeeded || joint))

theorem article20_joint_does_not_replace_group (jointNeeded : Bool) :
    article20Deliberation true false jointNeeded true = false := rfl

example : article20Deliberation true true true true = true := rfl
example : article20Deliberation true true true false = false := rfl

/- 原文
第四十条　常务委员会会议表决议案，采用举手表决或者其他方式。
-/

/- 常委会会议的议案表决方式。可以采用举手表决，也可以采用其他表决方式。 -/
def article40VotingMethod (showOfHands otherVote : Bool) : Bool :=
  showOfHands || otherVote

theorem article40_other_method_suffices (showOfHands : Bool) :
    article40VotingMethod showOfHands true = true := by
  cases showOfHands <;> rfl

example : article40VotingMethod true false = true := rfl
example : article40VotingMethod false false = false := rfl

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市人民代表大会常务委员会议事规则»
