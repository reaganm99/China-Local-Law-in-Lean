import Std

/- 《曲靖市多元化解纠纷促进条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市多元化解纠纷促进条例»

/- 原文
第七条　建立健全社会稳定风险防范、纠纷排查化解制度及会商机制，加强联动配合，促进多元化解纠纷机制建设:
（一）市、县（市、区）人民政府及其部门应当建立健全社会纠纷排查预警机制，加强分析研判和预警，依法妥善处置纠纷，防止纠纷扩大或者激化；
（二）乡（镇）人民政府、街道办事处依托社会治理中心，建设综合调解室，组织协调辖区内中心（办、所）、村（居）民委员会和各类调解组织开展纠纷预防、排查和化解；
（三）人民法院、人民检察院、人民团体、企业事业单位、基层群众性自治组织和其他社会组织，按照各自职责，及时发现纠纷线索，从源头上预防和化解纠纷。
-/

/- 综合调解室建设主体。乡镇人民政府、街道办事处依托社会治理中心建设综合调解室。 -/
inductive MediationActor where
  | cityOrCountyGovernment | townshipGovernment | streetOffice | court

def buildsMediationRoom : MediationActor → Bool
  | .townshipGovernment | .streetOffice => true
  | _ => false

theorem streetOfficeBuildsMediationRoom : buildsMediationRoom .streetOffice = true := by decide

example : buildsMediationRoom .townshipGovernment = true := by decide
example : buildsMediationRoom .court = false := by decide

/- 原文
第十一条　国家机关、企业事业单位、社会组织、村（居）民委员会和新闻媒体按照各自职责普及多元化解纠纷法律知识，宣传典型案例，弘扬和践行社会主义核心价值观，增进公众对多元化解纠纷的理解和认同，引导公民依法理性表达诉求、维护合法权益，营造知法守法、理性平和、互谅互让的社会氛围。
-/

/- 纠纷化解知识普及的职责主体。国家机关、企事业单位、社会组织、村居委会及新闻媒体按照各自职责普法。 -/
inductive PublicityActor where
  | stateOrgan | enterpriseOrInstitution | socialOrganization
  | residentOrVillageCommittee | newsMedia | unrelatedIndividual

def inPublicityScope : PublicityActor → Bool
  | .stateOrgan | .enterpriseOrInstitution | .socialOrganization
  | .residentOrVillageCommittee | .newsMedia => true
  | .unrelatedIndividual => false

theorem mediaInPublicityScope : inPublicityScope .newsMedia = true := by decide

example : inPublicityScope .residentOrVillageCommittee = true := by decide
example : inPublicityScope .unrelatedIndividual = false := by decide

/- 原文
第五十二条　当事人在纠纷化解过程中扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员或者对方当事人的，纠纷化解工作人员可以终止纠纷化解工作，违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚。
-/

/- 纠纷化解终止权限。当事人在纠纷化解过程中扰乱工作秩序并侮辱工作人员或对方当事人时，工作人员可以终止工作。 -/
def mayEndMediation (ongoing disruption insultsStaff insultsOtherParty : Bool) : Bool := ongoing && disruption && (insultsStaff || insultsOtherParty)

theorem staffInsultPermitsEnding (insultsOtherParty : Bool) : mayEndMediation true true true insultsOtherParty = true := by
  cases insultsOtherParty <;> decide

example : mayEndMediation true true false true = true := by decide
example : mayEndMediation true false true true = false := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市多元化解纠纷促进条例»
