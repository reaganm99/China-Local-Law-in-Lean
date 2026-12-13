import Std

/- 《辽宁省大数据发展条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-05-31，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省大数据发展条例»

/- 原文
第十八条　公共数据以共享为原则，不共享为例外。有条件共享和不予共享的，应当依据法律、法规或者符合国家有关规定。
通过共享获得的公共数据，应当用于履行公共管理职责或者提供公共服务，不得用于其他目的。
-/

/- 公共数据共享方式与用途。有条件共享或不予共享须有法律、法规依据或符合国家有关规定，通过共享获得的公共数据仅用于履行公共管理职责或提供公共服务 -/
inductive SharingMode where
  | ordinary | conditional | withheld

inductive SharedUse where
  | publicAdministration | publicService | other

def sharingBasisSatisfied (mode : SharingMode) (law regulation nationalRule : Bool) : Bool :=
  match mode with
  | .ordinary => true
  | .conditional | .withheld => law || regulation || nationalRule

def sharedUseAllowed (purpose : SharedUse) : Bool :=
  match purpose with
  | .publicAdministration | .publicService => true
  | .other => false

theorem service_purpose_does_not_supply_restriction_basis :
    sharedUseAllowed .publicService = true ∧
    sharingBasisSatisfied .conditional false false false = false := ⟨rfl, rfl⟩

example : sharingBasisSatisfied .withheld false false true = true := rfl
example : sharedUseAllowed .other = false := rfl

/- 原文
第五十三条　本条例中下列用语的含义：
（一）本条例所称数据，是指任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据；
（二）本条例所称大数据，是指以容量大、类型多、存取速度快、应用价值高为主要特征的数据集合，以及对数据进行收集、存储和关联分析，发现新知识、创造新价值、提升新能力的新一代信息技术和服务业态；
（三）本条例所称公共数据，是指公共管理和服务机构在依法履行职责和提供公共服务过程中获取的数据资源，以及法律、法规规定纳入公共数据管理的其他数据资源。
-/

/- 第三项的公共数据定义。公共管理和服务机构在依法履行职责或提供公共服务过程中取得的数据资源，以及法律、法规规定纳入公共数据管理的其他数据资源属于公共数据 -/
def publicData (institution lawfulDuties publicService includedByLaw : Bool) : Bool :=
  (institution && (lawfulDuties || publicService)) || includedByLaw

theorem statutory_inclusion_is_independent (lawfulDuties publicService : Bool) :
    publicData false lawfulDuties publicService true = true := rfl

example : publicData true false true false = true := rfl
example : publicData false true true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省大数据发展条例»
