import Std

/- 《日照市海洋牧场管理条例》
日照市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
-/

namespace LocalLaw.«山东省».«日照市».«日照市海洋牧场管理条例»

/- 原文
第二十七条　在海洋牧场海域实施增殖放流活动，应当对放流苗种进行检验检疫，严格执行水生生物增殖放流相关规定，严防外来有害物种入侵。
-/

/- 海洋牧场海域的增殖放流活动所涉程序义务。在海洋牧场海域开展增殖放流的活动适用检验检疫和执行相关规定的要求。 -/
def meetsReleaseProceduralDuties (inRanchWaters stockEnhancement inspectionAndQuarantine
    followsApplicableRules : Bool) : Bool :=
  !(inRanchWaters && stockEnhancement) || (inspectionAndQuarantine && followsApplicableRules)

theorem procedural_duties_are_cumulative (inspectionAndQuarantine followsApplicableRules : Bool) :
    meetsReleaseProceduralDuties true true inspectionAndQuarantine followsApplicableRules = true ↔
      inspectionAndQuarantine = true ∧ followsApplicableRules = true := by
  cases inspectionAndQuarantine <;> cases followsApplicableRules <;> decide

example : meetsReleaseProceduralDuties true true true true = true := by decide
example : meetsReleaseProceduralDuties true true true false = false := by decide
example : meetsReleaseProceduralDuties true true false true = false := by decide

end LocalLaw.«山东省».«日照市».«日照市海洋牧场管理条例»
