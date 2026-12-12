import Std

/- 《金华市传统村落保护条例》
金华市人民代表大会常务委员会 · 索引公布日 2019-06-14，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
-/

namespace LocalLaw.«浙江省».«金华市».«金华市传统村落保护条例»

/- 原文
第六条　传统村落所在地乡（镇）人民政府、街道办事处应当加强传统村落的日常管理，履行下列工作职责:
（一）组织编制传统村落保护发展规划；
（二）制定传统村落保护实施方案，并组织实施；
（三）做好传统村落消防安全、白蚁等病虫害防治工作；
（四）依法劝阻、制止违反传统村落保护发展规划的行为；
（五）指导村民委员会做好传统村落保护工作。
-/

/- 日常管理。选取编制规划、制定并组织实施方案、指导村委会三项职责 -/
def selectedDuties (plans scheme implements guides : Bool) : Bool :=
  plans && scheme && implements && guides

theorem selectedDutiesRequireImplementation (plans scheme guides : Bool) :
    selectedDuties plans scheme false guides = false := by
  simp [selectedDuties]

example : selectedDuties true true true true = true := by decide
example : selectedDuties true true false true = false := by decide

/- 原文
第三十八条　传统村落被依法认定为历史文化名村的，应当遵守历史文化名村保护相关法律、法规的规定。
在传统村落保护范围内涉及文物保护、非物质文化遗产保护的，应当遵守文物保护、非物质文化遗产保护相关法律、法规的规定。
本市行政区域内在传统村落以外，符合本条例规定的传统建筑认定条件的建筑物、构筑物，可以参照本条例传统建筑的有关规定执行。
-/

/- 传统建筑参照保护。市域内村落外且符合认定条件的建筑物或构筑物可以参照有关规定 -/
def mayApplyByReference (inCity outsideVillage buildingOrStructure qualifies : Bool) : Bool :=
  inCity && outsideVillage && buildingOrStructure && qualifies

theorem referenceDependsOnRecognition (qualifies : Bool) :
    mayApplyByReference true true true qualifies = qualifies := by
  simp [mayApplyByReference]

example : mayApplyByReference true true true true = true := by decide
example : mayApplyByReference true false true true = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市传统村落保护条例»
