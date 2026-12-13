import Std

/- 《拉萨市网格化服务管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2023-09-22，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市网格化服务管理条例»

/- 原文
第四条　网格化服务管理坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
-/

/- 网格化服务管理原则。完整核对须具备列明的七项原则。 -/
def gridPrinciples (party government consultation cooperation participation legality technology : Bool) : Bool :=
  party && government && consultation && cooperation && participation && legality && technology

theorem principlesRequirePublicParticipation (party government consultation cooperation legality technology : Bool) :
    gridPrinciples party government consultation cooperation false legality technology = false := by
  simp [gridPrinciples]

example : gridPrinciples true true true true true true true = true := rfl
example : gridPrinciples true true false true true true true = false := rfl

/- 原文
第十条　网格分为综合网格和专属网格。
综合网格是指在城乡社区以居民小区、居民小组、楼栋院落、路街等为基本单元，在行政村以村民小组、自然村落为基本单元划分的网格。
专属网格是指以国家机关、企业事业单位、宗教活动场所以及商务楼宇、专业市场等为基本单元划分的网格。
-/

/- 明列的划分单元。按城乡社区、行政村及专属网格所明列的基本单元分类，保留其他单元不判定。 -/
inductive NamedUnit where
  | residentialCompound | residentGroup | buildingCourtyard | street
  | villagerGroup | naturalVillage | stateAgency | enterpriseOrInstitution
  | religiousVenue | commercialBuilding | specializedMarket | other

inductive GridCategory where
  | comprehensive | dedicated

def gridCategory : NamedUnit → Option GridCategory
  | .residentialCompound | .residentGroup | .buildingCourtyard | .street
  | .villagerGroup | .naturalVillage => some .comprehensive
  | .stateAgency | .enterpriseOrInstitution | .religiousVenue
  | .commercialBuilding | .specializedMarket => some .dedicated
  | .other => none

theorem naturalVillageIsComprehensive :
    gridCategory .naturalVillage = some .comprehensive := rfl

example : gridCategory .specializedMarket = some .dedicated := rfl
example : gridCategory .other = none := rfl

/- 原文
第十五条　综合网格的专职网格员薪酬和绩效，参照城乡社区工作者待遇确定。
综合网格的专职网格员享有基本养老、医疗、失业、工伤、生育等社会保险待遇。
-/

/- 综合网格专职网格员待遇。核对薪酬及绩效均参照社区工作者待遇，并涵盖条文明列的五项社会保险待遇。 -/
def listedGridWorkerBenefits
    (payReference performanceReference pension medical unemployment injury maternity : Bool) : Bool :=
  payReference && performanceReference && pension && medical && unemployment && injury && maternity

theorem listedBenefitsRequireInjuryInsurance (pay performance pension medical unemployment maternity : Bool) :
    listedGridWorkerBenefits pay performance pension medical unemployment false maternity = false := by
  simp [listedGridWorkerBenefits]

example : listedGridWorkerBenefits true true true true true true true = true := rfl
example : listedGridWorkerBenefits true false true true true true true = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市网格化服务管理条例»
