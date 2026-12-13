import Std

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
西宁市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-04-02
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市人民代表大会及其常务委员会立法程序规定»

/- 原文
第四十条　地方性法规的修改和废止程序，适用第三章、第四章的有关规定。
-/

/- 全文。地方性法规修改和废止程序适用第三、四章的有关规定。 -/
def amendmentProcedureApplies40 (localRegulation amendment repeal relevantChapterThreeAndFour : Bool) : Bool := localRegulation && (amendment || repeal) && relevantChapterThreeAndFour
theorem amendmentProcedureApplies40Positive : amendmentProcedureApplies40 true true false true = true := rfl
example : amendmentProcedureApplies40 true true false true = true := rfl
example : amendmentProcedureApplies40 true false false true = false := rfl

end LocalLaw.«青海省».«西宁市».«西宁市人民代表大会及其常务委员会立法程序规定»
