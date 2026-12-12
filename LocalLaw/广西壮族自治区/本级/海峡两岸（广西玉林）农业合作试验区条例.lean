import Std

/- 《海峡两岸（广西玉林）农业合作试验区条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«海峡两岸（广西玉林）农业合作试验区条例»

/- 原文
第十三条　鼓励台湾同胞到农业合作试验区投资建设台湾农民创业园。
鼓励台湾同胞到农业合作试验区开展农业知识产权合作与交流、创办科技型农业企业，建设各类农业科技园和科技示范园。台湾同胞在农业合作试验区内所取得的农业科技新成果，经有关部门认定后，县级以上人民政府应当给予奖励。
-/

/- 试验区内台湾同胞的农业科技新成果奖励。县级以上人民政府的奖励义务以台湾同胞在区内取得农业科技新成果、且有关部门认定为条件。 -/
def agriculturalResearchReward
    (taiwanParticipant newResultInZone recognized : Bool) : Bool :=
  taiwanParticipant && newResultInZone && recognized

theorem agriculturalResearchRewardRequiresRecognition
    (taiwanParticipant newResultInZone : Bool) :
    agriculturalResearchReward taiwanParticipant newResultInZone false = false := by
  simp [agriculturalResearchReward]

example : agriculturalResearchReward true true true = true := by decide
example : agriculturalResearchReward true true false = false := by decide

/- 原文
第二十七条　台湾同胞在农业合作试验区与其他企业、其他经济组织或者个人之间发生的争议，当事人可以通过协商或者调解解决。经协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。当事人未在合同中订立仲裁条款，事后又未达成书面仲裁协议的，可以向人民法院提起诉讼。
-/

/- 试验区内台湾同胞与其他企业、经济组织或者个人之间的争议。协商、调解不成后，可以依据合同仲裁条款或事后书面仲裁协议提交仲裁。 -/
def zoneDisputeArbitration (unresolved contractClause laterWrittenAgreement : Bool) : Prop :=
  unresolved = true ∧ (contractClause = true ∨ laterWrittenAgreement = true)

theorem zoneDisputeArbitrationBasis (contractClause laterWrittenAgreement : Bool) :
    zoneDisputeArbitration true contractClause laterWrittenAgreement ↔
      contractClause = true ∨ laterWrittenAgreement = true := by
  simp [zoneDisputeArbitration]

example : zoneDisputeArbitration true false true := by unfold zoneDisputeArbitration; decide
example : ¬ zoneDisputeArbitration true false false := by unfold zoneDisputeArbitration; decide

end LocalLaw.«广西壮族自治区».«本级».«海峡两岸（广西玉林）农业合作试验区条例»
