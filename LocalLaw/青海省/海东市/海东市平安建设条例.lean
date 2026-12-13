import Std

/- 《海东市平安建设条例》
海东市人民代表大会常务委员会 · 索引公布日 2024-08-16，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
-/

namespace LocalLaw.«青海省».«海东市».«海东市平安建设条例»

/- 原文
第十一条　市、县（区）平安建设组织协调机构对存在社会风险隐患的重点区域和突出问题实行专项治理，并限期整改。
-/

/- 专项治理的启动条件。市、县区平安建设组织协调机构针对存在社会风险隐患的重点区域或突出问题实行专项治理并限期整改。 -/
def specialGovernanceDuty (coordinatingBody socialRisk keyArea prominentProblem : Bool) : Bool :=
  coordinatingBody && socialRisk && (keyArea || prominentProblem)

theorem key_area_is_sufficient_category (prominent : Bool) : specialGovernanceDuty true true true prominent = true := by
  rfl

example : specialGovernanceDuty true true false true = true := by decide
example : specialGovernanceDuty true true false false = false := by decide

/- 原文
第二十八条　人民法院、人民检察院、公安、司法行政、教育行政、卫生健康等部门应当畅通、完善侵害未成年人案件强制报告的渠道，加强对教育机构、医疗机构、儿童福利机构、旅馆等单位及其从业者履行强制报告义务情况的宣传引导和监督管理，依法追究责任，保障未成年人合法权益。
-/

/- 强制报告渠道管理。对条文所列部门落实侵害未成年人案件强制报告渠道的畅通和完善义务。 -/
def reportingChannelDuty (listedDepartment caseOfHarmToMinor : Bool) : Bool :=
  listedDepartment && caseOfHarmToMinor

theorem listed_department_has_channel_duty (coveredCase : Bool) : reportingChannelDuty true coveredCase = coveredCase := by
  rfl

example : reportingChannelDuty true true = true := by decide
example : reportingChannelDuty false true = false := by decide

/- 原文
第三十二条　公安、司法行政、卫生健康等部门按照职责分工，加强对吸毒人员的管理，依法开展强制隔离戒毒，并对社区戒毒、社区康复工作提供指导和支持。
乡镇人民政府、街道办事处依法开展社区戒毒和社区康复工作。
-/

/- 社区工作的行政分工。抽取乡镇人民政府、街道办事处依法开展社区戒毒和社区康复的主体分工。 -/
def communityWorkDuty (townshipGovernment subdistrictOffice communityDetox communityRehabilitation : Bool) : Bool :=
  (townshipGovernment || subdistrictOffice) && (communityDetox || communityRehabilitation)

theorem subdistrict_rehabilitation_duty (township detox : Bool) : communityWorkDuty township true detox true = true := by
  cases township <;> cases detox <;> rfl

example : communityWorkDuty false true false true = true := by decide
example : communityWorkDuty false false false true = false := by decide

end LocalLaw.«青海省».«海东市».«海东市平安建设条例»


/- 《海东市平安建设条例》
海东市人民代表大会常务委员会 · 索引公布日 2024-08-16，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
-/

namespace LocalLaw.«青海省».«海东市».«海东市平安建设条例».Extra15

/- 原文
第十五条　本市行政区域内国家机关加强维护国家安全教育和能力建设，防范和依法惩治各种渗透颠覆破坏、暴力恐怖、民族分裂等活动以及其他危害国家安全的违法犯罪行为。
-/

/- 国家机关教育和能力建设职责。本市行政区域内国家机关加强国家安全教育与能力建设 -/
def nationalSecurityEducationDuty (withinHaidong stateOrgan nationalSecurityEducation capacityBuilding : Bool) : Bool :=
  withinHaidong && stateOrgan && nationalSecurityEducation && capacityBuilding

theorem nationalSecurityEducationDutyBoundary :
    nationalSecurityEducationDuty true true true true = true ∧ nationalSecurityEducationDuty true true true false = false := by decide

example : nationalSecurityEducationDuty true true true true = true := by decide
example : nationalSecurityEducationDuty true true true false = false := by decide

end LocalLaw.«青海省».«海东市».«海东市平安建设条例».Extra15
