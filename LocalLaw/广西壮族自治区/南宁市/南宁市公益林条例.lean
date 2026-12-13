import Std

/- 《南宁市公益林条例》
南宁市人民代表大会常务委员会 · 索引公布日 2006-02-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市公益林条例»

/- 原文
第十六条　不得征占用公益林进行工程项目建设，但国防、防洪、重点工程建设需要征占用公益林的除外。
-/

/- 工程建设征占用公益林的一般禁令及例外。征占用公益林进行工程项目建设原则上禁止，原文列举的建设需要构成例外 -/
inductive ForestProject
  | ordinary | nationalDefense | floodControl | keyProject

def meetsForestRestriction (occupiesPublicForest : Bool) (project : ForestProject) : Bool :=
  if occupiesPublicForest then
    match project with
    | .ordinary => false
    | _ => true
  else true

theorem ordinaryProjectFailsForestRule :
    meetsForestRestriction true .ordinary = false := rfl

example : meetsForestRestriction true .floodControl = true := rfl
example : meetsForestRestriction false .ordinary = true := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市公益林条例»
