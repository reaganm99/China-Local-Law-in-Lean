import Std

/- 《延边朝鲜族自治州城市管理条例》
延边朝鲜族自治州人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
-/

namespace LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州城市管理条例»

/- 原文
第六条　供水、供热、供电、供气、邮政、通信、有线电视、公共交通等服务单位应当保证经营服务范围内设备和设施的正常运行和安全整洁，配合做好城市管理工作。
物业服务单位和社区居民委员会有权对所辖住宅小区范围内违反城市管理规定的行为进行劝阻；劝阻无效的，应当及时报告并协助城市管理部门或者相关部门依法查处。
-/

/- 住宅小区内劝阻无效后的处置。物业服务单位或社区居民委员会对所辖小区的城市管理违规行为劝阻无效后应及时报告并协助查处 -/
def reportAndAssistRequired (responsibleBody localViolation dissuasionFailed : Bool) : Bool :=
  responsibleBody && localViolation && dissuasionFailed

theorem article6_successfulDissuasion (responsibleBody localViolation : Bool) :
    reportAndAssistRequired responsibleBody localViolation false = false := by
  simp [reportAndAssistRequired]

example : reportAndAssistRequired true true true = true := by decide
example : reportAndAssistRequired true true false = false := by decide

/- 原文
第十一条　户外广告、牌匾设施（含电子屏）应当符合城市市容专业规划；尚未制定规划的，应当符合当地城市管理部门规定的位置、体量、数量等要求。
设置大型户外广告牌必须征得城市管理部门同意后，按照有关规定办理审批手续。
户外广告、牌匾设施应当按照《延边朝鲜族自治州朝鲜语言文字工作条例》规定，使用规范汉字和朝鲜文字。
户外广告、牌匾设置者应当加强日常维护，对破损、脱色、字体残缺等影响市容或者危及公共安全的广告牌匾，及时维修或者更新；到期、废弃的，应当及时拆除。
-/

/- 户外广告和牌匾的规划符合性。已有市容专业规划的按规划判断，尚未制定规划的按城市管理部门的相关要求判断 -/
def advertisingMeetsPlanningRule (hasPlan meetsPlan meetsDepartmentRequirements : Bool) : Bool :=
  if hasPlan then meetsPlan else meetsDepartmentRequirements

theorem article11_advertisingPlanApplies (meetsPlan meetsDepartmentRequirements : Bool) :
    advertisingMeetsPlanningRule true meetsPlan meetsDepartmentRequirements = meetsPlan := rfl

example : advertisingMeetsPlanningRule false false true = true := by decide
example : advertisingMeetsPlanningRule true false true = false := by decide

/- 原文
第十八条　任何单位和个人不得擅自占用城镇绿地或者改变国土空间规划用途。因建设或者其他特殊需要临时占用城镇绿地的，须经国土空间规划主管部门同意，并按照有关规定办理临时用地手续；临时占用结束后，应当在规定期限内恢复原状，造成损失的，应当予以补偿。
-/

/- 城镇绿地临时占用。建设或其他特殊需要、规划主管部门同意和依规定办理临时用地手续是临时占用的条件 -/
def greenSpaceTemporaryUsePermitted (specialNeed planningConsent landProcedures : Bool) : Bool :=
  specialNeed && planningConsent && landProcedures

theorem article18_proceduresRequired (specialNeed planningConsent : Bool) :
    greenSpaceTemporaryUsePermitted specialNeed planningConsent false = false := by
  simp [greenSpaceTemporaryUsePermitted]

example : greenSpaceTemporaryUsePermitted true true true = true := by decide
example : greenSpaceTemporaryUsePermitted true true false = false := by decide

/- 原文
第二十五条　机动车、非机动车应当在规定地点有序停放，不得妨碍其他车辆和行人通行。
禁止在城市道路或者其他公共场所停放废弃机动车。
有下列情形之一的，可以视为废弃机动车：
（一）经认定为报废的；
（二）经认定为无主的；
（三）其他可以认定为废弃机动车的情形。
-/

/- 公共场所废弃机动车停放。公共道路或其他公共场所停放已经认定报废、无主或符合其他可认定废弃情形的机动车，触发本款禁止规则 -/
def abandonedParkingProhibited (publicPlace scrapped ownerless otherGround : Bool) : Bool :=
  publicPlace && (scrapped || ownerless || otherGround)

theorem article25_ownerlessVehicle (scrapped otherGround : Bool) :
    abandonedParkingProhibited true scrapped true otherGround = true := by
  simp [abandonedParkingProhibited]

example : abandonedParkingProhibited true false true false = true := by decide
example : abandonedParkingProhibited true false false false = false := by decide
example : abandonedParkingProhibited false true false false = false := by decide

end LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州城市管理条例»
