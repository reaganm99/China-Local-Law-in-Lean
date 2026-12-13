import Std

/- 《定西市岷县当归产业保护发展条例》
定西市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
-/

namespace LocalLaw.«甘肃省».«定西市».«定西市岷县当归产业保护发展条例»

/- 原文
第六条　市人民政府对集中分布的岷县当归野生种质资源进行调查，报请省农业农村部门依法设立岷县当归种质资源保护区。
-/

/- 集中分布的野生种质资源。市政府先调查，再向省农业农村部门报请设立保护区 -/
def protectionRequest (surveyed submitted : Bool) : Bool :=
  surveyed && submitted

theorem report_requires_survey (submitted : Bool) :
    protectionRequest false submitted = false := by rfl

example : protectionRequest true true = true := by decide
example : protectionRequest false true = false := by decide

/- 原文
第十三条　禁止销售使用国家禁用、淘汰的农业投入品，禁止销售使用高毒、剧毒及高残留农药，禁止滥用农药、抗生素、化肥、植物生长调节剂和除草剂。
-/

/- 禁用和淘汰的农业投入品。对国家禁用或者淘汰的农业投入品，销售和使用均属禁止 -/
def inputActionProhibited (banned retired sold used : Bool) : Bool :=
  (banned || retired) && (sold || used)

theorem retired_sale_prohibited (banned used : Bool) :
    inputActionProhibited banned true true used = true := by
  cases banned <;> rfl

example : inputActionProhibited true false false true = true := by decide
example : inputActionProhibited false false true true = false := by decide

end LocalLaw.«甘肃省».«定西市».«定西市岷县当归产业保护发展条例»
