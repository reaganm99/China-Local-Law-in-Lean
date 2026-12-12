import Std

/- 《宁夏回族自治区档案条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区档案条例»

/- 原文
第二十八条　档案馆应当明确档案利用的条件、方式、范围和程序等，在档案利用接待场所和官方网站公布相关信息，强化服务功能，创新服务形式，多途径、多渠道、全方位推进档案利用服务线上线下融合。
档案馆提供社会利用的档案，应当逐步实现以复制件代替原件。数字、微缩以及其他复制形式的档案复制件，载有档案保管单位签章标识的，具有与原件同等的效力。
-/

/- 第二款档案复制件效力。具有档案保管单位签章标识的复制件，与原件具有同等效力。 -/
def hasOriginalForce (archiveCopy custodianSeal : Bool) : Bool :=
  archiveCopy && custodianSeal

theorem archiveCopyWithCustodianSealQualifies :
    hasOriginalForce true true = true := by decide

example : hasOriginalForce true false = false := by decide
example : hasOriginalForce false true = false := by decide

/- 原文
第三十一条　单位和个人持有身份证、护照、介绍信等合法证明，可以利用已经开放的档案。
档案馆不按规定开放利用档案的，单位和个人可以向档案主管部门投诉，接到投诉的档案主管部门应当依法开展调查处理，及时将处理结果告知投诉人。
-/

/- 第一款已开放档案利用。单位和个人持有合法证明时，可以利用已经开放的档案。 -/
def mayUseOpenArchive (hasLawfulProof archiveOpen : Bool) : Bool :=
  hasLawfulProof && archiveOpen

theorem closedArchiveFailsOpenAccessRule (hasLawfulProof : Bool) :
    mayUseOpenArchive hasLawfulProof false = false := by
  cases hasLawfulProof <;> decide

example : mayUseOpenArchive true true = true := by decide
example : mayUseOpenArchive false true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区档案条例»
