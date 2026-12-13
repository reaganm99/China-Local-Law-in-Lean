import Std

/- 《长沙市城乡建设档案管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2010-08-10
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城乡建设档案管理条例»

/- 原文
第二十五条　向城市建设档案馆移交、捐赠、寄存城乡建设档案的单位和个人,对其档案享有优先利用权,并可以对档案中不宜向社会开放的部分提出限制利用的意见,城市建设档案馆应当维护其合法利益。
-/

/- 档案提供者的优先利用权。移交、捐赠、寄存城建档案的单位个人对相应档案享有优先利用权 -/
def archivalContributorPriority (transfer donation deposit sentToUrbanConstructionArchive accessOwnContributedArchive : Bool) : Bool :=
  (transfer || donation || deposit) && sentToUrbanConstructionArchive && accessOwnContributedArchive

theorem archivalContributorPriorityBoundary :
    archivalContributorPriority true true true true true = true ∧ archivalContributorPriority true true true true false = false := by decide

example : archivalContributorPriority true true true true true = true := by decide
example : archivalContributorPriority true true true true false = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城乡建设档案管理条例»
