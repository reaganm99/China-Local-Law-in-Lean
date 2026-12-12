import Std

/- 《天津市人民代表大会常务委员会人事任免办法》
天津市人民代表大会常务委员会 · 索引公布日 2017-12-22，施行日 2017-12-22
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
-/

namespace LocalLaw.«天津市».«天津市人民代表大会常务委员会人事任免办法»

/- 原文
第二十二条　市人大常委会表决人事任免案，采用无记名方式，可以使用电子表决器。表决撤职案应当采用无记名投票方式。
市人大常委会表决人事任免案，以全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
-/

/- 表决的通过票数。赞成票以全体组成人员为基数计算，须严格超过一半 -/
def article22EnoughVotes (total affirmative : Nat) : Prop :=
  total < 2 * affirmative

theorem exactlyHalfInsufficient (half : Nat) :
    ¬ article22EnoughVotes (half + half) half := by
  unfold article22EnoughVotes
  omega

example : article22EnoughVotes 41 21 := by
  unfold article22EnoughVotes
  decide
example : ¬ article22EnoughVotes 40 20 := by
  unfold article22EnoughVotes
  decide

end LocalLaw.«天津市».«天津市人民代表大会常务委员会人事任免办法»
