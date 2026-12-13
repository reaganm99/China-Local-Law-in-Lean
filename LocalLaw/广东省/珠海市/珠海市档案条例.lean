import Std

/- 《珠海市档案条例》
珠海市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e0b7ab1f91
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市档案条例»

/- 原文
第十四条　市城建档案馆收集和保管城市建设档案资料，向市档案馆报送档案目录及其电子文件，并向社会提供利用。
-/

/- 市城建档案馆的档案报送。市城建档案馆收集、保管城市建设档案，并向市档案馆报送档案目录及其电子文件，向社会提供利用。 -/
def completesReporting (catalogueSubmitted electronicFilesSubmitted : Bool) : Bool :=
  catalogueSubmitted && electronicFilesSubmitted

def performsArchiveDuties
    (collected preserved catalogueSubmitted electronicFilesSubmitted publicAccess : Bool) : Bool :=
  collected && preserved && completesReporting catalogueSubmitted electronicFilesSubmitted &&
    publicAccess

theorem catalogueAloneInsufficient :
    completesReporting true false = false := by decide

example : performsArchiveDuties true true true true true = true := by decide
example : performsArchiveDuties true true true true false = false := by decide

/- 原文
第二十四条　集体企业、私营企业、外商投资企业的档案属于企业所有，受国家法律保护。
-/

/- 企业档案的所有权及法律保护。集体企业、私营企业和外商投资企业的档案归企业所有，受国家法律保护。 -/
inductive EnterpriseKind where
  | collective | privateEnterprise | foreignInvested | other
  deriving DecidableEq

structure ArchiveStatus where
  enterpriseOwned : Bool
  protectedByStateLaw : Bool
  deriving DecidableEq

def statusUnderArticle24 : EnterpriseKind → Option ArchiveStatus
  | .collective | .privateEnterprise | .foreignInvested => some ⟨true, true⟩
  | .other => none

theorem foreignInvestedEnterpriseArchives :
    statusUnderArticle24 .foreignInvested = some ⟨true, true⟩ := by decide

example : statusUnderArticle24 .collective = some ⟨true, true⟩ := by decide
example : statusUnderArticle24 .other = none := by decide

end LocalLaw.«广东省».«珠海市».«珠海市档案条例»
