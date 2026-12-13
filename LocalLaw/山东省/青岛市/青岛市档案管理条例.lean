import Std

/- 《青岛市档案管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市档案管理条例»

/- 原文
第二条　本条例所称档案,是指过去和现在的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会有保存价值的各种文字、图表、声像等不同形式的历史记录。
-/

/- 保存价值、直接形成和历史记录。用三个条件判定已由国家机构、社会组织或个人开展相关活动所形成的材料 -/
def archiveRecord (historical direct valuable : Bool) : Bool :=
  historical && direct && valuable

theorem noPreservationValue (historical direct : Bool) :
    archiveRecord historical direct false = false := by
  simp [archiveRecord]

example : archiveRecord true true true = true := by decide
example : archiveRecord true false true = false := by decide

/- 原文
第九条　各级各类档案馆的设置:
(一)市和区(市)应当设置综合档案馆;
(二)市可以设置城建等专门档案馆;
(三)市中级人民法院、市人民检察院、市级有关行业的行政主管部门可以设置部门档案馆;
(四)大中型企业、高等院校等单位,可以设置企业、事业单位档案馆。
-/

/- 综合档案馆设置义务。市和区（市）均应设置综合档案馆，其他档案馆设置许可留在本条原文 -/
inductive ArchiveAuthority where
  | city | district | municipalDepartment

def mustEstablishComprehensive : ArchiveAuthority → Bool
  | .city | .district => true
  | .municipalDepartment => false

theorem districtMustEstablish : mustEstablishComprehensive .district = true := rfl

example : mustEstablishComprehensive .city = true := rfl
example : mustEstablishComprehensive .municipalDepartment = false := rfl

/- 原文
第十三条　对按规定应当立卷归档的文件材料,由文件材料的形成部门收集齐全并立卷,定期交本单位档案机构或档案管理人员统一管理,任何部门和个人不得将其据为己有或拒绝归档。
-/

/- 应立卷材料的统一管理。形成部门须收集齐全并立卷，定期交单位档案机构或管理人员，且不得据为己有或拒绝归档 -/
def filingCompliant (required collected filed transferred appropriated refused : Bool) : Bool :=
  !required || (collected && filed && transferred && !appropriated && !refused)

theorem missingTransferFails (collected filed appropriated refused : Bool) :
    filingCompliant true collected filed false appropriated refused = false := by
  simp [filingCompliant]

example : filingCompliant true true true true false false = true := by decide
example : filingCompliant true true true true true false = false := by decide

/- 原文
第三十六条　单位和个人利用档案馆未开放的档案或者其他部门保存的档案,按有关规定办理。
-/

/- 依有关规定办理的两种情形。对单位或个人申请利用未开放的馆藏档案与其他部门保存的档案，标记该条的转介条件 -/
def referAccessRules (closedArchive heldByOtherDepartment : Bool) : Bool :=
  closedArchive || heldByOtherDepartment

theorem otherDepartmentReferred (closedArchive : Bool) :
    referAccessRules closedArchive true = true := by
  simp [referAccessRules]

example : referAccessRules true false = true := by decide
example : referAccessRules false false = false := by decide

/- 原文
第三十七条　中外合资企业、中外合作企业对中方原有档案的利用,由双方在协议(合同)中约定。
-/

/- 中方原有档案利用约定。中外合资或中外合作企业利用中方原有档案，由双方在协议中约定 -/
inductive EnterpriseForm where
  | jointVenture | cooperativeVenture | other

def determinedByAgreement (form : EnterpriseForm) (originalChineseArchive : Bool) : Bool :=
  match form with
  | .jointVenture | .cooperativeVenture => originalChineseArchive
  | .other => false

theorem cooperationRequiresAgreement :
    determinedByAgreement .cooperativeVenture true = true := rfl

example : determinedByAgreement .jointVenture true = true := rfl
example : determinedByAgreement .jointVenture false = false := rfl

/- 原文
第四十条　有下列行为之一的,由档案行政管理部门责令限期改正,并可视情节轻重,由有关单位对直接负责的主管人员和责任人给予行政处分:、
(一)对单位档案没有实行统一管理,档案管理混乱的;
(二)对开放的档案拒绝提供利用的;
(三)档案库房不符合规定,危及档案安全的;
(四)擅自设置档案馆的;
(五)违反本条例第十六条第三款规定的;
(六)不按规定归档或者不按期移交档案的;
(七)档案管理人员玩忽职守,造成档案损失的。
-/

/- 责令限期改正与行政处分权限。任一列举事由成立时档案行政管理部门责令限期改正，有关单位可视情节对直接责任人员给予行政处分 -/
inductive ArchiveViolation where
  | chaoticManagement | refusalOfOpenAccess | unsafePremises | unauthorisedArchive
  | article16Paragraph3 | filingOrTransferFailure | negligentLoss

def correctionRequired (violations : List ArchiveViolation) : Bool :=
  !violations.isEmpty

theorem refusalRequiresCorrection (remaining : List ArchiveViolation) :
    correctionRequired (.refusalOfOpenAccess :: remaining) = true := rfl

example : correctionRequired [.filingOrTransferFailure] = true := rfl
example : correctionRequired [] = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市档案管理条例»
