import Std

/- 《宁波市公安机关警务辅助人员管理规定》
宁波市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市公安机关警务辅助人员管理规定»

/- 原文
第十一条　市和区县（市）公安机关可以按照国家和省有关规定，招聘下列人员的配偶、子女为辅警；无配偶、子女的，可以招聘其一名兄弟姐妹为辅警：
（一）烈士；
（二）公安英雄模范，牺牲或者因公（工）死亡的人民警察、辅警；
（三）因公（工）导致一至四级伤残的人民警察、辅警。
-/

/- 特定人员亲属的招聘。符合规定的特定人员无配偶、子女时，可按有关规定招聘其一名兄弟姐妹 -/
def siblingRecruitmentPermitted (qualifyingRelative hasSpouse hasChildren : Bool)
    (siblingCount : Nat) : Bool :=
  qualifyingRelative && !hasSpouse && !hasChildren && (siblingCount == 1)

theorem siblingRouteRequiresNoSpouseOrChildren (qualifyingRelative hasSpouse hasChildren : Bool)
    (siblingCount : Nat) (h : hasSpouse = true ∨ hasChildren = true) :
    siblingRecruitmentPermitted qualifyingRelative hasSpouse hasChildren siblingCount = false := by
  rcases h with h | h <;> simp [siblingRecruitmentPermitted, h]

example : siblingRecruitmentPermitted true false false 1 = true := by decide
example : siblingRecruitmentPermitted true false false 2 = false := by decide
example : siblingRecruitmentPermitted true false true 1 = false := by decide

/- 原文
第十三条　公安机关对辅警管理遵循"谁使用、谁管理、谁负责"原则。上级公安机关指导、监督下级公安机关开展辅警管理工作。
公安机关应当参照国家工作人员和人民警察相关管理规定，结合辅警特点，建立健全各项管理制度。
公安机关应当对辅警进行岗前培训，定期对辅警进行法律知识培训和业务技能培训，定期开展职业道德和保密教育，提高辅警素质和能力。
-/

/- 辅警管理制度的建设。机关应参照国家工作人员和人民警察相关管理规定，并结合辅警特点建立健全管理制度 -/
def managementSystemMeetsCriteria
    (referencesStateStaffRules referencesPoliceRules considersAuxiliaryStaff : Bool) : Bool :=
  referencesStateStaffRules && referencesPoliceRules && considersAuxiliaryStaff

theorem managementSystemRequiresBothReferencesAndStaffNeeds
    (referencesStateStaffRules referencesPoliceRules considersAuxiliaryStaff : Bool)
    (h : managementSystemMeetsCriteria referencesStateStaffRules
      referencesPoliceRules considersAuxiliaryStaff = true) :
    referencesStateStaffRules = true ∧ referencesPoliceRules = true ∧
      considersAuxiliaryStaff = true := by
  cases referencesStateStaffRules <;> cases referencesPoliceRules <;>
    cases considersAuxiliaryStaff <;> simp_all [managementSystemMeetsCriteria]

example : managementSystemMeetsCriteria true true true = true := by decide
example : managementSystemMeetsCriteria true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市公安机关警务辅助人员管理规定»


/- 《宁波市公安机关警务辅助人员管理规定》
宁波市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市公安机关警务辅助人员管理规定».Extra5

/- 原文
第五条　文职辅警依照国家有关规定，协助公安机关人民警察从事行政管理、技术支持、警务保障等工作，主要包括：
（一）协助开展文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；
（二）协助开展心理咨询、医疗、翻译、计算机网络维护、数据分析、软件研发、安全监测、通讯保障、资金分析、非涉密财务管理、实验室分析等技术支持工作；
（三）协助开展警用装备保管和维护保养等警务保障工作；
（四）其他可以由文职辅警协助开展的工作。
-/

/- 文职辅警的补助性行政工作。文职辅警按国家规定协助人民警察办理列明行政管理事项 -/
def civilianAdministrativeAssistance (civilianAuxiliary assistsPoliceOfficer listedAdministrativeWork underNationalRules : Bool) : Bool :=
  civilianAuxiliary && assistsPoliceOfficer && listedAdministrativeWork && underNationalRules

theorem civilianAdministrativeAssistanceBoundary :
    civilianAdministrativeAssistance true true true true = true ∧ civilianAdministrativeAssistance true true true false = false := by decide

example : civilianAdministrativeAssistance true true true true = true := by decide
example : civilianAdministrativeAssistance true true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市公安机关警务辅助人员管理规定».Extra5
