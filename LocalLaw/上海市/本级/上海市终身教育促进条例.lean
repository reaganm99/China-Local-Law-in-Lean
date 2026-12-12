import Std

/- 《上海市终身教育促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
-/

namespace LocalLaw.«上海市».«上海市终身教育促进条例»

/- 原文
第八条　企业应当按照规定，足额提取职业培训经费，并可依法在税前扣除。企业用于一线职工的培训经费所占比例，应当高于职业培训经费总额的百分之六十，并每年将经费使用情况向职工代表大会报告。
民办非企业单位以及其他组织应当为本单位在职人员职业培训提供经费保障。
-/

/- 第八条第一款的一线职工培训经费比例。职业培训经费总额为正时，一线职工培训经费必须严格超过总额的百分之六十。 -/
def meetsFrontlineTrainingShare (frontline total : Nat) : Prop :=
  0 < total ∧ 60 * total < 100 * frontline

theorem sixtyPercentIsInsufficient (frontline total : Nat)
    (atThreshold : 60 * total = 100 * frontline) :
    ¬ meetsFrontlineTrainingShare frontline total := by
  intro meets
  exact (Nat.lt_irrefl _) (atThreshold ▸ meets.2)

example : meetsFrontlineTrainingShare 61 100 := by
  unfold meetsFrontlineTrainingShare
  decide
example : ¬ meetsFrontlineTrainingShare 60 100 := by
  unfold meetsFrontlineTrainingShare
  decide

end LocalLaw.«上海市».«上海市终身教育促进条例»
