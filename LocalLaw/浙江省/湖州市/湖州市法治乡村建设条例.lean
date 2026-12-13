import Std

/- 《湖州市法治乡村建设条例》
湖州市人民代表大会常务委员会 · 索引公布日 2020-10-09，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市法治乡村建设条例»

/- 原文
第八条　市、区县人民政府应当推广新时代乡村治理"余村经验"，深化法治乡村示范建设，完善乡村民主法治建设规范，健全先进表扬激励制度。
-/

/- 市、区县人民政府推进法治乡村建设。分别落实经验推广、示范建设、规范完善和表扬激励四项工作 -/
def ruralInitiatives (experience demonstration norms incentives : Bool) : Bool :=
  experience && demonstration && norms && incentives

theorem ruralInitiativesRequireIncentives (e d n i : Bool)
    (h : ruralInitiatives e d n i = true) : i = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : ruralInitiatives true true true true = true := by decide
example : ruralInitiatives true true true false = false := by decide

/- 原文
第十五条　村民委员会、村集体经济组织应当通过村务公开栏、广播电视、手机应用程序等载体依法落实村务、财务公开事项。
村级财务收支应当每月公开一次明细账目，涉及村民利益的重大事项应当随时公布。
-/

/- 村级财务与重大事项公开。财务收支明细每月至少公开一次，涉及村民利益的重大事项应当随时公布 -/
def villageDisclosure (monthlyDetailReleases : Nat)
    (majorAffectsVillagers publishedPromptly : Bool) : Bool :=
  decide (1 ≤ monthlyDetailReleases) &&
    (!majorAffectsVillagers || publishedPromptly)

theorem monthlyDetailCannotReplaceMajorDisclosure (releases : Nat) :
    villageDisclosure releases true false = false := by
  simp [villageDisclosure]

example : villageDisclosure 1 true true = true := by decide
example : villageDisclosure 0 false false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市法治乡村建设条例»


/- 《湖州市法治乡村建设条例》
湖州市人民代表大会常务委员会 · 索引公布日 2020-10-09，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市法治乡村建设条例».Extra1

/- 原文
第一条　为了推进新时代法治乡村建设，打造基层治理现代化的示范样本，服务和保障乡村振兴战略实施，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。推进法治乡村建设、打造基层治理现代化示范样本、服务和保障乡村振兴。 -/
def ruralPurposes (ruleOfLaw governance revitalization : Bool) : Bool :=
  ruleOfLaw && governance && revitalization

theorem ruralPurposesComplete (ruleOfLaw governance revitalization : Bool) :
    ruralPurposes ruleOfLaw governance revitalization = true ↔
      ruleOfLaw = true ∧ governance = true ∧ revitalization = true := by
  cases ruleOfLaw <;> cases governance <;> cases revitalization <;> decide

example : ruralPurposes true true true = true := rfl
example : ruralPurposes true true false = false := rfl

end LocalLaw.«浙江省».«湖州市».«湖州市法治乡村建设条例».Extra1
