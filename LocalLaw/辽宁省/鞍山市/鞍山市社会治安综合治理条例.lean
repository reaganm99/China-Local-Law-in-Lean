import Std

/- 《鞍山市社会治安综合治理条例》
鞍山市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fbe2593cd6
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市社会治安综合治理条例»

/- 原文
第一条　为了加强社会治安综合治理，维护社会和谐稳定，强化社会建设和管理，保障和促进全市经济社会发展，根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》和《辽宁省社会治安综合治理条例》等有关法律法规，结合我市实际，制定本条例。
-/

/- 立法目的。纳入维护社会和谐稳定、强化社会建设和管理的目的 -/
def governancePurposes (stability development management : Bool) : Bool :=
  stability && development && management

theorem governancePurposesAccepts : governancePurposes true true true = true := rfl

example : governancePurposes true true true = true := rfl
example : governancePurposes true true false = false := rfl

/- 原文
第三条　社会治安综合治理是全社会长期的共同任务，应当动员和组织全社会的力量，运用政治、法律、行政、经济、文化、教育等多种手段，维护社会治安秩序，化解社会矛盾纠纷，预防和减少违法犯罪，促进社会建设和管理。
-/

/- 工作组织。认定全社会共同任务的范围和持续性 -/
def commonTask (societyWide longTerm : Bool) : Bool :=
  societyWide && longTerm

theorem commonTaskAccepts : commonTask true true = true := rfl

example : commonTask true true = true := rfl
example : commonTask true false = false := rfl

/- 原文
第四条　社会治安综合治理坚持打击和防范相结合、预防工作为主，专门机关和群众路线相结合、发动和依靠群众的方针，实行谁主管谁负责和属地管理原则。
-/

/- 管理原则。实行主管负责和属地管理 -/
def managementPrinciples (responsibleAuthority territorial : Bool) : Bool :=
  responsibleAuthority && territorial

theorem managementPrinciplesAccepts : managementPrinciples true true = true := rfl

example : managementPrinciples true true = true := rfl
example : managementPrinciples false true = false := rfl

/- 原文
第六条　社会治安综合治理实行领导责任制，本地区、本部门、本单位主要领导对社会治安综合治理工作负全面责任，主管领导负直接责任。
-/

/- 领导责任。主要领导负全面责任，主管领导负直接责任 -/
def leadersAssigned (principalOverall supervisingDirect : Bool) : Bool :=
  principalOverall && supervisingDirect

theorem leadersAssignedAccepts : leadersAssigned true true = true := rfl

example : leadersAssigned true true = true := rfl
example : leadersAssigned true false = false := rfl

/- 原文
第七条　机关、团体、企事业单位以及其他组织各负其责、密切配合、共同参与，确保社会治安综合治理措施的落实。
-/

/- 组织协作。组织各负其责、密切配合、共同参与 -/
def participation (responsibility cooperation participation : Bool) : Bool :=
  responsibility && cooperation && participation

theorem participationAccepts : participation true true true = true := rfl

example : participation true true true = true := rfl
example : participation true true false = false := rfl

/- 原文
第八条　社会治安综合治理的主要任务：
（一）打击各种危害社会的违法犯罪活动，依法惩处严重危害社会治安的刑事犯罪
分子；
（二）加强社会治安综合治理基层基础建设，建立和完善治安防控体系，严密社会管理，预防和减少违法犯罪；
（三）建立健全人民调解、行政调解、司法调解、仲裁调解联动工作机制，加强矛盾纠纷排查调处工作，化解社会矛盾，消除不安定因素；
（四）依法推进流动人口服务和管理工作的规范化、信息化、社会化建设，保障流动人口的合法权益；
（五）教育、挽救和改造违法犯罪人员，做好刑满释放和解除劳动教养人员的帮教安置工作，预防和减少重新犯罪；
（六）加强法制宣传教育，强化对公民特别是青少年进行法制教育和行为规范教育，提高公民道德素质，增强法制观念；
（七）组织开展平安创建活动，奖励和保护见义勇为行为，营造维护治安人人有责的社会氛围；
（八）法律、法规规定的社会治安综合治理的其他任务。
-/

/- 第三项。联动机制涵盖人民、行政、司法和仲裁调解 -/
def mediationLinkage (people administrative judicial arbitration : Bool) : Bool :=
  people && administrative && judicial && arbitration

theorem mediationLinkageAccepts : mediationLinkage true true true true = true := rfl

example : mediationLinkage true true true true = true := rfl
example : mediationLinkage true true true false = false := rfl

/- 原文
第十二条　机关、团体、企事业单位和其他组织应当设立社会治安综合治理机构或者指定具体部门负责，配备专职或者兼职工作人员，履行下列职责:
（一）宣传、贯彻社会治安综合治理的有关法律、法规和政策，开展对本单位人员的法制教育；
（二）协助司法机关、行政执法机关依法执行公务；
（三）加强治安防范，预防案件和事故的发生；
（四）排查调处矛盾纠纷，预防和减少矛盾纠纷的发生；
（五）对本单位违法犯罪人员的教育、挽救、改造工作；
（六）协助有关部门做好本单位的刑满释放人员和解除劳动教养人员教育、管理工作；
（七）参加所在地的社会治安综合治理；
（八）向所在地社会治安综合治理委员会报告社会治安综合治理工作，提出建议；
（九）参与所在地的平安建设。
-/

/- 组织和配员。机构可设立或指定，工作人员可专职或兼职 -/
def staffedOrganization (established designated fullTime partTime : Bool) : Bool :=
  (established || designated) && (fullTime || partTime)

theorem staffedOrganizationAccepts : staffedOrganization false true false true = true := rfl

example : staffedOrganization false true false true = true := rfl
example : staffedOrganization true false false false = false := rfl

/- 原文
第十三条　人民法院、人民检察院和公安、司法行政、国家安全等部门，除履行法律法规规定的职责外，在社会治安综合治理工作中还应当开展下列工作：
（一）本条例第十二条规定的有关工作；
（二）加强人民调解、行政调解、司法调解工作；
（三）结合办案对社会治安综合治理工作提出建议和意见，督促有关单位加强管理，消除隐患；
（四）制定应急预案，依法处置危害社会治安和社会稳定的突发性事件。
-/

/- 第二项。应加强人民、行政、司法三类调解 -/
def threeMediationDuties (people administrative judicial : Bool) : Bool :=
  people && administrative && judicial

theorem threeMediationDutiesAccepts : threeMediationDuties true true true = true := rfl

example : threeMediationDuties true true true = true := rfl
example : threeMediationDuties true false true = false := rfl

/- 原文
第十四条　家庭有义务参与社会治安综合治理，处理好成员之间的关系和邻里关系，加强对未成年子女的思想道德教育、法制教育和安全教育，增强防范意识，提高防范能力。
-/

/- 关系处理。处理家庭成员与邻里两类关系 -/
def familyRelations (household neighborhood : Bool) : Bool :=
  household && neighborhood

theorem familyRelationsAccepts : familyRelations true true = true := rfl

example : familyRelations true true = true := rfl
example : familyRelations true false = false := rfl

/- 原文
第十七条　机关、团体、企事业单位和其他组织应当对本单位的社会治安综合治理工作安排必要的经费。
-/

/- 经费安排。列举组织应对本单位工作安排必要经费 -/
def budgetDuty (agency association enterpriseOrInstitution otherOrganization : Bool) : Bool :=
  agency || association || enterpriseOrInstitution || otherOrganization

theorem budgetDutyAccepts : budgetDuty false false false true = true := rfl

example : budgetDuty false false false true = true := rfl
example : budgetDuty false false false false = false := rfl

/- 原文
第二十条　文化、新闻出版、广播电视等部门应当坚持正确的舆论导向，采取多种形式加强对社会治安综合治理和平安建设的宣传。
-/

/- 宣传对象。宣传同时覆盖综合治理和平安建设 -/
def publicityScope (governance peaceBuilding : Bool) : Bool :=
  governance && peaceBuilding

theorem publicityScopeAccepts : publicityScope true true = true := rfl

example : publicityScope true true = true := rfl
example : publicityScope true false = false := rfl

/- 原文
第二十一条　社会治安综合治理工作实行奖惩制度和一票否决权制。各地区、机关、团体、企事业单位和其他组织将社会治安综合治理责任制落实情况作为单位评选综合性荣誉称号和主要领导、主管领导、治安责任人评选先进、晋职晋级的重要依据，并征求同级社会治安综合治理机构的意见。
-/

/- 评选程序。考虑责任制落实情况并征求同级机构意见 -/
def selectionProcedure (consideredImplementation consultedPeerBody : Bool) : Bool :=
  consideredImplementation && consultedPeerBody

theorem selectionProcedureAccepts : selectionProcedure true true = true := rfl

example : selectionProcedure true true = true := rfl
example : selectionProcedure true false = false := rfl

/- 原文
第二十二条　在社会治安综合治理工作中成绩显著，符合下列条件之一的地区、单位及其主要领导、主管领导和治安责任人，由人民政府和社会治安综合治理委员会给予表彰和奖励：
（一）全面落实社会治安综合治理工作领导责任制和各项工作措施，工作成效显著的；
（二）在打击犯罪、治安防范、人民调解、法制宣传、治安管理和安置帮教等社会治安综合治理工作中，成绩突出的；
（三）本地区社会治安持续稳定，刑事案件发案率下降，没有发生重大恶性案件，社会丑恶现象得到遏制的；
（四）本单位坚持把社会治安综合治理工作制度化，内部治安秩序良好，没有发生刑事案件，干部职工没有违法犯罪的；
（五）在社会治安综合治理中做出其他突出贡献的。
-/

/- 显著成绩及条件。成绩显著且符合任一列举条件时纳入表彰奖励范围 -/
def recognitionCriteria (marked first second third fourth fifth : Bool) : Bool :=
  marked && (first || second || third || fourth || fifth)

theorem recognitionCriteriaAccepts : recognitionCriteria true false false false false true = true := rfl

example : recognitionCriteria true false false false false true = true := rfl
example : recognitionCriteria true false false false false false = false := rfl

/- 原文
第二十三条　在社会治安综合治理工作中，有下列情况之一的地区和单位，经县级以上社会治安综合治理委员会决定，当年不得评选综合性荣誉称号；其主要领导、主管领导和治安责任人，当年不得评选先进、晋职晋级，并视情节由有关部门依照规定给予行政处分和行政处罚：
（一）因领导工作不力，社会治安综合治理组织机构不健全，造成本地区、本单位治安秩序严重混乱的；
（二）社会治安综合治理措施不落实，发生重大刑事案件或者重大治安灾害事故，致使国家、集体财产和人民群众的生命财产遭受重大损失的；
（三）本地区、本部门、本单位不履行社会治安综合治理工作职责，在当年社会治安综合治理工作考核不达标的；
（四）发生重大刑事案件或者重大治安灾害事故有意隐瞒不报、作虚假报告或者有其他弄虚作假行为的；
（五）其他不落实社会治安综合治理措施，造成严重后果的。
机关、团体、企事业单位以及其他组织和公民在社会治安综合治理工作中弄虚作假、骗取荣誉的，由批准机关撤销荣誉称号，并追究有关责任人的责任。
-/

/- 撤销荣誉。综合治理工作中弄虚作假骗取荣誉，由批准机关撤销 -/
def honorRevocation (falsehood obtainedHonor approvingBody : Bool) : Bool :=
  falsehood && obtainedHonor && approvingBody

theorem honorRevocationAccepts : honorRevocation true true true = true := rfl

example : honorRevocation true true true = true := rfl
example : honorRevocation true true false = false := rfl

/- 原文
第二十四条　本条例自2011年5月1日起施行。
-/

/- 施行日。用年月日八位数比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fromStart (date : Nat) : Bool := decide (20110501 ≤ date)

theorem startsOnDate : fromStart 20110501 = true := rfl

example : fromStart 20110501 = true := rfl
example : fromStart 20110430 = false := rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市社会治安综合治理条例»
