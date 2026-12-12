import Std

/- 《江苏省电力条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-01-09，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
-/

namespace LocalLaw.«江苏省».«本级».«江苏省电力条例»

/- 原文
第九条　编制电力规划应当广泛征求政府部门、电力企业等有关单位、社会公众和专家的意见，进行科学评估论证，按照法定程序报经批准后实施。
任何单位和个人不得擅自变更电力规划；确需变更的，应当由原规划编制部门组织开展专题研究、评估论证，并报原批准机关批准。
-/

/- 第二款。确需变更的，由原规划编制部门组织专题研究、评估论证，并报原批准机关批准。 -/
def planningChangeConditions (necessary studyByOriginalDepartment
    assessmentByOriginalDepartment approvalByOriginalAuthority : Bool) : Prop :=
  necessary = true ∧ studyByOriginalDepartment = true ∧
    assessmentByOriginalDepartment = true ∧ approvalByOriginalAuthority = true

theorem planningChangeRequiresOriginalApproval {necessary study assessment approval : Bool}
    (conditions : planningChangeConditions necessary study assessment approval) :
    approval = true :=
  conditions.2.2.2

example : planningChangeConditions true true true true := by
  unfold planningChangeConditions
  decide

example : ¬ planningChangeConditions true true false true := by
  unfold planningChangeConditions
  decide

/- 原文
第四十九条　供电企业不得有下列损害用户权益的行为：
（一）无法律、法规依据，拒绝向用户供电；
（二）在发电、供电系统正常的情况下中断向用户供电；
（三）未按照国家电能质量标准供电；
（四）未按照国家和省核准的电价、用电计量装置的记录计收电费；
（五）对用户受电工程指定设计单位、施工单位和设备材料供应单位；
（六）对用户投诉、咨询推诿塞责，不及时处理投诉、举报；
（七）其他损害用户权益的行为。
-/

/- 第四项。供电企业计收电费须按照核准的电价与用电计量装置的记录。 -/
def prohibitedBilling (followsApprovedTariff followsMeterRecord : Bool) : Bool :=
  !(followsApprovedTariff && followsMeterRecord)

theorem billingAgainstMeterRecordIsProhibited (followsApprovedTariff : Bool) :
    prohibitedBilling followsApprovedTariff false = true := by
  cases followsApprovedTariff <;> rfl

example : prohibitedBilling true false = true := by decide
example : prohibitedBilling true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省电力条例»
