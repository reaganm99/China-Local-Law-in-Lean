import Std

/- 《江苏省预防未成年人犯罪条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-07-31，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省预防未成年人犯罪条例»

/- 原文
第二十七条　对有严重不良行为的未成年人，父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育部门提出申请，经专门教育指导委员会评估同意，由教育部门决定送入专门学校接受专门教育。
-/

/- 专门教育申请与审查。有严重不良行为且无力管教或管教无效时，监护人或所在学校可以申请；教育部门送入专门学校须经委员会评估同意。 -/
def article27MayApply (serious unable ineffective : Bool) : Bool :=
  serious && (unable || ineffective)

def article27MayOrderPlacement (serious unable ineffective application approved : Bool) : Bool :=
  article27MayApply serious unable ineffective && application && approved

theorem article27_noPlacementWithoutApproval (serious unable ineffective application : Bool) :
    article27MayOrderPlacement serious unable ineffective application false = false := by
  simp [article27MayOrderPlacement]

example : article27MayOrderPlacement true false true true true = true := by decide
example : article27MayOrderPlacement true true false false true = false := by decide

/- 原文
第三十六条　对刑满释放的未成年人，未成年犯管教所应当提前通知其父母或者其他监护人按时将其接回，并协助落实安置帮教措施或者其他后续措施；没有父母或者其他监护人、无法查明其父母或者其他监护人的，原执行机关应当提前通知未成年人原户籍所在地或者居住地的司法行政部门组织相关人员按时将其接回，所在地人民政府和有关部门、居（村）民委员会应当对其妥善安置。
-/

/- 未成年人刑满释放接回通知。刑满释放时通常提前通知父母或其他监护人；没有该亲属或监护人，或者无法查明的，提前通知相应司法行政部门。 -/
inductive Article36NoticeRecipient where
  | guardian | judicialAdministration
  deriving DecidableEq

def article36NoticeRecipient (released guardianExists guardianIdentifiable : Bool) :
    Option Article36NoticeRecipient :=
  if released then
    if guardianExists && guardianIdentifiable then some .guardian
    else some .judicialAdministration
  else none

theorem article36_unidentifiedGuardianNotice (guardianExists : Bool) :
    article36NoticeRecipient true guardianExists false = some .judicialAdministration := by
  simp [article36NoticeRecipient]

example : article36NoticeRecipient true true true = some .guardian := by decide
example : article36NoticeRecipient true false false = some .judicialAdministration := by decide
example : article36NoticeRecipient false false false = none := by decide

end LocalLaw.«江苏省».«本级».«江苏省预防未成年人犯罪条例»
