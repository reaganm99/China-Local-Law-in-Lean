import Std

/- 《宁波市档案工作条例》
宁波市人民代表大会常务委员会 · 索引公布日 2018-08-16，施行日 2018-08-16
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市档案工作条例»

/- 原文
第十四条　市和区县（市）人民政府及其工作部门、直属机构和依法进行行政管理的派出机构制定的行政规范性文件，应当按照规定期限送交同级国家综合档案馆。
-/

/- 行政规范性文件送交档案馆。所列政府机关和机构制定的行政规范性文件须在规定期限内送交同级国家综合档案馆。 -/
def normativeDocumentDepositCompliant
    (coveredIssuer normativeDocument timely sameLevelStateComprehensiveArchive : Bool) : Bool :=
  !(coveredIssuer && normativeDocument) || (timely && sameLevelStateComprehensiveArchive)

theorem coveredDocumentsNeedBothDepositConditions (timely destination : Bool) :
    normativeDocumentDepositCompliant true true timely destination = (timely && destination) := by
  cases timely <;> cases destination <;> decide

example : normativeDocumentDepositCompliant true true true true = true := by decide
example : normativeDocumentDepositCompliant true true true false = false := by decide

/- 原文
第二十四条　集体所有的和个人所有的对国家和社会具有保存价值或者应当保密的档案，档案所有者应当妥善保管。
前款规定的档案，经协商同意，地方国家档案馆可以采取寄存、代保管等形式提供保管服务。
-/

/- 集体和个人所有档案的保管义务。集体或个人所有且具有保存价值或应当保密的档案，由所有者妥善保管。 -/
def archiveSafekeepingRequired
    (collectiveOrIndividualOwner preservationValue mustRemainConfidential : Bool) : Bool :=
  collectiveOrIndividualOwner && (preservationValue || mustRemainConfidential)

theorem coveredPrivateArchivesRequireSafekeeping (value confidential : Bool) :
    archiveSafekeepingRequired true value confidential = (value || confidential) := by
  cases value <;> cases confidential <;> decide

example : archiveSafekeepingRequired true true false = true := by decide
example : archiveSafekeepingRequired true false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市档案工作条例»
