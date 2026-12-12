import Std

/- 《浙江省实施《中华人民共和国人民防空法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国人民防空法》办法»

/- 原文
第五条　人民防空经费由国家和社会共同负担。
县级以上人民政府负担的人民防空经费，列入同级财政预算，其增长水平应当与当地人民防空建设的需要和经济发展水平相适应。
社会负担的人民防空经费包括：
（一）结合民用建筑修建战时可用于防空的地下室（以下简称防空地下室）的经费；
（二）维护本单位人民防空工程的经费；
（三）国家和省人民政府规定应当由社会负担的其他人民防空经费。
-/

/- 第二款。县级以上人民政府负担的经费纳入同级财政预算，增长水平与当地建设需要和经济发展水平相适应。 -/
def MeetsGovernmentFundingRequirements
    (inSameLevelBudget fitsLocalNeeds fitsLocalEconomy : Prop) : Prop :=
  inSameLevelBudget ∧ fitsLocalNeeds ∧ fitsLocalEconomy

theorem budgetInclusionDoesNotReplaceEconomicFit (fitsLocalEconomy : Prop) :
    MeetsGovernmentFundingRequirements True True fitsLocalEconomy ↔ fitsLocalEconomy := by
  simp [MeetsGovernmentFundingRequirements]

example : MeetsGovernmentFundingRequirements True True True := by
  simp [MeetsGovernmentFundingRequirements]

example : ¬ MeetsGovernmentFundingRequirements True True False := by
  simp [MeetsGovernmentFundingRequirements]

example : ¬ MeetsGovernmentFundingRequirements False True True := by
  simp [MeetsGovernmentFundingRequirements]

/- 原文
第三十三条　侵占、挪用或者截留人民防空经费，尚未构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分。有关经费应当依法追回。
-/

/- 全条中的非犯罪经费违规情形。对侵占、挪用或者截留经费且尚未构成犯罪的情形，规定对直接责任人员依法处分，并依法追回有关经费。 -/
def NoncriminalFundingAbuse
    (appropriated diverted withheld constitutesCrime : Prop) : Prop :=
  (appropriated ∨ diverted ∨ withheld) ∧ ¬ constitutesCrime

def RequiredFundingResponses
    (appropriated diverted withheld constitutesCrime : Prop) : Prop × Prop :=
  let trigger := NoncriminalFundingAbuse appropriated diverted withheld constitutesCrime
  (trigger, trigger)

theorem noncriminalFundingAbuseTriggersBothResponses
    {appropriated diverted withheld constitutesCrime : Prop}
    (abuse : appropriated ∨ diverted ∨ withheld) (noncriminal : ¬ constitutesCrime) :
    (RequiredFundingResponses appropriated diverted withheld constitutesCrime).1 ∧
      (RequiredFundingResponses appropriated diverted withheld constitutesCrime).2 := by
  exact ⟨⟨abuse, noncriminal⟩, ⟨abuse, noncriminal⟩⟩

example : (RequiredFundingResponses False False True False).2 := by
  simp [RequiredFundingResponses, NoncriminalFundingAbuse]

example : ¬ (RequiredFundingResponses True False False True).1 := by
  simp [RequiredFundingResponses, NoncriminalFundingAbuse]

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国人民防空法》办法»
