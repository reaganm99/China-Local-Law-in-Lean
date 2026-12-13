import Std

/- 《崇左市龙峡山保护条例》
崇左市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市龙峡山保护条例»

/- 原文
第十六条　龙峡山保护范围内禁止擅自引进、投放外来物种或者放生野生动物。因生态环境改造、生物防火隔离带建设等确需引入外来物种的，依法报经林业主管部门批准，办理检验检疫等相关手续。
-/

/- 保护范围内确需引入外来物种的手续。将保护范围内确需引入的情形与林业主管部门批准及检验检疫等相关手续相联系。 -/
def satisfiesIntroductionCondition (genuineNeed forestryApproval proceduresCompleted : Bool) : Bool :=
  genuineNeed && forestryApproval && proceduresCompleted

theorem forestryApprovalIsRequired (need completed : Bool) :
    satisfiesIntroductionCondition need false completed = false := by
  simp [satisfiesIntroductionCondition]

example : satisfiesIntroductionCondition true true true = true := by decide
example : satisfiesIntroductionCondition true true false = false := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市龙峡山保护条例»
