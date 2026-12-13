import Std

/- 《衡阳市违法建设防控与查处条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2021-02-18，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市违法建设防控与查处条例»

/- 原文
第三条　本条例所称违法建设，是指违反城乡规划法律法规进行建设的情形，包括：
（一）未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的；
（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证规定进行建设的；
（三）未经批准进行临时建设或者未按照批准内容进行临时建设的；
（四）临时建（构）筑物超过批准期限未拆除的；
（五）其他违反城乡规划法律法规进行建设的。
-/

/- 违法建设认定。缺少或违反适用规划许可、未经批准或违反批准内容临时建设、临时建构筑物逾期未拆以及其他规划违法均属于违法建设。 -/
def isUnlawfulConstruction (planningPermitViolation temporaryApprovalViolation overdueUndemolished otherViolation : Bool) : Bool :=
  planningPermitViolation || temporaryApprovalViolation || overdueUndemolished || otherViolation

theorem isUnlawfulConstruction_positive : isUnlawfulConstruction false false true false = true := by decide

example : isUnlawfulConstruction false false true false = true := by decide

example : isUnlawfulConstruction false false false false = false := by decide

/- 原文
第五条　市、县（市）、南岳区人民政府自然资源部门是本行政区域内违法建设防控与查处工作的行政主管部门，负责国有土地上和城市、县城、镇区、集镇集体土地上违法建设的防控与查处，负责乡、村庄规划区域内集体土地上乡镇企业、乡村公共设施和公益事业违法建设的防控与查处。
根据《湖南省城市综合管理条例》的规定，经市、县（市、区）人民政府确定应当由综合行政执法部门执法的，从其规定。
本条前两款所列负责违法建设查处工作的行政部门，统称为查处部门。
-/

/- 执法部门确定。政府确定由综合行政执法部门执法时依该确定办理。 -/
def usesComprehensiveEnforcement (governmentAssigned legalBasis : Bool) : Bool :=
  governmentAssigned && legalBasis

theorem usesComprehensiveEnforcement_positive : usesComprehensiveEnforcement true true = true := by decide

example : usesComprehensiveEnforcement true true = true := by decide

example : usesComprehensiveEnforcement false true = false := by decide

/- 原文
第七条　市、县（市、区）人民政府相关行政主管部门应当依法履行违法建设防控与查处联动职责：
（一）自然资源部门依法审查规划设计方案，依法核发建设工程规划许可证，严格建设工程放线核验和规划条件核实，对违法建（构）筑物和设施，不得办理不动产登记；
（二）住房和城乡建设部门对未取得建设工程规划许可证的建设项目，不得核发施工许可证，不得办理预售许可证、竣工验收备案；
（三）市场监管、公安、应急、民政、人民防空、教育、文化旅游、卫生健康、生态环境等部门，对使用违法建（构）筑物和设施作为生产经营场所的，不得核发有关证照；
（四）公安机关依法协助违法建设防控与查处工作，必要时依法进行交通管制、现场管制，对以暴力、威胁或者其他方法阻碍执法的，依法予以处置；
（五）其他相关部门应当按照各自职责和指导协调机构的要求，依法配合联合执法。
-/

/- 住建部门许可限制。建设项目未取得建设工程规划许可证时，禁止核发施工许可证。 -/
def constructionPermitBarred (hasPlanningPermit : Bool) : Bool :=
  !hasPlanningPermit

theorem constructionPermitBarred_positive : constructionPermitBarred false = true := by decide

example : constructionPermitBarred false = true := by decide

example : constructionPermitBarred true = false := by decide

/- 原文
第十五条　违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：
（一）已取得建设工程规划许可证或者乡村建设规划许可证，但未按照规划许可证的规定进行建设，在限期内采取改正措施能够符合规划许可证要求的；\
（二）未取得建设工程规划许可证或者乡村建设规划许可证即开工建设，但已取得自然资源部门的建设工程设计方案审查文件，且建设内容符合或者采取改正措施后能够符合审查文件要求的；
（三）其他尚可采取改正措施消除对规划实施影响的。
-/

/- 许可偏差可改正情形。已获规划许可但未按许可建设，且能在限期内改正至符合许可时，属于可以消除规划影响的情形。 -/
def canCorrectPermitDeviation (hasPermit deviates canConformInTime : Bool) : Bool :=
  hasPermit && deviates && canConformInTime

theorem canCorrectPermitDeviation_positive : canCorrectPermitDeviation true true true = true := by decide

example : canCorrectPermitDeviation true true true = true := by decide

example : canCorrectPermitDeviation true true false = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市违法建设防控与查处条例»
