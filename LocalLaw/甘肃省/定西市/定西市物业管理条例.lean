import Std

/- 《定西市物业管理条例》
定西市人民代表大会常务委员会 · 索引公布日 2024-08-06，施行日 2024-08-06
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
-/

namespace LocalLaw.«甘肃省».«定西市».«定西市物业管理条例»

/- 原文
第十二条　实施承接查验的物业，应当具备以下条件：
（一）建设工程竣工验收合格，取得自然资源、应急管理、生态环境等主管部门出具的认可或者准许使用文件，并经房地产行政主管部门备案；
（二）供水、排水、供电、供气、供热、通信、公共照明、有线电视等共用设施设备按规划设计要求建成，已安装符合国家质量标准的独立计量器具，并经法定检验机构检定合格；
（三）共用服务设施已按照规划设计要求建成；
（四）道路、绿地和物业服务用房等共用配套设施按照规划设计要求建成，并满足使用功能要求；
（五）电梯、二次供水、高压供电、消防设施、压力容器、电子监控系统等共用设施设备取得使用合格证书；
（六）物业使用、维护和管理的相关技术资料完整齐全；
（七）法律、法规规定的其他条件。
-/

/- 物业承接查验的准入条件。七类法定条件须同时具备 -/
def inspectionEligible (construction utilities facilities amenities certificates
    records otherConditions : Bool) : Bool :=
  construction && utilities && facilities && amenities && certificates &&
    records && otherConditions

theorem missing_records_precludes_inspection (construction utilities facilities amenities
    certificates otherConditions : Bool) :
    inspectionEligible construction utilities facilities amenities certificates false
      otherConditions = false := by
  simp [inspectionEligible]

example : inspectionEligible true true true true true true true = true := by decide
example : inspectionEligible true true true true true false true = false := by decide

/- 原文
第十三条　建设单位在物业服务合同签订十五日以前，应当与选聘的物业服务人完成共用部位、共用设施设备的承接查验工作，承接查验形成书面查验记录并加盖公章予以确认，物业承接查验记录应当作为前期物业服务合同的附件。
不符合承接查验条件的，物业服务人应当在五日内书面通知建设单位，建设单位应当在五日内解决并进行复验。
-/

/- 承接查验及其书面记录。在签订合同至少十五日前完成查验，书面记录盖章并作为前期合同附件 -/
def handoverComplete (daysBeforeSigning : Nat) (record sealed attached : Bool) : Bool :=
  decide (15 ≤ daysBeforeSigning) && record && sealed && attached

theorem fourteen_days_insufficient (record sealed attached : Bool) :
    handoverComplete 14 record sealed attached = false := by rfl

example : handoverComplete 15 true true true = true := by decide
example : handoverComplete 15 true true false = false := by decide

def followUpComplete (noticeDays remediationDays : Nat) (written rechecked : Bool) : Bool :=
  decide (noticeDays ≤ 5) && written && decide (remediationDays ≤ 5) && rechecked

example : followUpComplete 5 5 true true = true := by decide
example : followUpComplete 5 6 true true = false := by decide

/- 原文
第二十四条　业主、物业使用人不得违反规定饲养大型犬、烈性犬或大量饲养动物等有危害或妨碍他人正常生活的行为。饲养动物应当符合动物防疫及有关法律、法规的规定。
-/

/- 物业区域内饲养动物。饲养动物应符合有关法律法规，并受本条对违法饲养和妨碍他人生活行为的约束 -/
def keepingCompliant (applicableRequirements prohibitedKeeping : Bool) : Bool :=
  applicableRequirements && !prohibitedKeeping

theorem unlawful_keeping_fails (prohibitedKeeping : Bool) :
    keepingCompliant false prohibitedKeeping = false := by rfl

example : keepingCompliant true false = true := by decide
example : keepingCompliant true true = false := by decide

/- 原文
第三十条　物业服务应当包括下列具体事项：
（一）物业共用部分、共用设施设备的使用、管理和维护；
（二）物业服务人与业主委员会或物业管理委员会共同制定服务区域内突发事件的应急预案并定期举行培训、宣传、演练等活动；
（三）公共绿化的维护；
（四）公共区域内环境卫生的维护；
（五）公共区域内秩序维护、安全防范、消防等事项的协助管理服务；
（六）物业使用中对禁止行为的告知、劝阻、报告等义务；
（七）物业维修、更新、改造费用的账务管理；
（八）物业服务档案和物业档案的保管；
（九）其他物业服务管理事项。
-/

/- 物业服务中的维护、财务和档案事项。公共绿化维护、公共区域保洁、维修更新改造费用的账务管理及两类档案保管均应纳入物业服务 -/
def selectedServicesIncluded (greenery sanitation accounts serviceArchive propertyArchive : Bool) : Bool :=
  greenery && sanitation && accounts && serviceArchive && propertyArchive

theorem missing_property_archive_fails (greenery sanitation accounts serviceArchive : Bool) :
    selectedServicesIncluded greenery sanitation accounts serviceArchive false = false := by
  simp [selectedServicesIncluded]

example : selectedServicesIncluded true true true true true = true := by decide
example : selectedServicesIncluded true true true true false = false := by decide

/- 原文
第三十九条　物业服务人经业主大会同意，可以将部分服务事项转包给相关企业，但不得整体转包、转让，或者将全部物业服务支解后分别转委托给第三人。
-/

/- 物业服务事项转包。经业主大会同意可将部分服务转包给相关企业，整体转包、转让及拆分全部服务后分别委托不获许可 -/
inductive DelegationScope where
  | someServices | entire | splitEntire

def delegationAllowed (scope : DelegationScope) (approval relatedCompany : Bool) : Bool :=
  match scope with
  | .someServices => approval && relatedCompany
  | .entire | .splitEntire => false

theorem split_all_services_disallowed (approval relatedCompany : Bool) :
    delegationAllowed .splitEntire approval relatedCompany = false := by rfl

example : delegationAllowed .someServices true true = true := by decide
example : delegationAllowed .entire true true = false := by decide

end LocalLaw.«甘肃省».«定西市».«定西市物业管理条例»
