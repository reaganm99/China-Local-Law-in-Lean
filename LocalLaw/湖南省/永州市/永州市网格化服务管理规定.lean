import Std

/- 《永州市网格化服务管理规定》
永州市人民代表大会常务委员会 · 索引公布日 2023-12-22，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
-/

namespace LocalLaw.«湖南省».«永州市».«永州市网格化服务管理规定»

/- 原文
第二条　本规定所称网格化服务管理，是指在社区、行政村按照一定的标准划分网格，整合各方面力量，配备服务管理人员，综合运用人力资源、信息化等手段，以村（居）民需求为导向，开展法律法规宣传、平安建设、应急管理、社会保障、疫情防控等服务管理的活动。
本规定所称网格，是指根据相应标准，在社区、行政村及其他特定空间区域范围内划分的基本服务管理单元。网格分为综合网格和专属网格。
本规定所称网格员，是指在网格中从事服务管理的工作人员。网格员分为专职网格员和兼职网格员。
-/

/- 网格及网格员分类。网格包括综合和专属两类，网格员包括专职和兼职两类。 -/
inductive ManagementCategory where
  | generalGrid | specializedGrid | fullTimeWorker | partTimeWorker

def isGridCategory : ManagementCategory → Bool
  | .generalGrid | .specializedGrid => true
  | .fullTimeWorker | .partTimeWorker => false

theorem gridAndWorkerCategories :
    isGridCategory .generalGrid = true ∧
    isGridCategory .specializedGrid = true ∧
    isGridCategory .fullTimeWorker = false ∧
    isGridCategory .partTimeWorker = false := ⟨rfl, rfl, rfl, rfl⟩

example : isGridCategory .specializedGrid = true := rfl
example : isGridCategory .partTimeWorker = false := rfl

/- 原文
第三条　网格化服务管理坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
-/

/- 网格化服务管理原则。列示党委领导、政府负责、民主协商、社会协同、公众参与、法治保障和科技支撑。 -/
inductive GridPrinciple where
  | partyLeadership | governmentResponsibility | democraticConsultation
  | socialCoordination | publicParticipation | ruleOfLaw | technologySupport
  | commercialOperation deriving DecidableEq

def listedGridPrinciples : List GridPrinciple :=
  [.partyLeadership, .governmentResponsibility, .democraticConsultation,
   .socialCoordination, .publicParticipation, .ruleOfLaw, .technologySupport]

theorem governmentAndPartyPrinciplesListed :
    GridPrinciple.governmentResponsibility ∈ listedGridPrinciples ∧
    GridPrinciple.partyLeadership ∈ listedGridPrinciples := by decide

example : GridPrinciple.publicParticipation ∈ listedGridPrinciples := by decide
example : GridPrinciple.commercialOperation ∉ listedGridPrinciples := by decide

end LocalLaw.«湖南省».«永州市».«永州市网格化服务管理规定»
