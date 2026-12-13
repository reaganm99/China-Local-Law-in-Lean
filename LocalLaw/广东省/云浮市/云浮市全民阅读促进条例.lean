import Std

/- 《云浮市全民阅读促进条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-01-30，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市全民阅读促进条例»

/- 原文
第三条　全民阅读促进工作坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，贯彻落实习近平文化思想，坚持以人民为中心，坚定文化自信，以社会主义核心价值观为引领，遵循党委领导、政府主导、社会参与、公益普惠、均等便利的原则。
-/

/- 公益普惠和均等便利原则。同时检查公共利益、普惠、均等及便利。 -/
def readingAccess (publicBenefit broadAccess equalAccess convenient : Bool) : Bool :=
  publicBenefit && broadAccess && equalAccess && convenient

theorem readingConvenience (p b e c : Bool)
    (h : readingAccess p b e c = true) : c = true := by
  cases p <;> cases b <;> cases e <;> cases c <;> simp_all [readingAccess]

example : readingAccess true true true true = true := by decide
example : readingAccess true true false true = false := by decide

end LocalLaw.«广东省».«云浮市».«云浮市全民阅读促进条例»
