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


/- 《抚顺市政务数据资源共享开放条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2022-12-07，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市政务数据资源共享开放条例».Extra8

/- 原文
第八条　政务部门非涉密的政务信息系统应当通过本市电子政务外网承载，本部门已经建立的专网承载的非涉密政务信息系统应当迁移到本市电子政务外网。
-/

/- 承载与迁移对象。政务部门非涉密政务系统应由市电子政务外网承载，原专网承载者需要迁移。 -/
def governmentSystemMigration8 (governmentDepartment nonClassified alreadyDedicatedNetwork : Bool) : Bool := governmentDepartment && nonClassified && alreadyDedicatedNetwork
theorem governmentSystemMigration8Positive : governmentSystemMigration8 true true true = true := rfl
example : governmentSystemMigration8 true true true = true := rfl
example : governmentSystemMigration8 true false true = false := rfl
def municipalNetworkRequired8 (governmentDepartment nonClassified : Bool) : Bool :=
  governmentDepartment && nonClassified
example : municipalNetworkRequired8 true true = true := rfl
example : municipalNetworkRequired8 true false = false := rfl

/- 原文
第二十三条　政务数据资源开放应当遵守《中华人民共和国保守国家秘密法》《中华人民共和国网络安全法》《中华人民共和国个人信息保护法》《中华人民共和国政府信息公开条例》等有关规定，按照开放类型分为无条件开放、有条件开放和不予开放三种类型。
-/

/- 三类开放的行政适用条件。依据相关规定区分无条件、有条件及不予开放。开放仍须遵守有关规定。 -/
inductive GovernmentDataClass23 where
  | unconditional | conditional | closed
def releasePermitted23 (category : GovernmentDataClass23) (legal requirementsMet : Bool) : Bool :=
  legal && (match category with
  | .unconditional => true
  | .conditional => requirementsMet
  | .closed => false)
theorem conditionalDataRelease23 : releasePermitted23 .conditional true true = true := rfl
example : releasePermitted23 .unconditional true false = true := rfl
example : releasePermitted23 .conditional true false = false := rfl
example : releasePermitted23 .closed true true = false := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市政务数据资源共享开放条例».Extra8
