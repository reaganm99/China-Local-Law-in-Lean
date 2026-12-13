import Std

/- 《抚顺市法治宣传教育条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2017-03-31，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市法治宣传教育条例»

/- 原文
第二十条　对不执行本条例或者执行不力的地区、单位、部门，法治宣传教育工作主管部门可以给予批评，责令限期改正。对负有主要责任的人员，法治宣传教育领导机构依据有关规定予以处罚。
-/

/- 第一句的主管部门处置权限。地区、单位或部门不执行本条例或执行不力时，主管部门可以给予批评并责令限期改正 -/
inductive ImplementingBody where
  | region | unit | department

def mayCriticizeAndOrderCorrection (_body : ImplementingBody)
    (competentAuthority nonImplementation inadequateImplementation : Bool) : Bool :=
  competentAuthority && (nonImplementation || inadequateImplementation)

theorem poorImplementationPermitsCorrectiveAction (body : ImplementingBody)
    (competentAuthority nonImplementation inadequateImplementation : Bool)
    (hAuthority : competentAuthority = true)
    (hIssue : nonImplementation = true ∨ inadequateImplementation = true) :
    mayCriticizeAndOrderCorrection body competentAuthority nonImplementation
      inadequateImplementation = true := by
  rcases hIssue with hMissing | hInadequate
  · simp [mayCriticizeAndOrderCorrection, hAuthority, hMissing]
  · simp [mayCriticizeAndOrderCorrection, hAuthority, hInadequate]

example : mayCriticizeAndOrderCorrection .department true false true = true := by decide
example : mayCriticizeAndOrderCorrection .region false true false = false := by decide
example : mayCriticizeAndOrderCorrection .unit true false false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市法治宣传教育条例»
