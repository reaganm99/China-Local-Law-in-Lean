import Std

/- 《七台河市文明行为促进条例》
国家库镜像公布日 2020-12-29，施行日 2021-03-05
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
全市各类学校每年至少开展一次条文所列主题教育活动。
-/

namespace LocalLaw.«黑龙江省».«七台河市».«学校主题教育»

/- 原文 · 第十条（全文）
第十条　全市各类学校每年至少开展一次"抗联精神、矿工精神、冠军精神"主题教育活动。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«黑龙江省».«七台河市».«学校主题教育»


/- 《七台河市文明行为促进条例》
七台河市人民代表大会常务委员会 · 索引公布日 2020-12-29，施行日 2021-03-05
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市文明行为促进条例».Extra1

/- 原文
第一条　为了弘扬和践行[社会主义核心价值观](https://baike.sogou.com/lemma/ShowInnerLink.htm?lemmaId=7717245&ss_c=ssc.citiao.link)，推进本市治理体系和治理能力现代化，引导和规范公民行为，提高公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的价值观、治理现代化、公民行为和文明程度目标。本条列明弘扬和践行社会主义核心价值观、推进本市治理体系和治理能力现代化、引导和规范公民行为、提高公民文明素养和社会文明程度四方面目的。制定依据和当地实际属于制定背景。 -/
inductive Purpose where
  | promoteCoreValues
  | practiceCoreValues
  | modernizeGovernanceSystem
  | modernizeGovernanceCapacity
  | guideCitizenConduct
  | regulateCitizenConduct
  | improveCivicLiteracy
  | improveSocialCivility
  | increaseCityRevenue
  deriving DecidableEq

def declaredPurposes : List Purpose :=
  [.promoteCoreValues, .practiceCoreValues, .modernizeGovernanceSystem,
   .modernizeGovernanceCapacity, .guideCitizenConduct, .regulateCitizenConduct,
   .improveCivicLiteracy, .improveSocialCivility]

theorem civilizationPurposeCoversCitizenAndSociety :
    Purpose.improveCivicLiteracy ∈ declaredPurposes ∧
    Purpose.improveSocialCivility ∈ declaredPurposes := by
  decide

example : Purpose.modernizeGovernanceCapacity ∈ declaredPurposes := by decide
example : Purpose.increaseCityRevenue ∉ declaredPurposes := by decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市文明行为促进条例».Extra1
