import Std

/- 《无锡市建设工程安全生产管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-10-10
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市建设工程安全生产管理条例»

/- 原文
第七条　建设单位承担建设工程安全生产的首要责任，对勘察、设计、施工、工程监理等单位的安全生产工作统一协调、管理，定期进行安全检查，发现安全问题的，应当及时督促整改。
采用政府和社会资本合作等模式建设的轨道交通工程等建设工程，应当在项目实施前采取书面约定的方式明确建设单位。
-/

/- 第七条第二款采用政府和社会资本合作等模式的项目书面约定。适用该款的项目须在实施前以书面约定明确建设单位 -/
def designationRequirementMet (coveredProject : Bool)
    (designatedBeforeImplementation writtenAgreement : Bool) : Prop :=
  coveredProject = true →
    designatedBeforeImplementation = true ∧ writtenAgreement = true

theorem writtenDesignationBeforeImplementation
    (before written : Bool) :
    designationRequirementMet true before written ↔
      before = true ∧ written = true := by
  simp [designationRequirementMet]

example : designationRequirementMet true true true := by
  simp [designationRequirementMet]
example : ¬ designationRequirementMet true true false := by
  simp [designationRequirementMet]
example : ¬ designationRequirementMet true false true := by
  simp [designationRequirementMet]

/- 原文
第十二条　建设单位在编制工程概（预）算时，应当依据国家、省的标准和住房城乡建设部门测定的费率，确定工程作业环境、安全防护和文明施工所需的费用，在工程合同中予以明确并足额按时拨付。
对因工程变更所增加或者减少的安全措施费用，在符合招投标文件、施工合同的前提下，经建设单位、工程监理单位认可，审计机构在建设工程项目审计中应当予以确认。
-/

/- 第十二条第二款工程变更费用的项目审计确认。审计机构对因工程变更增减的安全措施费用，在符合招投标文件和施工合同且获建设单位与工程监理单位认可时，应予确认 -/
def auditConfirmationRequired (safetyCostChangedByProjectChange : Bool)
    (tenderDocumentsMet contractMet ownerApproved supervisorApproved : Bool) : Bool :=
  safetyCostChangedByProjectChange && tenderDocumentsMet && contractMet &&
    ownerApproved && supervisorApproved

theorem confirmApprovedCompliantChange (changed : Bool) :
    auditConfirmationRequired changed true true true true = changed := by
  simp [auditConfirmationRequired]

example : auditConfirmationRequired true true true true true = true := by decide
example : auditConfirmationRequired true true true true false = false := by decide
example : auditConfirmationRequired true true false true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市建设工程安全生产管理条例»
