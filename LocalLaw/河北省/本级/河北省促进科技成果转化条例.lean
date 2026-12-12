import Std

/- 《河北省促进科技成果转化条例》
河北省人民代表大会常务委员会 · 索引公布日 2016-09-22
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
-/

namespace LocalLaw.«河北省».«本级».«河北省促进科技成果转化条例»

/- 原文
第三十七条　研究开发机构、高等院校科技人员面向企业开展技术开发、技术咨询、技术服务、技术培训等横向合作活动的，应当与合作单位依法签订合同或协议，约定任务分工、资金投入和使用、知识产权归属、权益分配等事项，经费支出按照合同或者协议约定执行。对科技人员承担横向科研项目与承担政府科技计划项目，在职称评聘和业绩考核中同等对待。
-/

/- 横向合作合同内容。依法签订的合同或协议应约定任务分工、资金投入和使用、知识产权归属及权益分配 -/
def compliantAgreement (signedLawfully tasks funding intellectualProperty benefits : Bool) : Bool :=
  signedLawfully && tasks && funding && intellectualProperty && benefits

theorem agreementRequiresBenefitAllocation (benefits : Bool) :
    compliantAgreement true true true true benefits = benefits := by
  simp [compliantAgreement]

example : compliantAgreement true true true true true = true := by decide
example : compliantAgreement true true false true true = false := by decide

/- 原文
第五十三条　违反本条例规定，国家设立的研究开发机构、高等院校阻碍科技成果完成人或者参加人依法转化职务科技成果、拒绝提供相关技术资料，或者未按照规定对完成、转化科技成果作出重要贡献的集体和个人给予奖励、报酬的，由县级以上人民政府有关部门责令限期改正；逾期不改正的，予以通报批评，对其主管负责人和直接责任人员依法给予处分。
-/

/- 逾期未改正的通报批评。对所列阻碍转化、拒绝资料或未按规定给予奖励报酬行为，责令限期改正后逾期不改正的予以通报批评 -/
def publicCriticism (coveredInstitution obstructs refusesMaterial withholdsCompensation
    uncorrectedAfterDeadline : Bool) : Bool :=
  coveredInstitution && (obstructs || refusesMaterial || withholdsCompensation) &&
    uncorrectedAfterDeadline

theorem noCriticismConditionWhenCorrected (coveredInstitution obstructs refusesMaterial
    withholdsCompensation : Bool) :
    publicCriticism coveredInstitution obstructs refusesMaterial withholdsCompensation false =
      false := by
  simp [publicCriticism]

example : publicCriticism true false true false true = true := by decide
example : publicCriticism true true false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省促进科技成果转化条例»
