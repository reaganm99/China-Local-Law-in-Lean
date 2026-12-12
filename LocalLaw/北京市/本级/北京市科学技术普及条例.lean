import Std

/-
《北京市科学技术普及条例》 · 1998年11月5日通过
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
-/

namespace LocalLaw.«北京市».«北京市科学技术普及条例»

/- 原文
第七条　各单位应当组织或者支持本单位人员接受科普教育。
-/

-- 限于单位对本单位人员接受科普教育的义务。
@[reducible]
def «单位履行科普教育义务» («已组织» «已支持» : Bool) : Prop :=
  «已组织» = true ∨ «已支持» = true

theorem «组织或支持任一方式满足义务» («组织» «支持» : Bool) :
    «单位履行科普教育义务» «组织» «支持» ↔ («组织» || «支持») = true := by
  cases «组织» <;> cases «支持» <;> decide

example : «单位履行科普教育义务» true false := by decide
example : «单位履行科普教育义务» false true := by decide
example : ¬ «单位履行科普教育义务» false false := by decide

/- 原文
第十条　乡、镇人民政府应当组织开展辖区内的科普活动。

街道办事处应当支持和协调辖区内的社区科普活动。
-/

-- 各主体均以其辖区内属于本条所述范围的活动为限。
inductive «基层主体» where
  | «乡镇政府»
  | «街道办事处»

@[reducible]
def «基层科普义务履行» («主体» : «基层主体») («已组织» «已支持» «已协调» : Bool) : Prop :=
  match «主体» with
  | .«乡镇政府» => «已组织» = true
  | .«街道办事处» => «已支持» = true ∧ «已协调» = true

theorem «街道应同时支持和协调» («组织» «支持» «协调» : Bool) :
    «基层科普义务履行» .«街道办事处» «组织» «支持» «协调» ↔
      «支持» = true ∧ «协调» = true := by
  rfl

example : «基层科普义务履行» .«乡镇政府» true false false := by decide
example : «基层科普义务履行» .«街道办事处» false true true := by decide
example : ¬ «基层科普义务履行» .«街道办事处» true true false := by decide
example : ¬ «基层科普义务履行» .«乡镇政府» false true true := by decide

end LocalLaw.«北京市».«北京市科学技术普及条例»
