import Std

/- 《固原市须弥山石窟保护条例》
固原市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市须弥山石窟保护条例»

/- 原文
第十一条　须弥山石窟保护范围内和建设控制地带内，禁止从事下列活动：
（一）爆破、钻探、挖掘等；
（二）采沙、采石、采矿、取土、修坟、开荒、伐木等；
（三）在文物和保护设施、标志、界碑上张贴、涂写、刻划和攀登；
（四）在禁止拍摄区域内进行拍摄活动；
（五）乱倒垃圾，排放废水、废气、废渣和其他污染物；
（六）运输、遗弃或者存放易燃、易爆、有毒和放射性、腐蚀性危险物品；
（七）射击、狩猎、放牧、攀岩、野炊烧烤；
（八）擅自进行测绘文物、建筑物、构筑物；
（九）其他可能影响文物及其建筑物、构筑物安全以及环境风貌的活动。
-/

/- 第（三）、（四）、（五）、（八）项。在保护范围或建设控制地带内，禁止在文物等指定对象上张贴、涂写、刻划和攀登，在禁拍区域拍摄，乱倒垃圾或排放污染物，以及擅自测绘指定对象。 -/
def selectedActivityProhibited
    (inProtectedArea inConstructionControlZone targetsProtectedObject postingMarkingCarvingOrClimbing
      inNoPhotographyArea photographing dumpingGarbage dischargingPollutants
      surveysDesignatedObject authorizedSurvey : Bool) : Bool :=
  (inProtectedArea || inConstructionControlZone) &&
    ((targetsProtectedObject && postingMarkingCarvingOrClimbing) ||
      (inNoPhotographyArea && photographing) || dumpingGarbage || dischargingPollutants ||
      (surveysDesignatedObject && !authorizedSurvey))

theorem selectedProhibitionWithinEitherZone
    (inProtectedArea inConstructionControlZone : Bool)
    (inZone : inProtectedArea = true ∨ inConstructionControlZone = true) :
    selectedActivityProhibited inProtectedArea inConstructionControlZone
      false false false false true false false false = true := by
  rcases inZone with h | h <;> simp [selectedActivityProhibited, h]

example : selectedActivityProhibited false true false false true true false false false false = true := by
  decide

example : selectedActivityProhibited true false false false false false false false true true = false := by
  decide

example : selectedActivityProhibited false false false false false false true false false false = false := by
  decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市须弥山石窟保护条例»
