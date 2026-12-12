import Std

/- 《徐州市档案条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市档案条例»

/- 原文
第九条　机关、团体、企业事业单位和其他组织应当按照下列规定管理或者移交档案：
（一）按照国家有关规定，定期向档案馆移交档案；
（二）建立健全电子文件与电子档案的管理制度，加强对电子文件的形成、归档和电子档案的管理；
（三）向综合档案馆移交档案时，按照有关标准与规范将档案、文件目录和其他检索工具、参考资料以及相对应的机读目录、电子文件一并移交。
-/

/- 第三项综合档案馆移交材料。进入综合档案馆移交情形后，整套材料须包括档案、文件目录、其他检索工具、参考资料、相对应的机读目录和电子文件。各字段以符合有关标准与规范的材料为口径。 -/
def transferPackageComplete
    (archives fileCatalog searchTools references machineCatalog electronicFiles : Bool) : Bool :=
  archives && fileCatalog && searchTools && references && machineCatalog && electronicFiles

theorem missingElectronicFilesMeansIncomplete
    (archives fileCatalog searchTools references machineCatalog : Bool) :
    transferPackageComplete archives fileCatalog searchTools references machineCatalog false = false := by
  simp [transferPackageComplete]

example : transferPackageComplete true true true true true true = true := by decide
example : transferPackageComplete true true false true true true = false := by decide

/- 原文
第十六条　地方国家档案馆以及国家机关和具有管理公共事务职能的组织保管的档案，应当依法向社会开放，提供利用。但是应当依法保密或者其他不宜公开的除外。
单位和个人可以优先和无偿利用其向地方国家档案馆移交、捐赠的档案。
-/

/- 第一款档案开放的一般义务及例外。在本款所列主体保管档案的范围内，以依法保密与其他不宜公开作为两个独立例外。 -/
def publicAccessRequired (coveredCustodian legallySecret otherwiseUnsuitable : Bool) : Bool :=
  coveredCustodian && !legallySecret && !otherwiseUnsuitable

theorem otherNonDisclosureExceptionBlocksPublicAccess (coveredCustodian legallySecret : Bool) :
    publicAccessRequired coveredCustodian legallySecret true = false := by
  simp [publicAccessRequired]

example : publicAccessRequired true false false = true := by decide
example : publicAccessRequired true true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市档案条例»
