import Std

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
丹东市人民代表大会常务委员会 · 索引公布日 2018-02-28，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东鸭绿江口湿地国家级自然保护区管理条例»

/- 原文
第三条　自然保护区的面积、范围及功能区划，以国务院批准的、由环境保护部下发的《关于发布河北大海陀等28处国家级自然保护区面积、范围及功能区划的通知》（环函[2013]161号）为准。（见附件）
自然保护区总面积八万一千四百三十公顷，分为核心区、缓冲区和实验区三个功能区。
（一）核心区总面积一万六千公顷。核心区有两处，分别为大洋河口核心区和二道沟核心区。大洋河口核心区从鹤大公路以南五百米处起至浅海两米等深线，东界与西界以孤山苇场场界为界；二道沟核心区为东港市长山镇和北井子镇滩涂及浅海海域。
（二）缓冲区总面积两万公顷。位于核心区和实验区之间，内沿围着核心区，外沿连着实验区，北界海防大堤南五百米，南界两米等深线（大鹿岛和獐岛陆地及向海延伸八百米海域除外），东起古沟，西至圆山岛。
（三）实验区总面积四万五千四百三十公顷。为自然保护区内除核心区、缓冲区以外的区域。
-/

/- 第二款及第三项的功能区划。保护区范围内，核心区和缓冲区之外为实验区 -/
def inExperimentalZone (withinReserve inCore inBuffer : Bool) : Bool :=
  withinReserve && !inCore && !inBuffer

theorem experimentalZoneExcludesCoreAndBuffer (withinReserve inCore inBuffer : Bool) :
    inExperimentalZone withinReserve inCore inBuffer = true ↔
      withinReserve = true ∧ inCore = false ∧ inBuffer = false := by
  cases withinReserve <;> cases inCore <;> cases inBuffer <;> decide

example : inExperimentalZone true false false = true := by decide
example : inExperimentalZone true false true = false := by decide
example : inExperimentalZone false false false = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东鸭绿江口湿地国家级自然保护区管理条例»


/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
丹东市人民代表大会常务委员会 · 索引公布日 2018-02-28，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东鸭绿江口湿地国家级自然保护区管理条例».Extra14

/- 原文
第十四条　自然保护区管理机构应当根据自然保护区候鸟保护的需要，制定环境噪声控制标准和禁止使用声响装置区域，设立标志。
-/

/- 保护区管理机构的噪声管理事项。依据候鸟保护需要确定环境噪声控制标准及禁止使用声响装置的区域，并设置标志 -/
def noiseManagementComplete (basedOnProtectionNeeds standardSet
    deviceProhibitionAreaSet signsInstalled : Bool) : Bool :=
  basedOnProtectionNeeds && standardSet && deviceProhibitionAreaSet && signsInstalled

theorem noiseManagementRequiresSigns (needs standard area : Bool) :
    noiseManagementComplete needs standard area false = false := by
  simp [noiseManagementComplete]

example : noiseManagementComplete true true true true = true := by decide
example : noiseManagementComplete true true true false = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东鸭绿江口湿地国家级自然保护区管理条例».Extra14
