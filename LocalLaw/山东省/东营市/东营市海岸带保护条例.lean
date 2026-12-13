import Std

/- 《东营市海岸带保护条例》
东营市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
-/

namespace LocalLaw.«山东省».«东营市».«东营市海岸带保护条例»

/- 原文
第二十条　海岸带一般保护区内新建化工项目，除应当按照国家和省有关规定进入化工园区外，还应当根据海岸带保护要求合理设计安全生产流程，严格执行灾害防御措施和污染排放控制标准的规定。
-/

/- 一般保护区内新建化工项目的入园要求。同时位于海岸带一般保护区且属于新建化工项目的，依国家和省有关规定进入化工园区。本模型只核查入园要求 -/
def passesParkCheck (inGeneralProtectionZone newChemicalProject inParkAsRequired : Bool) : Bool :=
  !(inGeneralProtectionZone && newChemicalProject) || inParkAsRequired

theorem failsParkCheckWhenRequired :
    passesParkCheck true true false = false := by decide

example : passesParkCheck true true true = true := by decide
example : passesParkCheck false true false = true := by decide
example : passesParkCheck true false false = true := by decide
example : passesParkCheck true true false = false := by decide

end LocalLaw.«山东省».«东营市».«东营市海岸带保护条例»
