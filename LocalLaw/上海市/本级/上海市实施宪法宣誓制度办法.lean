import Std

/- 《上海市实施宪法宣誓制度办法》
上海市人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-07-27
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
-/

namespace LocalLaw.«上海市».«上海市实施宪法宣誓制度办法»

/- 原文
第八条　由市和区及乡、镇人民代表大会主席团组织的宣誓仪式，一般在代表大会全体会议上进行，也可以由主席团决定另行组织。
主席团可以视不同情况决定进行单独宣誓或者集体宣誓。集体宣誓可以分批进行。集体宣誓的，由主席团指定一人领誓。
-/

/- 由市、区及乡镇人民代表大会主席团组织的宪法宣誓仪式。仪式一般在代表大会全体会议上进行，主席团也可以决定另行组织。集体宣誓可以分批进行，由主席团指定一人领誓。 -/
def PresidiumOathCompliant (atPlenary separatelyAuthorized collective batched : Bool)
    (leadersDesignatedByPresidium : Nat) : Prop :=
  (atPlenary = true ∨ separatelyAuthorized = true) ∧
  (batched = true → collective = true) ∧
  (collective = true → leadersDesignatedByPresidium = 1)

theorem separateBatchedOathRequiresOnePresidiumLeader (leaders : Nat)
    (compliant : PresidiumOathCompliant false true true true leaders) :
    leaders = 1 :=
  compliant.2.2 rfl

example : PresidiumOathCompliant false true true true 1 := by
  unfold PresidiumOathCompliant
  decide

example : ¬ PresidiumOathCompliant false true true true 2 := by
  unfold PresidiumOathCompliant
  decide

example : ¬ PresidiumOathCompliant true false false true 0 := by
  unfold PresidiumOathCompliant
  decide

example : ¬ PresidiumOathCompliant false false true true 1 := by
  unfold PresidiumOathCompliant
  decide

end LocalLaw.«上海市».«上海市实施宪法宣誓制度办法»
