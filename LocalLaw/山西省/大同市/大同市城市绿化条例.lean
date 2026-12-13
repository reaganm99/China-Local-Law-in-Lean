import Std

/- 《大同市城市绿化条例》
大同市人民代表大会常务委员会 · 索引公布日 2022-01-17，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
-/

namespace LocalLaw.«山西省».«大同市».«大同市城市绿化条例»

/- 原文
第十三条　城市新建、改建、扩建项目的配套绿化工程，应当与主体工程同时规划、同时设计、同时施工、同时验收。确因特殊情况不能同时竣工的，经市人民政府城市绿化主管部门同意，可以推迟，但完成绿化的时间不得迟于主体工程竣工后的第一个绿化季节。
-/

/- 城市建设项目配套绿化工程的竣工期限。配套绿化不能同时竣工的，延期须有特殊情况并经主管部门同意，且不得晚于第一个绿化季节。 -/
def greeningCompletionMet (simultaneous specialCase approved : Bool) (season : Nat) : Bool :=
  simultaneous || (specialCase && approved && decide (season ≤ 1))

theorem laterSeasonMissesDeadline (season : Nat) :
    greeningCompletionMet false true true (season + 2) = false := by
  unfold greeningCompletionMet
  have tooLate : ¬ (season + 2 ≤ 1) := by omega
  simp [tooLate]

example : greeningCompletionMet false true true 1 = true := rfl
example : greeningCompletionMet false true false 1 = false := rfl
example : greeningCompletionMet true false false 0 = true := rfl

/- 原文
第二十六条　经批准砍伐城市树木的，每砍伐一株树，应当在市城市绿化主管部门指定地补植胸径八厘米以上的同种或者等值树木不少于十株，保证成活。砍伐和补植工作应当在园林专业人员的技术指导下进行。
-/

/- 经批准砍伐城市树木后的补植标准。在指定地补植的树木须胸径至少八厘米且为同种或等值，并按每株被砍树至少十株计算。另将成活及专业技术指导作为独立条件。 -/
def qualifiesAsReplacement (diameterCm : Nat) (sameSpecies equalValue designatedSite : Bool) :
    Bool :=
  decide (8 ≤ diameterCm) && (sameSpecies || equalValue) && designatedSite

def replacementMet (felled qualifyingCount : Nat) (survival professionalGuidance : Bool) :
    Prop :=
  10 * felled ≤ qualifyingCount ∧ survival = true ∧ professionalGuidance = true

theorem exactReplacementQuotaSuffices (felled : Nat) :
    replacementMet felled (10 * felled) true true :=
  ⟨Nat.le_refl _, rfl, rfl⟩

example : qualifiesAsReplacement 8 false true true = true := rfl
example : qualifiesAsReplacement 7 true true true = false := rfl
example : replacementMet 2 20 true true := by unfold replacementMet; decide
example : ¬ replacementMet 2 19 true true := by unfold replacementMet; decide

end LocalLaw.«山西省».«大同市».«大同市城市绿化条例»
