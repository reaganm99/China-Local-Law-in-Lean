import Std

/- 《广州市传统风貌建筑保护规定》
广州市人民代表大会常务委员会 · 索引公布日 2023-06-13，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
-/

namespace LocalLaw.«广东省».«广州市».«广州市传统风貌建筑保护规定»

/- 原文
第一条　为了加强传统风貌建筑保护与利用，传承中华优秀历史文化，推动实现老城市新活力、"四个出新出彩"，根据有关法律法规，结合本市实际，制定本规定。
-/

/- 立法目的。识别加强传统风貌建筑保护与利用并传承历史文化的目的。 -/
def statesTraditionalBuildingAims (protectAndUse preserveCulture : Bool) : Bool :=
  protectAndUse && preserveCulture

theorem statesTraditionalBuildingAimsPositiveCase : statesTraditionalBuildingAims true true = true := by decide

example : statesTraditionalBuildingAims true true = true := by decide
example : statesTraditionalBuildingAims false true = false := by decide

end LocalLaw.«广东省».«广州市».«广州市传统风貌建筑保护规定»
