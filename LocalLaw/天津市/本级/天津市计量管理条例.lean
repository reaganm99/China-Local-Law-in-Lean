import Std

/- 《天津市计量管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
-/

namespace LocalLaw.«天津市».«本级».«天津市计量管理条例»

/- 原文
第九条　再版、出版古籍和文学作品不适用本条例第八条规定。
-/

/- 第八条的古籍文学作品例外。再版出版古籍及文学作品不适用第八条 -/
def literaryPublishingExemption (reprint publishing classicText literaryWork : Bool) : Bool :=
  (reprint || publishing) && (classicText || literaryWork)

theorem literaryPublishingExemptionBoundary :
    literaryPublishingExemption true true true true = true ∧ literaryPublishingExemption true true false false = false := by decide

example : literaryPublishingExemption true true true true = true := by decide
example : literaryPublishingExemption true true false false = false := by decide

end LocalLaw.«天津市».«本级».«天津市计量管理条例»
