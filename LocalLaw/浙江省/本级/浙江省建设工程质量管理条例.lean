import Std

/- 《浙江省建设工程质量管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2017-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
-/

namespace LocalLaw.«浙江省».«本级».«浙江省建设工程质量管理条例»

/- 原文
第十三条　业主应按国家和省的有关规定及勘察设计承包商和施工承包商的技术能力，合理确定勘察设计周期和施工工期；合同签订后，确需缩短建设工期的，应征得承包商同意，并不得影响建设工程质量。
-/

/- 第十三条后段。合同签订后确需缩短建设工期时，须取得承包商同意且不得影响工程质量。 -/
def postContractShorteningComplies
    (contractSigned shorteningNecessary contractorConsents qualityUnaffected : Prop) : Prop :=
  contractSigned ∧ shorteningNecessary → contractorConsents ∧ qualityUnaffected

theorem shorteningAfterContractRequiresBoth
    {signed necessary consent unaffected : Prop} (hs : signed) (hn : necessary) :
    postContractShorteningComplies signed necessary consent unaffected ↔ consent ∧ unaffected := by
  exact ⟨fun complies => complies ⟨hs, hn⟩, fun both _ => both⟩

example : postContractShorteningComplies True True True True := by
  exact fun _ => ⟨trivial, trivial⟩

example : ¬ postContractShorteningComplies True True True False := by
  exact fun complies => (complies ⟨trivial, trivial⟩).2

/- 原文
第三十一条　通过竣工验收的建设工程，在保修期内发生质量问题，由施工承包商负责维修。因勘察设计、施工、监理、建筑材料、设备、构配件的原因造成工程质量问题，所需费用由责任方按有关规定承担。
因不可抗力和业主、使用者使用不当造成的建设工程质量问题，不属保修范围。
-/

/- 第三十一条施工承包商维修责任及保修除外。工程通过竣工验收后，保修期内的质量问题由施工承包商维修，排除不可抗力及业主、使用者使用不当造成的问题。 -/
def contractorWarrantyRepairDuty
    (accepted issueInWarrantyPeriod forceMajeure ownerMisuse userMisuse : Prop) : Prop :=
  accepted ∧ issueInWarrantyPeriod ∧ ¬ (forceMajeure ∨ ownerMisuse ∨ userMisuse)

theorem warrantyExclusionPrecludesRepairDuty
    {accepted issue forceMajeure ownerMisuse userMisuse : Prop}
    (excluded : forceMajeure ∨ ownerMisuse ∨ userMisuse) :
    ¬ contractorWarrantyRepairDuty accepted issue forceMajeure ownerMisuse userMisuse := by
  exact fun duty => duty.2.2 excluded

example : contractorWarrantyRepairDuty True True False False False := by
  unfold contractorWarrantyRepairDuty
  decide

example : ¬ contractorWarrantyRepairDuty True True False True False := by
  exact warrantyExclusionPrecludesRepairDuty (Or.inr (Or.inl trivial))

end LocalLaw.«浙江省».«本级».«浙江省建设工程质量管理条例»
