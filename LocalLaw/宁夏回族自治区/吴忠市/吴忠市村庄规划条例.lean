import Std

/- 《吴忠市村庄规划条例》
吴忠市人民代表大会常务委员会 · 索引公布日 2020-12-04，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市村庄规划条例»

/- 原文
第十七条　村庄规划文本包括背景、总则、目标、内容、实施、保障等内容，并附相关图表、数据库等资料。
-/

/- 村庄规划文本的主要内容和附随资料。文本应具备背景、总则、目标、内容、实施、保障，并附相关资料。 -/
def villagePlanComplete (background generalRules targets contents implementation safeguards attachments : Bool) : Bool := background && generalRules && targets && contents && implementation && safeguards && attachments
theorem villagePlanComplete_holds : villagePlanComplete true true true true true true true := by decide
example : villagePlanComplete true true true true true true true := by decide
example : ¬ (villagePlanComplete true true true true true true false) := by decide

/- 原文
第二十四条　村庄规划期限与上位规划保持一致。
-/

/- 村庄规划期限和上位规划期限。以两个自然数端点表示期限，起止端点均应一致。 -/
def villageTermAligned (start finish superiorStart superiorFinish : Nat) : Bool := (start == superiorStart) && (finish == superiorFinish)
theorem villageTermAligned_holds : villageTermAligned 1 5 1 5 := by decide
example : villageTermAligned 1 5 1 5 := by decide
example : ¬ (villageTermAligned 1 5 1 6) := by decide

/- 原文
第四十六条　乡村建设规划许可证内容包括地块位置、用地范围、用地性质、建筑面积、建筑高度和建筑风格、外观形象、色彩要求等。
-/

/- 许可证列举的内容。许可证应载明地块位置、用地范围和性质、建筑面积和高度、建筑风格、外观形象和色彩要求。 -/
def permitListedFieldsComplete (location extent use area height style appearance color : Bool) : Bool := location && extent && use && area && height && style && appearance && color
theorem permitListedFieldsComplete_holds : permitListedFieldsComplete true true true true true true true true := by decide
example : permitListedFieldsComplete true true true true true true true true := by decide
example : ¬ (permitListedFieldsComplete true true true true false true true true) := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市村庄规划条例»
