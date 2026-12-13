import Std

/- 《青岛市城市风貌保护条例》
青岛市人民代表大会常务委员会 · 索引公布日 2014-09-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市城市风貌保护条例»

/- 原文
第二十条　保护青岛"山海相依"的整体自然地理格局，加强对影响城市空间形态和特色的关键区域、景观轴带、生态廊道等的规划控制。
-/

/- 全文。保护山海相依格局并对关键区域轴带廊道实施规划控制。 -/
def coastalCityPlanning20 (naturalMountainSeaPattern keyArea landscapeAxis ecologicalCorridor planningControls : Bool) : Bool := naturalMountainSeaPattern && (keyArea || landscapeAxis || ecologicalCorridor) && planningControls
theorem coastalCityPlanning20Positive : coastalCityPlanning20 true false false true true = true := rfl
example : coastalCityPlanning20 true false false true true = true := rfl
example : coastalCityPlanning20 false false false true true = false := rfl

/- 原文
第三十五条　保护人文风貌的真实性、完整性和延续性，保持其传统格局、历史风貌和空间尺度。
-/

/- 全文。保持人文风貌真实性完整性延续性及传统格局、尺度。 -/
def humanLandscapeRetention35 (authenticity integrity continuity layoutPreserved historicalAppearance spatialScale : Bool) : Bool := authenticity && integrity && continuity && layoutPreserved && historicalAppearance && spatialScale
theorem humanLandscapeRetention35Positive : humanLandscapeRetention35 true true true true true true = true := rfl
example : humanLandscapeRetention35 true true true true true true = true := rfl
example : humanLandscapeRetention35 true true false true true true = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市城市风貌保护条例»
