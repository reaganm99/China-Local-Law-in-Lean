import Std

/- 《上饶市弋阳腔保护传承条例》
上饶市人民代表大会常务委员会 · 索引公布日 2024-10-11，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市弋阳腔保护传承条例»

/- 原文
第十六条　市、弋阳县人民政府文化主管部门应当组织开展弋阳腔资源普查，做好相关史料、实物的搜集、整理、研究，发掘、抢救濒临失传的剧目、剧本、声腔、曲牌、音乐以及相关技艺。
弋阳县人民政府文化主管部门应当建立弋阳腔数据库和信息共享交流平台，采用文字、录音、录像等形式，对弋阳腔进行真实记录、展示和传播。除依法应当保密的外，弋阳腔档案以及相关数据信息应当公开。
-/

/- 第二款档案和相关数据信息的公开。弋阳腔档案和相关数据应公开，依法应当保密者除外 -/
inductive YiyangRecordKind where
  | archive
  | relatedData
  | other

def yiyangDisclosureRequired (kind : YiyangRecordKind) (legallyConfidential : Bool) : Bool :=
  match kind with
  | .archive | .relatedData => !legallyConfidential
  | .other => false

theorem requiredConfidentialityExceptsArchive :
    yiyangDisclosureRequired .archive true = false := by
  decide

example : yiyangDisclosureRequired .relatedData false = true := by decide
example : yiyangDisclosureRequired .relatedData true = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市弋阳腔保护传承条例»
