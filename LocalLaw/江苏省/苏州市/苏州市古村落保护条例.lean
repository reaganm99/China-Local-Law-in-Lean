import Std

/- 《苏州市古村落保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2013-12-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市古村落保护条例»

/- 原文
第十条　对符合本条例第三条第二款规定条件的村落，镇人民政府未申报的，市规划部门应当提出申报建议；市规划部门提出申报建议后，镇人民政府仍不申报的，市规划部门会同文化、建设部门直接组织专家评估论证后，报市人民政府批准并公布为苏州市古村落。
-/

/- 符合认定条件且镇政府未申报的村落。市规划部门应提出申报建议，建议后仍不申报则转入会同有关部门组织专家评估的程序 -/
def suggestionRequired (eligible initiallyFiled : Bool) : Bool :=
  eligible && !initiallyFiled

def evaluationRequired (eligible initiallyFiled suggested laterFiled : Bool) : Bool :=
  suggestionRequired eligible initiallyFiled && suggested && !laterFiled

theorem jointEvaluationRequired :
    evaluationRequired true false true false = true := by decide

example : evaluationRequired true false true true = false := by decide
example : evaluationRequired true false false false = false := by decide

/- 原文
第十七条　经规划等有关部门批准，在古村落风貌协调区内新建、翻建、改建、扩建房屋的，其色调、体量、高度、形式等应当符合整体风貌要求，并保证古村落重点保护区轮廓线和主要视线走廊不受影响。
-/

/- 经批准在古村落风貌协调区施工的房屋。整体风貌应当符合要求，且重点保护区轮廓线和主要视线走廊均不得受影响 -/
def appearanceRequirementsMet
    (overallStylePreserved silhouettePreserved corridorsPreserved : Bool) : Bool :=
  overallStylePreserved && silhouettePreserved && corridorsPreserved

theorem obstructedCorridorFails :
    appearanceRequirementsMet true true false = false := by decide

example : appearanceRequirementsMet true true true = true := by decide
example : appearanceRequirementsMet true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市古村落保护条例»
