import Std

/- 《日照市日照绿茶保护管理条例》
日照市人民代表大会常务委员会 · 索引公布日 2024-11-25，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
-/

namespace LocalLaw.«山东省».«日照市».«日照市日照绿茶保护管理条例»

/- 原文
第十四条　市、县（区）人民政府农业农村主管部门应当制定茶园病虫害防控方案，监测茶园病虫害发生发展情况，开展茶园病虫害预测预报，实现茶园病虫害精准防控。
-/

/- 茶园病虫害防控职责。市、县区农业农村主管部门应制定方案，监测发生发展情况并开展预测预报。 -/
def a14DutiesMet (plan monitoring forecast : Bool) : Bool :=
  plan && monitoring && forecast

theorem a14_requires_forecasting (plan monitoring : Bool) :
    a14DutiesMet plan monitoring false = false := by
  simp [a14DutiesMet]

example : a14DutiesMet true true true = true := by decide
example : a14DutiesMet false true true = false := by decide

end LocalLaw.«山东省».«日照市».«日照市日照绿茶保护管理条例»
