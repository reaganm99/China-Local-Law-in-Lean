import Std

/- 《枣庄市中小学校幼儿园周边环境管理条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2025-11-24，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市中小学校幼儿园周边环境管理条例»

/- 原文
第二十条　消防救援机构、公安派出所等单位应当根据职责分工开展学校周边场所消防安全检查，发现火灾隐患的，应当及时督促整改。
-/

/- 发现火灾隐患后的行政督促。职责范围内检查学校周边场所时发现火灾隐患的，应及时督促整改 -/
def mustUrgeRectification (nearSchool withinDuty hazardFound : Bool) : Bool :=
  nearSchool && withinDuty && hazardFound

theorem schoolFireRectification (nearSchool hazardFound : Bool) :
    mustUrgeRectification nearSchool false hazardFound = false := by
  cases nearSchool <;> rfl

example : mustUrgeRectification true true true = true := by decide
example : mustUrgeRectification true true false = false := by decide

/- 原文
第二十三条　公安、生态环境、城市管理等部门应当根据各自职责做好学校周边噪声监管，依法查处使用高音喇叭或者其他方式持续发出高噪声影响教育教学秩序的行为。
-/

/- 影响教学秩序的持续高噪声。近校持续发出高噪声且影响教育教学秩序的，不因采用非高音喇叭方式而排除查处 -/
def mustInvestigateNoise (nearSchool withinDuty sustainedHighNoise disruptsTeaching : Bool) :
    Bool :=
  nearSchool && withinDuty && sustainedHighNoise && disruptsTeaching

theorem schoolNoiseEnforcement (nearSchool withinDuty sustainedHighNoise : Bool) :
    mustInvestigateNoise nearSchool withinDuty sustainedHighNoise true =
      (nearSchool && withinDuty && sustainedHighNoise) := by
  simp [mustInvestigateNoise]

example : mustInvestigateNoise true true true true = true := by decide
example : mustInvestigateNoise true true true false = false := by decide

/- 原文
第三十一条　学校周边的文具店、玩具店、便利店、超市等场所销售的文具、玩具等应当符合国家或者行业标准，不得销售含有暴力、色情、恐怖等影响学生身心健康内容的文具、玩具。
禁止向学生提供手机或者其他游戏设备出租、寄存服务。
禁止向未成年人提供、销售管制刀具或者其他可能致人严重伤害的器具等物品。经营者难以判明购买者是否是未成年人的，应当要求其出示身份证件。
-/

/- 学生手机或游戏设备服务。禁止向学生提供手机或者其他游戏设备的出租、寄存服务 -/
def prohibitedDeviceService (student coveredDevice rental storage : Bool) : Bool :=
  student && coveredDevice && (rental || storage)

theorem studentDeviceService (rental : Bool) :
    prohibitedDeviceService true true rental true = true := by
  cases rental <;> rfl

example : prohibitedDeviceService true true true false = true := by decide
example : prohibitedDeviceService true false true false = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市中小学校幼儿园周边环境管理条例»


/- 《枣庄市中小学校幼儿园周边环境管理条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2025-11-24，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市中小学校幼儿园周边环境管理条例».Extra6

/- 原文
第六条　公安、民政、司法行政、财政、人力资源和社会保障、生态环境、住房和城乡建设、交通运输、文化和旅游、卫生健康、应急管理、行政审批服务、市场监督管理、体育、城市管理、消防救援等部门单位按照各自职责，共同做好学校周边环境管理相关工作。
-/

/- 条文明列的部门、单位及其他相关部门、单位。公安、民政等相关部门、单位对学校周边环境管理事项按各自职责共同做好相关工作。 -/
inductive Department where
  | publicSecurity | civilAffairs | judicialAdministration | finance
  | humanResourcesAndSocialSecurity | ecologyAndEnvironment
  | housingAndUrbanRuralDevelopment | transport | cultureAndTourism
  | health | emergencyManagement | administrativeApprovalServices
  | marketRegulation | sports | urbanManagement | fireAndRescue
  | other (covered : Bool)

def coveredDepartment : Department → Bool
  | .other covered => covered
  | _ => true

def participatesInJointManagement (department : Department)
    (schoolSurroundingsManagement withinOwnRemit : Bool) : Bool :=
  coveredDepartment department && schoolSurroundingsManagement && withinOwnRemit

theorem coveredDepartmentParticipatesWithinItsRemit (department : Department)
    (schoolSurroundingsManagement withinOwnRemit : Bool) :
    participatesInJointManagement department schoolSurroundingsManagement withinOwnRemit = true ↔
      (coveredDepartment department = true ∧ schoolSurroundingsManagement = true) ∧ withinOwnRemit = true := by
  simp [participatesInJointManagement]

example : participatesInJointManagement .marketRegulation true true = true := by decide
example : participatesInJointManagement .finance true false = false := by decide
example : participatesInJointManagement (.other false) true true = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市中小学校幼儿园周边环境管理条例».Extra6
