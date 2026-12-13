import Std

/- 《福州市结核病防治条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f6b0b13718
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
-/

namespace LocalLaw.«福建省».«福州市».«福州市结核病防治条例»

/- 原文
第一条　 
为了预防和控制结核病的传染与流行，保障人民身体健康，根据《中华人民共和国传染病防治法》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。条文并列防治传染流行与保障人民身体健康 -/
def tuberculosisPurposeCovered (preventsTransmissionAndPrevalence protectsHealth : Bool) : Bool :=
  preventsTransmissionAndPrevalence && protectsHealth

theorem healthOnlyOmitsPreventionPurpose : tuberculosisPurposeCovered false true = false := rfl

example : tuberculosisPurposeCovered true true = true := rfl
example : tuberculosisPurposeCovered true false = false := rfl

/- 原文
第十条　 
传染性肺结核病人应当避免传播或者可能传播肺结核病的行为，在传染期内应当暂时停止学业或者工作，并及时主动接受结核病防治机构进行的治疗和管理。
传染性肺结核病人拒绝接受治疗的，结核病防治机构或者指定的医疗保健机构可以要求病人所在单位督促病人配合治疗。
-/

/- 学业或工作安排。传染性肺结核病人在传染期内应当暂时停止学业或者工作 -/
def mustTemporarilySuspendAttendance (coveredPerson inInfectiousPeriod : Bool) : Bool :=
  coveredPerson && inInfectiousPeriod

theorem noArticleTenSuspensionOutsidePeriod (coveredPerson : Bool) :
    mustTemporarilySuspendAttendance coveredPerson false = false := by
  simp [mustTemporarilySuspendAttendance]

example : mustTemporarilySuspendAttendance true true = true := rfl
example : mustTemporarilySuspendAttendance false true = false := rfl

/- 原文
第十二条　 
发生结核病暴发流行的地区，有关单位、个人应当积极配合当地结核病防治机构或者指定的医疗保健机构采取有效措施控制疫情蔓延，对结核病病人进行规范化治疗管理。
-/

/- 配合主体和受配合机构。在条文所涉地区，有关单位和个人应配合当地结核病防治机构或者指定医疗保健机构 -/
inductive CooperationRecipient where
  | localPreventionInstitution | healthCareInstitution (designated : Bool) | other

def outbreakCooperationRequired (affectedArea relevantParty : Bool)
    (recipient : CooperationRecipient) : Bool :=
  affectedArea && relevantParty &&
    match recipient with
    | .localPreventionInstitution => true
    | .healthCareInstitution designated => designated
    | .other => false

theorem undesignatedInstitutionNotCooperationRecipient (area party : Bool) :
    outbreakCooperationRequired area party (.healthCareInstitution false) = false := by
  simp [outbreakCooperationRequired]

example : outbreakCooperationRequired true true (.healthCareInstitution true) = true := rfl
example : outbreakCooperationRequired true false .localPreventionInstitution = false := rfl

/- 原文
第十三条　  肺结核病为乙类传染病，对其实行归口管理和督导治疗。
市、县(市)区人民政府对传染性肺结核病人的诊断和治疗费用实行减免，具体办法由市人民政府规定。
市、县(市)区卫生行政主管部门和医疗保健机构应当采取严格措施对肺结核病进行重点监控，积极发现传染源，做到早期发现，合理治疗。
-/

/- 费用减免办法制定机关。诊断和治疗费用减免的具体办法由市人民政府规定 -/
inductive FeeReliefAuthority where
  | municipalGovernment | countyGovernment | other

def setsFeeReliefMeasures (authority : FeeReliefAuthority) : Bool :=
  match authority with
  | .municipalGovernment => true
  | _ => false

theorem countyDoesNotSetFeeReliefMeasures : setsFeeReliefMeasures .countyGovernment = false := rfl

example : setsFeeReliefMeasures .municipalGovernment = true := rfl
example : setsFeeReliefMeasures .other = false := rfl

/- 原文
第十五条　 
医疗保健机构对诊断为肺结核病人或者疑似肺结核病人的，城镇的应当于12小时内，农村的应当于24小时内，向当地由县(市)区卫生行政主管部门指定的卫生防疫机构报送传染病报告卡并做好疫情登记，同时将病人转至居住地或者暂住地结核病防治机构进行确诊和管理，不得拒转或者截留。
医疗保健机构诊治中发现危、急、重症和有严重并发症的肺结核病人，应当积极进行抢救，待病情缓解、稳定后，及时将病人转至居住地或者暂住地结核病防治机构继续进行治疗管理。
-/

/- 传染病报告卡报送期限。城镇十二小时内，农村二十四小时内 -/
def reportCardTimely (urban : Bool) (elapsedHours : Nat) : Bool :=
  decide (elapsedHours ≤ if urban then 12 else 24)

theorem reportingDeadlineIncludesBoundary (urban : Bool) :
    reportCardTimely urban (if urban then 12 else 24) = true := by
  cases urban <;> decide

example : reportCardTimely true 13 = false := by decide
example : reportCardTimely false 24 = true := by decide
example : reportCardTimely false 25 = false := by decide

/- 原文
第十七条　 
对住院的肺结核病人，指定的医疗保健机构应当进行规范化的治疗和管理，病人出院时应当将治疗结果报告其居住地或者暂住地的结核病防治机构，对其中未愈出院的病人，应当将其转至结核病防治机构继续进行非住院治疗和管理。
-/

/- 出院报告义务。指定医疗保健机构应在适用的住院病人出院时报告治疗结果 -/
def dischargeReportRequired (designatedInstitution coveredInpatient discharged : Bool) : Bool :=
  designatedInstitution && coveredInpatient && discharged

theorem coveredInpatientReportTriggeredByDischarge (discharged : Bool) :
    dischargeReportRequired true true discharged = true ↔ discharged = true := by
  simp [dischargeReportRequired]

example : dischargeReportRequired true true true = true := rfl
example : dischargeReportRequired true true false = false := rfl
example : dischargeReportRequired false true true = false := rfl

/- 原文
第二十一条　  本条例的用语含义如下：
结核病：指由结核杆菌引起的慢性感染性疾病。
肺结核病：指由结核杆菌引起的肺部慢性感染性疾病。
传染性肺结核病：指痰结核菌检查阳性的肺结核病。
结核病防治机构：本条例中所指的结核病防治机构包括各级结核病防治专业机构、疾病控制机构中的结核病防治部门和县级以上人民政府卫生行政部门指定的承担结核病防治工作的医疗机构。
医疗保健机构：指医院、卫生院(所)、门诊部(所)、疗养院(所)、妇幼保健院(站)及与上述机构业务活动相同的单位，包括社区卫生服务中心、站及个体医疗机构等。
全程督导化疗：指肺结核病人在接受短程抗结核治疗期间，每次用药均在医务工作者、经过培训的家庭成员或者志愿者的面视下进行服药。
基层医疗保健人员：指镇、乡村、街道、社区、机关、企事业单位等的医疗保健人员。
-/

/- 机构定义中的医疗机构指定。医疗机构经县级以上卫生行政部门指定并承担相应防治工作时列入定义 -/
def designatedPreventionInstitution (designated atLeastCounty undertakesPreventionWork : Bool) : Bool :=
  designated && atLeastCounty && undertakesPreventionWork

theorem belowCountyDesignationInsufficient (designated undertakesWork : Bool) :
    designatedPreventionInstitution designated false undertakesWork = false := by
  simp [designatedPreventionInstitution]

example : designatedPreventionInstitution true true true = true := rfl
example : designatedPreventionInstitution true true false = false := rfl

end LocalLaw.«福建省».«福州市».«福州市结核病防治条例»


/- 《福州市结核病防治条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f6b0b13718
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
-/

namespace LocalLaw.«福建省».«福州市».«福州市结核病防治条例».Extra11

/- 原文
第十一条　 
结核病防治机构、医疗保健机构和结核病病人，应当按照卫生防疫机构的要求对结核菌污染的场所、污水、排泄物和废弃培养基等进行消毒或者卫生处理。
-/

/- 法定主体遵从卫生主管机构要求。结核病防治机构、医疗保健机构及患者须遵从卫生防疫机构对条列污染对象的处理要求 -/
def tuberculosisContaminationAdministrativeDuty (tuberculosisPreventionAgency medicalInstitution patient regulatedContaminatedObject requirementFromHealthPreventionAuthority : Bool) : Bool :=
  (tuberculosisPreventionAgency || medicalInstitution || patient) && regulatedContaminatedObject && requirementFromHealthPreventionAuthority

theorem tuberculosisContaminationAdministrativeDutyBoundary :
    tuberculosisContaminationAdministrativeDuty true true true true true = true ∧ tuberculosisContaminationAdministrativeDuty true true true true false = false := by decide

example : tuberculosisContaminationAdministrativeDuty true true true true true = true := by decide
example : tuberculosisContaminationAdministrativeDuty true true true true false = false := by decide

end LocalLaw.«福建省».«福州市».«福州市结核病防治条例».Extra11
