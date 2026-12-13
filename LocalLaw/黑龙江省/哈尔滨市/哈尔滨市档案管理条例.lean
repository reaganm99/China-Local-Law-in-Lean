import Std

/- 《哈尔滨市档案管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2018-12-27
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市档案管理条例»

/- 原文
第三条　本条例所称档案，是指过去和现在的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会有保存价值的各种文字、图表、声像等不同形式的历史记录。
-/

/- 历史记录的档案属性。国家机构、社会组织或者个人从事活动直接形成且对国家和社会有保存价值的各种形式的历史记录属于档案。 -/
def qualifiesAsArchive (coveredCreator formedDirectly historical preservationValue : Bool) : Bool :=
  coveredCreator && formedDirectly && historical && preservationValue

theorem indirectRecordExcluded (c h v : Bool) :
    qualifiesAsArchive c false h v = false := by
  simp [qualifiesAsArchive]

example : qualifiesAsArchive true true true true = true := by decide
example : qualifiesAsArchive true true true false = false := by decide

/- 原文
第七条　机关、团体、企业事业单位和其他组织在职务活动中形成的应当归档的材料，由本单位的文书或者业务机构工作人员收集、整理，按照规定时限移交本单位的档案工作机构或者档案工作人员集中管理。
-/

/- 职务活动材料的归档。应归档材料由本单位文书或业务机构工作人员收集整理，并按时限移交本单位档案机构或档案工作人员集中管理。 -/
def meetsFilingProcedure (officialActivity mustArchive properCollector organized
    onTime properRecipient centrallyManaged : Bool) : Bool :=
  !(officialActivity && mustArchive) ||
    (properCollector && organized && onTime && properRecipient && centrallyManaged)

theorem lateTransferFails (collector organized recipient managed : Bool) :
    meetsFilingProcedure true true collector organized false recipient managed = false := by
  simp [meetsFilingProcedure]

example : meetsFilingProcedure true true true true true true true = true := by decide
example : meetsFilingProcedure true true true true true false true = false := by decide

/- 原文
第二十五条　档案工作人员利用职务便利，篡改、损毁、变造和伪造档案，依照有关规定从重处罚。
-/

/- 档案工作人员的从重处罚情形。档案工作人员利用职务便利篡改、损毁、变造或者伪造档案的，依照有关规定从重处罚。 -/
inductive ArchiveMisconduct where
  | tampering | destruction | alteration | forgery | other

def aggravatedArchivePenalty (staff usedOffice : Bool) (conduct : ArchiveMisconduct) : Bool :=
  staff && usedOffice && (match conduct with | .other => false | _ => true)

theorem forgeryUsingOfficeTriggersAggravation :
    aggravatedArchivePenalty true true .forgery = true := rfl

example : aggravatedArchivePenalty true true .destruction = true := by decide
example : aggravatedArchivePenalty true false .tampering = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市档案管理条例»
