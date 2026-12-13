import Std

/- 《亳州市城市绿化条例》
亳州市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市城市绿化条例»

/- 原文
第二十五条　城市规划区内树木，任何单位和个人不得擅自迁移或砍伐。
城市树木更新，进行迁移或者砍伐的，城市绿化行政主管部门在报经本级人民政府批准前，应当组织专家论证，并公开向社会征求意见。
对人身安全和交通、管线设施安全等构成威胁的，养护管理责任人应当经城市绿化行政主管部门批准后迁移或砍伐。
树木需要迁移但无迁移价值的或者无法迁移、树木发生病虫害无法挽救或者自然枯死，确需砍伐的，应当经城市绿化行政主管部门批准。
经批准砍伐树木的，申请人应当按照伐一补一的原则，按照城市绿化行政主管部门确定的期限、地点和规格补植同种树木，并保证树木成活；确实无法补植的，应当按照城市绿化行政主管部门的要求采取其他补救措施。
-/

/- 城市树木更新报批前的行政程序。因城市树木更新进行迁移或者砍伐的，绿化行政主管部门报本级政府批准前应组织专家论证并公开征求意见 -/
def renewalSubmissionCompliesWithProcedure (expertReviewBeforeSubmission
    publicInputBeforeSubmission : Bool) : Bool :=
  expertReviewBeforeSubmission && publicInputBeforeSubmission

theorem renewalSubmissionRequiresPublicInput (expertReviewBeforeSubmission : Bool) :
    renewalSubmissionCompliesWithProcedure expertReviewBeforeSubmission false = false := by
  cases expertReviewBeforeSubmission <;> rfl

example : renewalSubmissionCompliesWithProcedure true true = true := by decide
example : renewalSubmissionCompliesWithProcedure true false = false := by decide
example : renewalSubmissionCompliesWithProcedure false true = false := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市城市绿化条例»
