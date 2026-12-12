import Std

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市良渚古城遗址世界文化遗产保护管理条例»

/- 原文
第二条　本条例适用于列入《世界遗产名录》的良渚古城遗址世界文化遗产以及全国重点文物保护单位良渚遗址和鲤鱼山—老虎岭水坝遗址（以下统称良渚古城遗址）的保护、管理、利用和研究、阐释。
-/

/- 条例适用对象与活动。适用范围同时取决于对象是否为列明遗产或遗址，以及活动是否为列明用途 -/
inductive HeritageSite where
  | worldHeritage | liangzhuRuins | damRuins | other

inductive HeritageActivity where
  | protection | management | utilization | research | interpretation | other

def heritageScope (site : HeritageSite) (activity : HeritageActivity) : Bool :=
  match site, activity with
  | .other, _ | _, .other => false
  | _, _ => true

theorem heritageScope_iff (site : HeritageSite) (activity : HeritageActivity) :
    heritageScope site activity = true ↔
      site ≠ .other ∧ activity ≠ .other := by
  cases site <;> cases activity <;> simp [heritageScope]

example : heritageScope .damRuins .research = true := by decide
example : heritageScope .liangzhuRuins .other = false := by decide

/- 原文
第十七条　在遗产区、缓冲区以及保护范围、建设控制地带内进行建设工程或者爆破、钻探、挖掘等作业，依法需要审批的，建设单位应当同时提交工程设计方案、考古勘探报告和遗产（文物）影响评估等材料，在征求良渚古城遗址保护管理机构意见后，由良渚古城遗址保护管理机构报省文物行政部门，同时抄送市文物行政部门，按照国家有关规定履行报批程序。
遗产区内占地面积超过三千平方米的建设项目，由市人民政府提请市人民代表大会常务委员会审议决定。
-/

/- 第二款建设项目审议门槛。遗产区内占地超过三千平方米的建设项目由市政府提请市人大常委会审议决定，占地面积以有理数表示，可检验非整数面积 -/
def reviewRequired (inHeritageZone constructionProject : Bool) (area : Rat) : Bool :=
  inHeritageZone && constructionProject && decide (3000 < area)

theorem reviewRequired_iff (z p : Bool) (area : Rat) :
    reviewRequired z p area = true ↔ z = true ∧ p = true ∧ 3000 < area := by
  simp [reviewRequired, and_assoc]

example : reviewRequired true true (6001 / 2) = true := by decide +kernel
example : reviewRequired true true 3000 = false := by decide
example : reviewRequired false true 4000 = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市良渚古城遗址世界文化遗产保护管理条例»
