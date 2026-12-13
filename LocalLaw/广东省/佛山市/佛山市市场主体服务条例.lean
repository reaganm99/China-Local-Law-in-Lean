import Std

/- 《佛山市市场主体服务条例》
佛山市人民代表大会常务委员会 · 索引公布日 2022-06-07，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市市场主体服务条例»

/- 原文
第十四条　自然资源部门应当会同有关部门依法为市场主体提供建设用地使用权及房屋所有权首次登记、转移登记等不动产登记服务，并为市场主体提供不动产登记“线上一网通办”、“线下一窗通办”服务。
自然资源部门应当根据国家和省市不动产登记资料查询的相关规定，按照不动产坐落位置、不动产权属证书号、不动产单元号等索引信息，为市场主体免费提供非住宅类且权利人为法人和非法人组织的登记信息、地籍图信息以及不动产是否存在他项权利、查封等登记信息的查询服务，但涉及国家秘密的除外。
-/

/- 不动产登记资料免费查询范围。面向市场主体，权利人为法人或非法人组织的非住宅类不动产，按规定及索引提供免费查询，涉及国家秘密的除外。 -/
def freeRegistrySearch (marketApplicant nonResidential organizationalHolder secret : Bool) : Bool :=
  marketApplicant && nonResidential && organizationalHolder && !secret
theorem secretRecordExcluded (applicant property holder : Bool) :
    freeRegistrySearch applicant property holder true = false := by simp [freeRegistrySearch]
example : freeRegistrySearch true true true false = true := by rfl
example : freeRegistrySearch true false true false = false := by rfl

end LocalLaw.«广东省».«佛山市».«佛山市市场主体服务条例»
