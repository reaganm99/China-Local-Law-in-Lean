import Std

/- 《广安市城乡污水处理条例》
广安市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
-/

namespace LocalLaw.«四川省».«广安市».«广安市城乡污水处理条例»

/- 原文
第五条　市、县（市、区）人民政府住房城乡建设部门是城镇污水处理主管部门，负责辖区内城镇污水处理工作的指导和监督管理；市人民政府生态环境部门及其派出机构是农村生活污水处理主管部门，负责辖区内农村生活污水处理工作的指导和监督管理。
市、县（市、区）人民政府发展改革、财政、自然资源规划、水务、农业农村、经济信息化、卫生健康、城市管理、应急管理、审计、公安等有关部门依照本条例和其他有关法律法规的规定，在各自职责范围内负责城乡污水处理监督管理相关工作。
-/

/- 第一款城镇污水处理主管部门。市、县级住房城乡建设部门负责辖区内城镇污水处理工作的指导和监督管理。 -/
def urbanWastewaterOversightApplies (housingAuthority withinArea urbanTreatment : Bool) : Bool :=
  housingAuthority && withinArea && urbanTreatment

theorem urbanWastewaterOversight (housingAuthority withinArea urbanTreatment : Bool) (h : urbanTreatment = false) :
    urbanWastewaterOversightApplies housingAuthority withinArea urbanTreatment = false := by
  simp [urbanWastewaterOversightApplies, *]

example : urbanWastewaterOversightApplies true true true = true := by decide
example : urbanWastewaterOversightApplies true true false = false := by decide

/- 原文
第二十三条　污水集中处理设施运营维护单位应当依照法律法规规定，履行下列义务：
（一）建立健全运营维护管理、安全生产和水质检验等制度，规范配备运行操作和维护人员，组织开展日常巡查、维修和养护，保障污水处理设施安全稳定运行；
（二）不得擅自停运全部或者部分污水处理设施，因检修等原因确需停运的，应当在九十个工作日前向污水处理主管部门报告，说明停运原因、时限及应急措施；
（三）保证监测设备正常运行，依法开展自行监测，并保存好完整的原始记录、检测报告，不得擅自关停在线监测设备，禁止篡改、伪造监测数据；
（四）严格执行国家和地方污染物排放标准，确保出水水质达标，并按规定向污水处理主管部门报送水质和水量、主要污染物削减量等信息；
（五）确保恶臭污染治理设备、噪声振动污染控制设备等完备和正常运行，防止产生新的污染；
（六）安装视频监控设备，配备消防设施、安全防护栏、防滑梯、警示牌及救生装备等，保障作业安全；
（七）建立健全污水处理设施建设、运行、主要污染物减排档案，不得虚报、瞒报、拒报、迟报、漏报本条例规定的各项资料；
（八）其他法律法规规定的义务。
-/

/- 第二项停运报告期限。因检修等原因确需停运的，应提前至少九十个工作日向主管部门报告。 -/
def shutdownReportTimely (workingDaysBefore : Nat) : Bool :=
  decide (90 ≤ workingDaysBefore)

theorem shutdownReportOnBoundary : shutdownReportTimely 90 = true := by decide

example : shutdownReportTimely 91 = true := by decide
example : shutdownReportTimely 89 = false := by decide

/- 原文
第二十四条　公共污水管网运营维护单位应当依照法律法规规定，履行下列义务：
（一）加强污水管网日常维护，定期巡视、清淤、检修，防止雨污混接、外水入侵等问题，确保管网正常运行；
（二）在管网主要节点和敏感区域安装流量、化学需氧量、氨氮、pH值等在线监测设备，发现问题及时处置；
（三）其他法律法规规定的义务。
-/

/- 第二项发现问题后的义务。公共污水管网运营维护单位发现问题应及时处置。 -/
def networkIssueResponseApplies (networkOperator issueFound : Bool) : Bool :=
  networkOperator && issueFound

theorem networkIssueResponse (networkOperator issueFound : Bool) (h : issueFound = false) :
    networkIssueResponseApplies networkOperator issueFound = false := by
  simp [networkIssueResponseApplies, *]

example : networkIssueResponseApplies true true = true := by decide
example : networkIssueResponseApplies true false = false := by decide

/- 原文
第四十二条　违反本条例第二十九条第一款规定，排水单位或者个人不缴纳污水处理费的，由市、县（市、区）人民政府依法确定的行政执法部门责令限期缴纳，逾期拒不缴纳的，按照欠缴污水处理费数额确定处罚倍数进行相应的罚款：
（一）欠缴数额不足五万元的，处应缴数额一倍的罚款；
（二）欠缴数额在五万元以上不足十万元的，处应缴数额一点五倍的罚款；
（三）欠缴数额在十万元以上不足二十万元的，处应缴数额二倍的罚款；
（四）欠缴数额在二十万元以上不足五十万元的，处应缴数额二点五倍的罚款；
（五）欠缴数额在五十万元以上的，处应缴数额三倍的罚款。
-/

/- 罚款适用条件和倍数。限期缴纳后逾期拒缴才按欠费档次罚款。将倍数以两倍整数表示。 -/
def wastewaterFineTwiceMultiplier (arrearsYuan : Nat)
    (orderedToPay overdueRefusal : Bool) : Option Nat :=
  if orderedToPay && overdueRefusal then
    if arrearsYuan < 50000 then some 2
    else if arrearsYuan < 100000 then some 3
    else if arrearsYuan < 200000 then some 4
    else if arrearsYuan < 500000 then some 5
    else some 6
  else none

theorem overdueFineAtFiftyThousand :
    wastewaterFineTwiceMultiplier 50000 true true = some 3 := by decide

example : wastewaterFineTwiceMultiplier 49999 true true = some 2 := by decide
example : wastewaterFineTwiceMultiplier 100000 true true = some 4 := by decide
example : wastewaterFineTwiceMultiplier 200000 true true = some 5 := by decide
example : wastewaterFineTwiceMultiplier 500000 true true = some 6 := by decide
example : wastewaterFineTwiceMultiplier 500000 true false = none := by decide

end LocalLaw.«四川省».«广安市».«广安市城乡污水处理条例»
