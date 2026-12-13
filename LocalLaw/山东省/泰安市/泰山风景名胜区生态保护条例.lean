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
