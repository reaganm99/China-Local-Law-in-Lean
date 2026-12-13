import Std

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法»

/- 原文
第十五条　下列情形，应当以规范汉字为基本用字，根据需要，可以同时使用当地通用的少数民族文字：
（一）报纸、期刊、图书、音像制品等出版物用字；
（二）影视屏幕、电子屏幕、舞台字幕用字；
（三）公共场所的设施用字；
（四）信息处理和信息技术产品用字；
（五）招牌、广告用字；
（六）企业事业组织名称；
（七）产品的包装和说明用字；
（八）其他面向社会公众的标识性用字。
-/

/- 列举场景中的规范汉字与少数民族文字。列举场景应当以规范汉字为基本用字，有需要时可同时使用当地通用的少数民族文字。 -/
def additionalScriptAllowed
    (listedContext standardBase needed locallyUsed : Bool) : Bool :=
  listedContext && standardBase && needed && locallyUsed

theorem additionalScriptRequiresNeedLocalUseAndStandardBase
    (listedContext standardBase needed locallyUsed : Bool)
    (h : additionalScriptAllowed listedContext standardBase needed locallyUsed = true) :
    standardBase = true ∧ needed = true ∧ locallyUsed = true := by
  cases listedContext <;> cases standardBase <;> cases needed <;> cases locallyUsed <;>
    simp_all [additionalScriptAllowed]

example : additionalScriptAllowed true true true true = true := by decide
example : additionalScriptAllowed true true false true = false := by decide
example : additionalScriptAllowed true false true true = false := by decide

/- 原文
第十八条　依照本办法规定以普通话为基本用语的，遇有下列情形，可以使用方言也可以使用当地通用的少数民族语言：
（一）国家机关的工作人员执行公务时需要使用的；
（二）经国家或者自治区广播电视主管部门批准的播音用语；
（三）戏曲、影视等艺术形式中需要使用的；
（四）出版、教学、研究中需要使用的。
-/

/- 普通话基本用语情形下的例外。基本用语为普通话时，公务需要、获国家或自治区广播电视主管部门批准的播音、艺术需要、出版教学研究需要均可触发例外。 -/
def spokenLanguageException
    (mandarinBase officialNeed nationalBroadcastApproval regionalBroadcastApproval
      artisticNeed publicationTeachingResearchNeed : Bool) : Bool :=
  mandarinBase && (officialNeed || nationalBroadcastApproval || regionalBroadcastApproval ||
    artisticNeed || publicationTeachingResearchNeed)

theorem regionalBroadcastApprovalSuffices
    (officialNeed nationalBroadcastApproval artisticNeed publicationTeachingResearchNeed : Bool) :
    spokenLanguageException true officialNeed nationalBroadcastApproval true artisticNeed
      publicationTeachingResearchNeed = true := by
  cases officialNeed <;> cases nationalBroadcastApproval <;> rfl

example : spokenLanguageException true false false true false false = true := by decide
example : spokenLanguageException true false false false false false = false := by decide
example : spokenLanguageException false false true false false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法»
