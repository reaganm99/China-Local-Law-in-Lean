import Std

/- 《盘锦市气象灾害防御条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2025-12-04，施行日 2025-12-31
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市气象灾害防御条例»

/- 原文
第十八条　市、县（区）人民政府、有关部门应当整合完善气象灾害监测信息网络，建立多元信息共享平台，实现气象信息资源共享。
自然资源、生态环境、交通运输、水利、农业农村、应急管理、水文、通信、电力等部门和单位设置气象监测设施，应当符合国家标准或者行业标准，纳入气象灾害监测信息网络。
-/

/- 第二款。所列部门和单位设置的气象监测设施须符合国家标准或行业标准，并纳入监测信息网络 -/
def monitoringFacilityCompliant (nationalStandard industryStandard inNetwork : Bool) : Prop :=
  (nationalStandard = true ∨ industryStandard = true) ∧ inNetwork = true

theorem standardsDoNotReplaceNetworkInclusion (nationalStandard industryStandard : Bool) :
    ¬ monitoringFacilityCompliant nationalStandard industryStandard false := by
  intro compliant
  cases compliant.2

example : monitoringFacilityCompliant false true true := by
  unfold monitoringFacilityCompliant
  decide
example : ¬ monitoringFacilityCompliant true true false := by
  unfold monitoringFacilityCompliant
  decide

/- 原文
第二十四条　台风、暴雨（雪）、大风等气象灾害红色预警信号生效期间，下列单位应当立即采取措施防灾避险。
中小学校、职业学校、幼儿园、托育机构等应当按照当地人民政府有关规定，采取停课等措施。对已经到校的学生，学校应当妥善安排教学活动，并做好安全防护工作。
客运车站、码头、港口、公交等运营管理单位应当适时调整、暂停或者取消班次，妥善安置滞留乘客。
景区、公园、游乐场等经营管理单位应当采取停止营业、关闭相关区域、组织人员避险等措施。
在建工地的管理单位应当对设施和设备进行加固，受影响较大的区域应当停止高空作业和户外施工。
户外广告和牌匾等户外设施的所有人、管理人、使用人应当依法加强对户外设施的安全检查，采取加固或者拆除等安全防范措施，消除安全隐患。
除国家机关和直接保障社会公众生产生活运行的企业事业单位外，其他单位可以采取临时停工、停业或者调整工作时间等措施。
-/

/- 末款。适用的红色预警生效期间，国家机关和直接保障社会公众生产生活运行的企事业单位以外的其他单位，可采取临时停工、停业或调时措施 -/
def temporaryAdjustmentPermitted (redAlertActive governmentAgency directPublicServiceEntity : Bool) : Prop :=
  redAlertActive = true ∧ governmentAgency = false ∧ directPublicServiceEntity = false

theorem excludedUnitsNotCovered (redAlertActive governmentAgency publicService : Bool)
    (excluded : governmentAgency = true ∨ publicService = true) :
    ¬ temporaryAdjustmentPermitted redAlertActive governmentAgency publicService := by
  intro permitted
  rcases excluded with agency | service
  · have impossible := agency.symm.trans permitted.2.1
    cases impossible
  · have impossible := service.symm.trans permitted.2.2
    cases impossible

example : temporaryAdjustmentPermitted true false false := by
  unfold temporaryAdjustmentPermitted
  decide
example : ¬ temporaryAdjustmentPermitted true false true := by
  unfold temporaryAdjustmentPermitted
  decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市气象灾害防御条例»
