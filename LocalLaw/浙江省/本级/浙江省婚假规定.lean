import Std

/-
《浙江省婚假规定》 · 2024年9月27日通过并公布，自公布之日起施行
https://www.haishu.gov.cn/art/2024/10/10/art_1229100495_59001611.html
-/

namespace LocalLaw.«浙江省».«婚假»

/- 原文 · 第三条
第三条　依法办理结婚登记的职工，享受婚假十三天。
国家法定休假日、休息日不计入婚假假期。
-/

/- 第三条。假定职工在适用范围内、依法办理了结婚登记，享有完整婚假。
日期类别由实际日历和工作安排提供，休息日未必是周末。输入每天只列一次。 -/
structure Day where
  statutory : Bool
  rest : Bool

def counted (days : List Day) : Nat :=
  (days.filter fun d => !(d.statutory || d.rest)).length

def remaining (days : List Day) : Nat := 13 - counted days

theorem skipDay (d : Day) (ds : List Day) (h : d.statutory = true ∨ d.rest = true) :
    remaining (d :: ds) = remaining ds := by
  rcases h with h | h <;> simp [remaining, counted, h]

example : remaining [⟨true, true⟩, ⟨false, false⟩, ⟨false, true⟩] = 12 := by decide

/- 原文 · 第六条
第六条　职工经与用人单位协商，可以一次性休婚假，也可以分段休婚假。
-/

/- 第六条。假定已协商，两个时段日期互不重复，输入都属于所休婚假。
只计算剩余天数，下限为零。休假是否超额、是否按期以及过渡情形另行审查。 -/
theorem sameBalance (first second : List Day) :
    remaining (first ++ second) = remaining first - counted second := by
  simp only [remaining, counted, List.filter_append, List.length_append]
  omega

example : remaining (List.replicate 8 ⟨false, false⟩ ++ List.replicate 5 ⟨false, false⟩) = 0 := by
  decide

end LocalLaw.«浙江省».«婚假»
