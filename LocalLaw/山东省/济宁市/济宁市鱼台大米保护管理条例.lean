import Std

/- 《济宁市鱼台大米保护管理条例》
济宁市人民代表大会常务委员会 · 索引公布日 2026-05-22，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市鱼台大米保护管理条例»

/- 原文
第七条　鼓励和支持鱼台大米生产经营者建设生态种植园，推广使用病虫害绿色防控技术，使用绿色包装，进行绿色、有机认证。
-/

/- 鱼台大米生产经营者及列明事项。生态种植园、绿色包装和绿色或有机认证列为鼓励支持事项 -/
inductive RicePractice where
  | ecologicalGarden | greenPackaging | greenCertification | organicCertification | other
  deriving DecidableEq

def ricePracticeEncouraged (producerOrOperator : Bool) (practice : RicePractice) : Bool :=
  producerOrOperator && decide (practice ≠ .other)

theorem greenPackagingEncouraged : ricePracticeEncouraged true .greenPackaging = true := by decide

example : ricePracticeEncouraged true .organicCertification = true := by decide
example : ricePracticeEncouraged false .ecologicalGarden = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市鱼台大米保护管理条例»
