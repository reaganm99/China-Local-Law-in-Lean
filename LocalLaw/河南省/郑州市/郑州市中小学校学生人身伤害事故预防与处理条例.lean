import Std

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2022-01-01，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市中小学校学生人身伤害事故预防与处理条例»

/- 原文
第一条　为有效预防和妥善处理中小学校学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等有关法律、法规规定，结合本市实际，制定本条例。
-/

/- 事故预防处理及保护学生学校权益和维持教学秩序的立法目的。事故预防处理及保护学生学校权益和维持教学秩序的立法目的，按条文所列条件判断。 -/
def statutoryPurposes (prevention : Bool) (handling : Bool) (rights : Bool) (order : Bool) : Bool := prevention && handling && rights && order

theorem statutoryPurposesApplies : statutoryPurposes true true true true = true := by decide

example : statutoryPurposes true true true true = true := statutoryPurposesApplies
example : statutoryPurposes true true false true = false := by decide

/- 原文
第六条　学生人身伤害事故的处理应当遵循及时、合法、客观公正、合理适当的原则，做到事实清楚、责任明确。
-/

/- 事故处理原则中的及时合法和客观公正。事故处理原则中的及时合法和客观公正，按条文所列条件判断。 -/
def properHandling (timely : Bool) (lawful : Bool) (impartial : Bool) : Bool := timely && lawful && impartial

theorem properHandlingApplies : properHandling true true true = true := by decide

example : properHandling true true true = true := properHandlingApplies
example : properHandling true false true = false := by decide

/- 原文
第九条　规划部门规划学校选址应当符合安全、消防、环保、卫生等要求，并按有关规定与集贸市场、交通主干道、公共娱乐场所、医院传染病病房、放射源等不利于学生学习和身心健康以及危及学生安全的场所保持安全距离。
学校周边不得新建产生有害气体、噪声等污染环境的项目，不得设置有毒、有害、易燃、易爆等危险品存放场所。现有的污染环境的项目和危险品存放场所，应当采取安全防护措施。
-/

/- 学校周边新建污染环境项目的禁止规则。学校周边新建污染环境项目的禁止规则，按条文所列条件判断。 -/
def pollutingProjectProhibited (nearSchool : Bool) (newProject : Bool) (polluting : Bool) : Bool := nearSchool && newProject && polluting

theorem pollutingProjectProhibitedApplies : pollutingProjectProhibited true true true = true := by decide

example : pollutingProjectProhibited true true true = true := pollutingProjectProhibitedApplies
example : pollutingProjectProhibited true false true = false := by decide

/- 原文
第十七条　学校组织学生参加的劳动、实习、社会实践等教育教学活动，应当符合学生的心理、生理特点和身体健康状况，并应当在可预见的范围内采取必要的安全防范措施，保证学生活动及往返途中的安全。
-/

/- 学校组织教育教学活动时对可预见风险采取必要措施。学校组织教育教学活动时对可预见风险采取必要措施，按条文所列条件判断。 -/
def safeguardsRequired (schoolOrganized : Bool) (educational : Bool) (foreseeable : Bool) : Bool := schoolOrganized && educational && foreseeable

theorem safeguardsRequiredApplies : safeguardsRequired true true true = true := by decide

example : safeguardsRequired true true true = true := safeguardsRequiredApplies
example : safeguardsRequired true true false = false := by decide

/- 原文
第二十四条　下列情形之一造成的学生人身伤害事故，由学校承担赔偿责任：
（一）学校使用的教育教学设施、生活设施及设备不符合安全标准或管理、维护不当的；
（二）学校组织的教育教学活动，未按规定对学生进行必要的安全教育且未采取必要的安全防护措施的；
（三）学校组织的劳动、体育运动等体力活动，超出学生年龄和一般生理承受能力的；
（四）向学生提供的药品、食品、饮用水、文具或者其他物品不符合卫生、安全标准的；
（五）学校明知学生有不适应某种教育教学活动的特异体质或疾病，未予以必要照顾的；
（六）学校明知学生患有需要隔离治疗的传染病但未采取有效防范措施的；
（七）学校发现学生突发疾病或受伤害，未及时采取相应救护措施的；
（八）教职员侮辱、殴打、体罚或者变相体罚学生的；
（九）教职员擅离工作岗位，或者虽在工作岗位但未履行职责的；
（十）其他依法应当由学校承担责任的情形。
-/

/- 设施不合标准或管理维护不当造成事故的赔偿责任。设施不合标准或管理维护不当造成事故的赔偿责任，按条文所列条件判断。 -/
def facilityLiability (causedAccident : Bool) (substandard : Bool) (mismanaged : Bool) : Bool := causedAccident && (substandard || mismanaged)

theorem facilityLiabilityApplies : facilityLiability true false true = true := by decide

example : facilityLiability true false true = true := facilityLiabilityApplies
example : facilityLiability false true true = false := by decide

/- 原文
第二十五条　下列情形之一造成的学生人身伤害事故，学校管理并无不当的，不承担事故责任：
（一）非因学校过错造成学生自杀、自伤的；
（二）在学校组织的校外活动、课外活动以及住校期间，学生擅自离开集体或擅自离开学校发生事故的；
（三）学生自行到校或放学后擅自滞留学校期间发生事故的；
（四）其他依法不属于学校承担责任的情形。
-/

/- 学校管理无不当且学生自行到校期间发生事故时免负事故责任。学校管理无不当且学生自行到校期间发生事故时免负事故责任，按条文所列条件判断。 -/
def noSchoolLiability (properManagement : Bool) (independentArrival : Bool) (accidentDuringArrival : Bool) : Bool := properManagement && independentArrival && accidentDuringArrival

theorem noSchoolLiabilityApplies : noSchoolLiability true true true = true := by decide

example : noSchoolLiability true true true = true := noSchoolLiabilityApplies
example : noSchoolLiability false true true = false := by decide

/- 原文
第二十七条　在学校负有管理责任的范围内，因学校和学生以外的第三人的过错造成学生人身伤害事故的，由第三人承担侵权责任；学校未尽到安全保障义务的，承担相应的补充责任。
-/

/- 学校管理范围内第三人过错造成事故且学校未尽保障义务时的补充责任。学校管理范围内第三人过错造成事故且学校未尽保障义务时的补充责任，按条文所列条件判断。 -/
def supplementalLiability (withinManagement : Bool) (thirdPartyCaused : Bool) (schoolFailed : Bool) : Bool := withinManagement && thirdPartyCaused && schoolFailed

theorem supplementalLiabilityApplies : supplementalLiability true true true = true := by decide

example : supplementalLiability true true true = true := supplementalLiabilityApplies
example : supplementalLiability true true false = false := by decide

/- 原文
第三十四条　学生人身伤害事故处理过程中，受伤害学生的监护人或参与事故处理的其他与受伤害学生有关的人员，不得有侮辱、殴打教职员、事故处理人员及侵占、破坏学校设施、设备的行为，不得扰乱学校正常的教育教学秩序。
-/

/- 事故处理期间参与处理的有关人员不得扰乱正常教学秩序。事故处理期间参与处理的有关人员不得扰乱正常教学秩序，按条文所列条件判断。 -/
def disruptionProhibited (relatedParticipant : Bool) (handling : Bool) (disruption : Bool) : Bool := relatedParticipant && handling && disruption

theorem disruptionProhibitedApplies : disruptionProhibited true true true = true := by decide

example : disruptionProhibited true true true = true := disruptionProhibitedApplies
example : disruptionProhibited true false true = false := by decide

/- 原文
第三十五条　学生人身伤害事故的赔偿范围和标准按照国家有关规定执行。
按照事故处理结果应当由学校负担的赔偿金，由学校负责筹措；学校筹措资金有困难的，由学校举办者协助筹措。
因学校过错发生重大、群体性学生人身伤害事故的处理所需资金，购买学校责任保险的，由责任保险赔付金解决，不足部分由学校举办者承担；未购买学校责任保险的，由学校举办者承担。
-/

/- 学校筹措应负担的赔偿金困难时由举办者协助。学校筹措应负担的赔偿金困难时由举办者协助，按条文所列条件判断。 -/
def sponsorAssistance (schoolOwes : Bool) (fundingDifficult : Bool) : Bool := schoolOwes && fundingDifficult

theorem sponsorAssistanceApplies : sponsorAssistance true true = true := by decide

example : sponsorAssistance true true = true := sponsorAssistanceApplies
example : sponsorAssistance true false = false := by decide

/- 原文
第三十六条　发生学生人身伤害事故，学校有下列情形之一的，教育行政部门、公安机关、卫生行政部门应当责令其限期整顿；情节严重或者拒不改正的，依照有关法律、法规规定给予行政处罚。对直接负责的主管人员和其他直接责任人员由教育行政部门依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）未按照规定履行职责，存在重大安全隐患的；
（二）瞒报、缓报或者谎报学生人身伤害事故，造成严重后果的；
（三）妨碍学生人身伤害事故调查或者提供虚假情况的。
-/

/- 发生事故且学校妨碍调查或提供虚假情况时责令限期整顿。发生事故且学校妨碍调查或提供虚假情况时责令限期整顿，按条文所列条件判断。 -/
def rectificationRequired (accident : Bool) (obstruction : Bool) (falseInformation : Bool) : Bool := accident && (obstruction || falseInformation)

theorem rectificationRequiredApplies : rectificationRequired true false true = true := by decide

example : rectificationRequired true false true = true := rectificationRequiredApplies
example : rectificationRequired true false false = false := by decide

/- 原文
第三十八条　受伤害学生的监护人或者其他有关人员，在事故处理过程中扰乱学校正常教育教学秩序，或者侵犯学校、教职员及事故处理人员合法权益，违反治安管理规定的，由公安机关依法处理；造成损失的，依法承担赔偿责任。
-/

/- 有关人员在事故处理中扰乱教学秩序造成损失的赔偿。有关人员在事故处理中扰乱教学秩序造成损失的赔偿，按条文所列条件判断。 -/
def civilCompensation (relatedPerson : Bool) (inProceedings : Bool) (disruption : Bool) (loss : Bool) : Bool := relatedPerson && inProceedings && disruption && loss

theorem civilCompensationApplies : civilCompensation true true true true = true := by decide

example : civilCompensation true true true true = true := civilCompensationApplies
example : civilCompensation true true true false = false := by decide

/- 原文
第三十九条　对学生人身伤害事故负有责任的学生，学校可以依据学籍管理的规定给予相应的处分；情节严重的，由有关部门依照有关法律、法规的规定予以处理。
-/

/- 学校可依学籍管理规定处分对事故负有责任的学生。学校可依学籍管理规定处分对事故负有责任的学生，按条文所列条件判断。 -/
def schoolDisciplineMayApply (student : Bool) (responsible : Bool) (consistentWithEnrollmentRules : Bool) : Bool := student && responsible && consistentWithEnrollmentRules

theorem schoolDisciplineMayApplyApplies : schoolDisciplineMayApply true true true = true := by decide

example : schoolDisciplineMayApply true true true = true := schoolDisciplineMayApplyApplies
example : schoolDisciplineMayApply true false true = false := by decide

/- 原文
第四十条　本条例下列用语的含义为：
（一）中小学校，是指本市行政区域内经批准依法设立的全日制小学、初级中学、高级中学、特殊教育学校、各类中等职业学校等教育机构。
（二）学生，是指在本条第（一）项所列中小学校就读的受教育者。
（三）教职员，是指本条第（一）项所列中小学校的校长、教师及其他工作人员。
（四）教育教学活动期间，是指按照学校规定的校内活动期间和寄宿制学生住宿期间，以及学校组织安排的校外活动期间。
（五）人身伤害，是指死亡、肢体残疾、组织器官功能障碍及其他影响人身健康的损伤。
-/

/- 依法批准设于本市的全日制法定类别学校。依法批准设于本市的全日制法定类别学校，按条文所列条件判断。 -/
def schoolDefinition (inCity : Bool) (approvedLawfully : Bool) (fullTime : Bool) (listedType : Bool) : Bool := inCity && approvedLawfully && fullTime && listedType

theorem schoolDefinitionApplies : schoolDefinition true true true true = true := by decide

example : schoolDefinition true true true true = true := schoolDefinitionApplies
example : schoolDefinition true false true true = false := by decide

/- 原文
第四十一条　技工学校的学生人身伤害事故的预防和处理工作依照本条例规定执行。
-/

/- 技工学校学生伤害事故预防和处理直接适用。技工学校学生伤害事故预防和处理直接适用，按条文所列条件判断。 -/
def technicalSchoolApplication (technicalSchool : Bool) (studentAccidentWork : Bool) : Bool := technicalSchool && studentAccidentWork

theorem technicalSchoolApplicationApplies : technicalSchoolApplication true true = true := by decide

example : technicalSchoolApplication true true = true := technicalSchoolApplicationApplies
example : technicalSchoolApplication false true = false := by decide

/- 原文
第四十二条　学前教育机构中的学龄前儿童，以及青少年宫、少年儿童活动中心、少年业余体校和其他校外教育机构的未成年学生人身伤害事故的预防与处理，参照本条例执行。
-/

/- 学前教育机构学龄前儿童事故预防处理参照执行。学前教育机构学龄前儿童事故预防处理参照执行，按条文所列条件判断。 -/
def preschoolReference (preschoolInstitution : Bool) (preschoolChild : Bool) : Bool := preschoolInstitution && preschoolChild

theorem preschoolReferenceApplies : preschoolReference true true = true := by decide

example : preschoolReference true true = true := preschoolReferenceApplies
example : preschoolReference true false = false := by decide

/- 原文
第四十三条　本条例自2007年1月1日起施行。
-/

/- 施行日。原文规定的2007年1月1日施行起点，按条文所列条件判断。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencement (date : Nat) : Bool := decide (20070101 ≤ date)

theorem commencementApplies : commencement 20070101 = true := by decide

example : commencement 20070101 = true := commencementApplies
example : commencement 20061231 = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市中小学校学生人身伤害事故预防与处理条例»
