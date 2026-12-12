import Std

/-
《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》 · 1994年1月14日通过，2005年10月20日修正
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
-/

namespace LocalLaw.«北京市».«归侨侨眷权益保护»

/- 原文
第十六条
国家机关、社会团体和国有企业、事业单位招用职工时，在同等条件下，应当优先录用归侨学生、归侨子女和华侨在国内的子女。

归侨学生、归侨子女和华侨在国内的子女组织起来就业和自谋职业的，有关部门应当给予扶持。
-/

-- 仅建模第一款的招用职工情形，单位和人员的身份由调用方核实。
@[reducible]
def priorityRequired (coveredEmployer equalQualifications returnedOverseasStudent
    childOfReturnee childInChinaOfOverseasChinese : Bool) : Prop :=
  coveredEmployer = true ∧ equalQualifications = true ∧
    (returnedOverseasStudent = true ∨ childOfReturnee = true ∨
      childInChinaOfOverseasChinese = true)

theorem equalQualificationsTriggerPriority (student child childInChina : Bool) :
    priorityRequired true true student child childInChina ↔
      student = true ∨ child = true ∨ childInChina = true := by
  simp [priorityRequired]

example : priorityRequired true true false false true := by decide
example : ¬ priorityRequired true false false false true := by decide
example : ¬ priorityRequired false true true false false := by decide
example : ¬ priorityRequired true true false false false := by decide

end LocalLaw.«北京市».«归侨侨眷权益保护»
