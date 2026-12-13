import Std

/- 《泰山风景名胜区生态保护条例》
泰安市人民代表大会常务委员会 · 索引公布日 2018-01-23，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
-/

namespace LocalLaw.«山东省».«泰安市».«泰山风景名胜区生态保护条例»

/- 原文
第十四条　禁止在泰山景区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；但是，法律、行政法规另有规定的除外。
-/

/- 景区内列举活动及法定例外。在景区内开展本条列举活动时，须判断法律或行政法规是否另有规定。 -/
def listedActivityProhibited
    (inScenicArea listedActivity statuteException regulationException : Bool) : Bool :=
  inScenicArea && listedActivity && !(statuteException || regulationException)

theorem administrativeRegulationException
    (inScenicArea listedActivity statuteException : Bool) :
    listedActivityProhibited inScenicArea listedActivity statuteException true = false := by
  cases inScenicArea <;> cases listedActivity <;> cases statuteException <;> decide

example : listedActivityProhibited true true false false = true := by decide
example : listedActivityProhibited true true true false = false := by decide

/- 原文
第二十二条　未经许可，任何单位和个人不得在泰山景区内建设取水工程或者设施，不得经营泰山水资源。但是，法律、法规另有规定的除外。
-/

/- 取水工程、设施和水资源经营。景区内建设取水工程或设施以及经营泰山水资源，未经许可且无法律、法规另有规定时适用本条禁止规则。 -/
def scenicWaterActivityProhibited
    (inScenicArea buildsProject buildsFacility operates licensed legalException : Bool) : Bool :=
  inScenicArea && (buildsProject || buildsFacility || operates) && !licensed && !legalException

theorem unlicensedWaterBusinessProhibited :
    scenicWaterActivityProhibited true false false true false false = true := by decide

example : scenicWaterActivityProhibited true false true false false false = true := by decide
example : scenicWaterActivityProhibited true true false false true false = false := by decide
example : scenicWaterActivityProhibited true true false false false true = false := by decide

end LocalLaw.«山东省».«泰安市».«泰山风景名胜区生态保护条例»


/- 《泰山风景名胜区生态保护条例》
泰安市人民代表大会常务委员会 · 索引公布日 2018-01-23，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
-/

namespace LocalLaw.«山东省».«泰安市».«泰山风景名胜区生态保护条例».Extra5

/- 原文
第五条　市住房和城乡建设、发展改革、教育、公安、民政、财政、国土资源、规划、交通运输、水利和渔业、农业、文化广电新闻出版、环境保护、民族宗教、林业、旅游、食品药品监管、工商行政管理、城市管理等有关部门按照各自职责，配合做好泰山景区生态保护工作。
-/

/- 市有关部门在各自职责范围内配合泰山景区生态保护。列举的市部门及其他有关部门，按各自职责配合做好景区生态保护工作。 -/
inductive MunicipalDepartment where
  | housingConstruction | developmentReform | education | publicSecurity
  | civilAffairs | finance | landResources | planning | transport
  | waterFisheries | agriculture | cultureMediaPublishing | environmentalProtection
  | ethnicReligiousAffairs | forestry | tourism | foodDrugRegulation
  | industryCommerceAdministration | urbanManagement | other (relevant : Bool)

def isRelevantDepartment : MunicipalDepartment → Bool
  | .other relevant => relevant
  | _ => true

def mustAssistTaishanEcologicalProtection
    (department : MunicipalDepartment) (withinOwnDuties : Bool) : Bool :=
  isRelevantDepartment department && withinOwnDuties

theorem listed_department_cooperates_iff_within_duties
    (department : MunicipalDepartment) (withinOwnDuties : Bool)
    (listed : isRelevantDepartment department = true) :
    mustAssistTaishanEcologicalProtection department withinOwnDuties = true ↔
      withinOwnDuties = true := by
  simp [mustAssistTaishanEcologicalProtection, listed]

example : mustAssistTaishanEcologicalProtection .forestry true = true := by decide
example : mustAssistTaishanEcologicalProtection .forestry false = false := by decide
example : mustAssistTaishanEcologicalProtection (.other false) true = false := by decide

end LocalLaw.«山东省».«泰安市».«泰山风景名胜区生态保护条例».Extra5
