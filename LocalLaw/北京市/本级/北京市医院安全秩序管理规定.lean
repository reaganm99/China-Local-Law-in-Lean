import Std

/-
《北京市医院安全秩序管理规定》 · 2020年6月5日通过，2020年7月1日起施行
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
-/

namespace LocalLaw.«北京市».«医院安全秩序»

/- 原文
第十四条　医院应当建立健全投诉接待制度，规范投诉处理程序，做好宣传疏导工作，引导投诉人通过协商、调解、诉讼等合法途径解决纠纷。

发生医疗纠纷，医院医患关系调解部门应当立即派员与患者或者其近亲属沟通，积极化解纠纷；对可能引发治安或者刑事案件的，医院负责人应当及时介入处理。
-/

-- 只建模已发生医疗纠纷时的派员沟通与负责人介入义务。首个参数表示
-- 纠纷可能引发治安或者刑事案件，第二个参数表示已立即派员与患者或其近亲属沟通。
@[reducible]
def disputeResponse (caseRisk immediateCommunication timelyDirectorResponse : Bool) : Prop :=
  immediateCommunication = true ∧ (caseRisk = false ∨ timelyDirectorResponse = true)

theorem escalatedDisputeNeedsBothActions (communication directorResponse : Bool) :
    disputeResponse true communication directorResponse ↔
      communication = true ∧ directorResponse = true := by
  simp [disputeResponse]

example : disputeResponse true true true := by decide
example : disputeResponse false true false := by decide
example : ¬ disputeResponse true true false := by decide
example : ¬ disputeResponse false false true := by decide

end LocalLaw.«北京市».«医院安全秩序»


/- 《北京市医院安全秩序管理规定》
北京市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
-/

namespace LocalLaw.«北京市».«本级».«北京市医院安全秩序管理规定».Extra11

/- 原文
第十一条　卫生健康部门会同公安机关等单位建立全市医院安全保卫信息平台，共享共用医疗纠纷信息、高风险就诊人员信息、涉医110警情和涉医案件违法犯罪行为人数据等信息。
-/

/- 机关协作建立市级信息平台。卫生健康部门会同公安机关等单位建立全市医院安全信息平台并依法开展工作协作 -/
def hospitalSafetyInformationGovernance (citywideHospitalProgram healthAuthority publicSecurityParticipation sharedInformationPlatform : Bool) : Bool :=
  citywideHospitalProgram && healthAuthority && publicSecurityParticipation && sharedInformationPlatform

theorem hospitalSafetyInformationGovernanceBoundary :
    hospitalSafetyInformationGovernance true true true true = true ∧ hospitalSafetyInformationGovernance true true true false = false := by decide

example : hospitalSafetyInformationGovernance true true true true = true := by decide
example : hospitalSafetyInformationGovernance true true true false = false := by decide

/- 原文
第十七条　医院应当建立安全检查制度，根据需要在医院入口或者重点区域入口进行安全检查，严防禁限物品进入医院；医院应当为急危患者设置安全检查绿色通道。
医院应当选择具有安全检查资质的保安服务公司从事安全检查工作；安全检查人员应当具备安全检查技能，依法取得相应资格证书后方可上岗。
-/

/- 急危患者通道及人员资质。医院应为急危患者保留绿色通道，聘请依法有资质的承办公司并要求检查人员持证 -/
def hospitalEmergencyPatientAccommodation (hospital emergencyPatientAccess qualifiedServiceProvider qualifiedPersonnel : Bool) : Bool :=
  hospital && emergencyPatientAccess && qualifiedServiceProvider && qualifiedPersonnel

theorem hospitalEmergencyPatientAccommodationBoundary :
    hospitalEmergencyPatientAccommodation true true true true = true ∧ hospitalEmergencyPatientAccommodation true true true false = false := by decide

example : hospitalEmergencyPatientAccommodation true true true true = true := by decide
example : hospitalEmergencyPatientAccommodation true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市医院安全秩序管理规定».Extra11
