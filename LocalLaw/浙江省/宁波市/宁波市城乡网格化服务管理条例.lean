import Std

/- 《宁波市城乡网格化服务管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市城乡网格化服务管理条例»

/- 原文
第四条　市和区（县、市）负责网格化服务管理工作的部门或者机构（以下简称网格化主管单位），承担网格化服务管理的组织协调、指挥调度、联动处置、跟踪反馈、监督检查、绩效考评、宣传引导等职责。
民政、农业农村、财政、人力资源和社会保障、公安、机构编制、信访、司法行政、应急管理、消防救援、教育、生态环境、卫生健康、综合行政执法、大数据等部门应当按照各自职责做好网格化服务管理工作。
-/

/- 网格化主管单位的职责。第一款列举组织协调、指挥调度、联动处置、跟踪反馈、监督检查、绩效考评和宣传引导等职责。此处检验七项列举职责的覆盖情况。 -/
def article4EnumeratedDutiesCovered (coordination dispatch linkedHandling feedback oversight assessment communication : Bool) : Bool :=
  coordination && dispatch && linkedHandling && feedback && oversight && assessment && communication

theorem article4_coverage_includes_feedback (coordination dispatch linkedHandling feedback oversight assessment communication : Bool)
    (h : article4EnumeratedDutiesCovered coordination dispatch linkedHandling feedback oversight assessment communication = true) :
    feedback = true := by
  simpa [article4EnumeratedDutiesCovered, Bool.and_eq_true] using (show feedback = true from by
    cases feedback <;> simp_all [article4EnumeratedDutiesCovered])

example : article4EnumeratedDutiesCovered true true true true true true true = true := by decide
example : article4EnumeratedDutiesCovered true true true false true true true = false := by decide

/- 原文
第十二条　对纳入清单的事项，有关单位应当会同同级网格化主管单位明确职责范围，确定人员进行业务指导或者共同办理，提供信息技术支持和必要经费等保障，并接受同级网格化主管单位的工作监督。
有关单位未落实前款规定的，同级网格化主管单位应当督促其改正；未改正的，按照相关规定对该清单事项作退出处理。
-/

/- 清单事项未落实义务后的程序。有关单位未落实清单事项相关义务时由同级网格化主管单位督促改正，未改正的按相关规定作退出处理。 -/
def article12ExitCondition (listed dutyUnfulfilled urgedToCorrect corrected : Bool) : Bool :=
  listed && dutyUnfulfilled && urgedToCorrect && !corrected

theorem article12_correction_blocks_exit (listed dutyUnfulfilled urgedToCorrect : Bool) :
    article12ExitCondition listed dutyUnfulfilled urgedToCorrect true = false := by
  simp [article12ExitCondition]

example : article12ExitCondition true true true false = true := by decide
example : article12ExitCondition true true false false = false := by decide
example : article12ExitCondition true true true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市城乡网格化服务管理条例»


/- 《宁波市城乡网格化服务管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市城乡网格化服务管理条例».Extra9

/- 原文
第九条　网格、微网格以及网格服务管理人员按照区域、类型等实行统一编码、动态调整。
-/

/- 编码管理。网格、微网格网格人员按区域、类型等统一编码和动态调整。 -/
def gridCodingArrangement (coversGrids coversMicrogrids coversGridStaff accountsForRegionAndType unifiedCoding dynamicAdjustments : Bool) : Bool :=
  coversGrids && coversMicrogrids && coversGridStaff && accountsForRegionAndType && unifiedCoding && dynamicAdjustments

theorem gridCodingArrangementIff (coversGrids coversMicrogrids coversGridStaff accountsForRegionAndType unifiedCoding dynamicAdjustments : Bool) :
    gridCodingArrangement coversGrids coversMicrogrids coversGridStaff accountsForRegionAndType unifiedCoding dynamicAdjustments = true ↔ coversGrids = true ∧ coversMicrogrids = true ∧ coversGridStaff = true ∧ accountsForRegionAndType = true ∧ unifiedCoding = true ∧ dynamicAdjustments = true := by
  simp [gridCodingArrangement, Bool.and_eq_true, and_assoc]

example : gridCodingArrangement true true true true true true = true := by decide
example : gridCodingArrangement false true true true true true = false := by decide
example : gridCodingArrangement true false true true true true = false := by decide
example : gridCodingArrangement true true false true true true = false := by decide
example : gridCodingArrangement true true true false true true = false := by decide
example : gridCodingArrangement true true true true false true = false := by decide
example : gridCodingArrangement true true true true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市城乡网格化服务管理条例».Extra9
