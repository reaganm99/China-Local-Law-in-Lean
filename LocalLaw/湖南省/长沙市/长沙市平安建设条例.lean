import Std

/- 《长沙市平安建设条例》
长沙市人民代表大会常务委员会 · 索引公布日 2022-08-09，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市平安建设条例»

/- 原文
第三条　平安建设遵循总体国家安全观，坚持以人民为中心，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则，坚持系统治理、依法治理、综合治理、源头治理。
-/

/- 平安建设治理原则。检查系统、依法、综合及源头治理。 -/
def meetsGovernancePrinciples (systematic lawful comprehensive source : Bool) : Bool :=
  systematic && lawful && comprehensive && source
theorem sourceGovernanceRequired : meetsGovernancePrinciples true true true false = false := rfl
example : meetsGovernancePrinciples true true true true = true := rfl
example : meetsGovernancePrinciples true false true true = false := rfl

/- 原文
第三十一条　公安、网信、文旅广电、金融监管、工业和信息化等部门应当按照各自职责加强网络监管和治理，建立健全网络综合防控体系，开展网络安全宣传教育，加强公民个人信息保护，预防和惩治网络违法犯罪行为。
网络运营者应当履行网络安全主体责任，制定网络安全应急预案，保障网络数据安全和用户信息安全，防范网络安全风险。
-/

/- 部门个人信息保护职责。主管部门应在职责范围内落实个人信息保护及网络安全宣传教育。 -/
def meetsPublicDuties (responsible education privacy : Bool) : Bool :=
  !responsible || (education && privacy)
theorem personalInformationProtectionRequired : meetsPublicDuties true true false = false := rfl
example : meetsPublicDuties true true true = true := rfl
example : meetsPublicDuties true false true = false := rfl

/- 原文
第四十六条　推动与株洲市、湘潭市等共同建立平安建设区域协作机制，加强长株潭公共安全、重大突发事件联防联控、重大安保维稳、特殊人群管理服务、社会心理服务等方面的合作，采取定期会商、即时互通、联治联创、联防联控、部门互动等方式，维护区域社会稳定，提高区域治理发展水平。
-/

/- 区域协作方式。识别定期会商、即时互通、联治联创和部门互动等明列方式。 -/
def listedMethod (consultation communication jointGovernance interdepartmental : Bool) : Bool :=
  consultation || communication || jointGovernance || interdepartmental
theorem regularConsultationRecognized : listedMethod true false false false = true := rfl
example : listedMethod false false false true = true := rfl
example : listedMethod false false false false = false := rfl

/- 原文
第四十七条　推动与株洲市、湘潭市等共同建立数据资源共享交换机制，协同开展平安建设工作。
-/

/- 区域数据资源共享交换。以与周边城市共同建设、支持共享与交换为条文所列的机制条件。 -/
def meetsMechanismCriteria (joint sharing exchange : Bool) : Bool :=
  joint && sharing && exchange
theorem jointEstablishmentRequired : meetsMechanismCriteria false true true = false := rfl
example : meetsMechanismCriteria true true true = true := rfl
example : meetsMechanismCriteria true true false = false := rfl

/- 原文
第四十八条　与株洲市、湘潭市等共同加强边界区域内矛盾纠纷联调、社会治安联防、边界警务联动，建立边界综合防控体系，打造环长株潭治安防控圈，提升维护边界稳定能力。
-/

/- 边界区域矛盾纠纷联调。以边界区域和共同调解识别条文中的矛盾纠纷联调。 -/
def isBoundaryJointMediation (boundary dispute jointMediation : Bool) : Bool :=
  boundary && dispute && jointMediation
theorem boundaryDisputeMediationRequiresBoundary : isBoundaryJointMediation false true true = false := rfl
example : isBoundaryJointMediation true true true = true := rfl
example : isBoundaryJointMediation true true false = false := rfl

end LocalLaw.«湖南省».«长沙市».«长沙市平安建设条例»
