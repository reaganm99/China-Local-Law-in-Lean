import Std

/- 《抚顺市政务数据资源共享开放条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2022-12-07，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市政务数据资源共享开放条例»

/- 原文
第二十二条　政务部门通过共享平台获取的文书类、证照类、合同类政务数据资源，与纸质文书具有同等效力，可以作为行政管理和公共服务的依据。
政务部门办理公民、法人和其他组织的政府服务事项，应当充分利用共享信息。凡是能够通过共享平台获取政务数据资源的，除法律、法规另有规定外，不得要求重复提交。
-/

/- 第二十二条第二款禁止重复提交。政务部门办理政府服务事项，能够通过共享平台获取政务数据资源且法律、法规没有另行规定的，不得要求重复提交 -/
def duplicateSubmissionForbidden
    (governmentService platformAccessible legalException : Bool) : Bool :=
  governmentService && platformAccessible && !legalException

theorem duplicateSubmissionBanIff
    (governmentService platformAccessible legalException : Bool) :
    duplicateSubmissionForbidden governmentService platformAccessible legalException = true ↔
      (governmentService = true ∧ platformAccessible = true) ∧ legalException = false := by
  cases legalException <;> simp [duplicateSubmissionForbidden]

example : duplicateSubmissionForbidden true true false = true := by decide
example : duplicateSubmissionForbidden true true true = false := by decide
example : duplicateSubmissionForbidden true false false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市政务数据资源共享开放条例»
