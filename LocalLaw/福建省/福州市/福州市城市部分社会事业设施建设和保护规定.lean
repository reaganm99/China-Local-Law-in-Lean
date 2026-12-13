import Std

/- 《福州市城市部分社会事业设施建设和保护规定》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128637403227d
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
-/

namespace LocalLaw.«福建省».«福州市».«福州市城市部分社会事业设施建设和保护规定»

/- 原文
第十四条　 本规定由福州市人民政府负责应用解释
-/

/- 全文。福州市人民政府负责本规定的应用解释。 -/
def cityApplicationInterpretation14 (fuzhouMunicipalGovernment appliesThisRegulation applicationInterpretation : Bool) : Bool := fuzhouMunicipalGovernment && appliesThisRegulation && applicationInterpretation
theorem cityApplicationInterpretation14Positive : cityApplicationInterpretation14 true true true = true := rfl
example : cityApplicationInterpretation14 true true true = true := rfl
example : cityApplicationInterpretation14 false true true = false := rfl

end LocalLaw.«福建省».«福州市».«福州市城市部分社会事业设施建设和保护规定»
