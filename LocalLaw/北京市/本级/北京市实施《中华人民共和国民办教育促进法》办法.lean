import Std

/-
《北京市实施《中华人民共和国民办教育促进法》办法》 · 2006年11月3日通过
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
-/

namespace LocalLaw.«北京市».«北京市实施《中华人民共和国民办教育促进法》办法»

/- 原文
第二十条　实施学历教育的民办学校应当建立学籍管理制度，并报审批机关备案；实施非学历教育的民办学校应当建立学生注册登记制度，建立学业成绩档案。
-/

-- 按民办学校所实施的教育类型，核对该类型的义务。
@[reducible]
def «学生管理程序» («学历教育» «有学籍制度» «已向审批机关备案» «有注册制度» «有成绩档案» : Bool) : Prop :=
  if «学历教育» then «有学籍制度» = true ∧ «已向审批机关备案» = true
  else «有注册制度» = true ∧ «有成绩档案» = true

theorem «学籍管理制度须报审批机关备案» («备案» «注册» «成绩» : Bool) :
    «学生管理程序» true true «备案» «注册» «成绩» ↔ «备案» = true := by
  simp [«学生管理程序»]

example : «学生管理程序» true true true false false := by decide
example : ¬ «学生管理程序» true true false true true := by decide
example : «学生管理程序» false false false true true := by decide
example : ¬ «学生管理程序» false false false true false := by decide

/- 原文
第二十八条　民办学校变更学校地址或者在审批机关批准的区域外增设教学地点的，应当重新办理审批、登记手续。民办学校在审批机关批准的区域内增设教学地点的，应当报审批机关备案，未备案的，由审批机关责令限期改正。
-/

-- 每次核对一项地址变更或教学地点增设。这里只建模学校办理手续的义务。
inductive «地点事项» where
  | «变更地址»
  | «区域外增设»
  | «区域内增设»

@[reducible]
def «地点手续完成» («事项» : «地点事项») («已重新审批» «已重新登记» «已向审批机关备案» : Bool) : Prop :=
  match «事项» with
  | .«变更地址» | .«区域外增设» => «已重新审批» = true ∧ «已重新登记» = true
  | .«区域内增设» => «已向审批机关备案» = true

theorem «区域外增设须重新审批和登记» («审批» «登记» «备案» : Bool) :
    «地点手续完成» .«区域外增设» «审批» «登记» «备案» ↔ «审批» = true ∧ «登记» = true := by
  rfl

example : «地点手续完成» .«变更地址» true true false := by decide
example : «地点手续完成» .«区域内增设» false false true := by decide
example : ¬ «地点手续完成» .«区域外增设» true false true := by decide
example : ¬ «地点手续完成» .«区域内增设» true true false := by decide

end LocalLaw.«北京市».«北京市实施《中华人民共和国民办教育促进法》办法»
