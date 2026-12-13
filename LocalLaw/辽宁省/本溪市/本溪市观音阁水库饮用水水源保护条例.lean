import Std

/- 《本溪市观音阁水库饮用水水源保护条例》
本溪市人民代表大会常务委员会 · 索引公布日 2020-05-21，施行日 2020-06-05
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市观音阁水库饮用水水源保护条例»

/- 原文
第三条　本条例适用于本溪市境域内观音阁水库饮用水水源（以下简称水源）保护及相关管理工作。
-/

/- 地域及事项。本溪市境内的观音阁水库饮用水水源保护及相关管理工作适用本条例。 -/
def inScope (inCity atReservoir protection relatedManagement : Bool) : Bool :=
  inCity && atReservoir && (protection || relatedManagement)
theorem outsideCityExcluded (r p m : Bool) : inScope false r p m = false := by
  rfl
example : inScope true true false true = true := by decide
example : inScope true false true false = false := by decide

/- 原文
第二十七条　饮用水水源保护区和准保护区内的乡（镇）人民政府负责制定乡（镇）水源保护管理办法和应急预案；在饮用水水源准保护区内建设规范化公共厕所，配套生活垃圾收集转运设备，并完成清洁化改造；对饮用水水源保护区内的隔离防护设施、界碑、宣传牌等基础设施进行日常管护；开展饮用水水源二级保护区和准保护区的日常巡查；引导和督促村民委员会结合当地实际，在村规民约中规定村民保护饮用水水源的义务，落实保护措施。
乡（镇）人民政府遇有下列情况，应当及时向上一级人民政府或者有关部门报告：
（一）发现饮用水水源保护区内的标志标牌、界碑、隔离网等基础防护设施损坏或者被破坏的；
（二）发现饮用水水源保护区内违规建设或者开发的；
（三）水质受到污染，可能影响饮用水安全的；
（四）发现本条例规定的违法行为，需要调查处理的。
-/

/- 乡镇报告义务。保护区或准保护区内的乡镇发现条列情形之一时，应及时向上一级政府或有关部门报告。 -/
def mustReport (coveredTown damagedFacilities illegalDevelopment unsafePollution violationNeedingInvestigation : Bool) : Bool :=
  coveredTown && (damagedFacilities || illegalDevelopment || unsafePollution || violationNeedingInvestigation)
theorem developmentTriggersReport (d p v : Bool) : mustReport true d true p v = true := by
  simp [mustReport]
example : mustReport true false false true false = true := by decide
example : mustReport true false false false false = false := by decide

/- 原文
第三十七条　生态环境、水行政主管部门或者其他依照本条例规定行使监督管理权的部门，不按本条例规定采取饮用水水源保护措施；发现违法行为或者接到对违法行为举报后不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法依规给予处理、处分。
-/

/- 直接责任人员处理。有监督管理权的部门发现违法行为或接到举报后不予查处，对直接责任人员依法依规处理或处分。 -/
def triggersAccountability (supervisory skippedMeasures foundViolation receivedReport pursuedViolation otherFailure : Bool) : Bool :=
  supervisory && (skippedMeasures || ((foundViolation || receivedReport) && !pursuedViolation) || otherFailure)
theorem ignoredReportTriggersAccountability (m f o : Bool) : triggersAccountability true m f true false o = true := by
  simp [triggersAccountability]
example : triggersAccountability true false false true false false = true := by decide
example : triggersAccountability true false false true true false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市观音阁水库饮用水水源保护条例»
