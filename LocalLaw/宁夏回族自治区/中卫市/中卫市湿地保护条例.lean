import Std

/- 《中卫市湿地保护条例》
中卫市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
-/

namespace LocalLaw.«宁夏回族自治区».«中卫市».«中卫市湿地保护条例»

/- 原文
第一条　为了加强湿地保护，维护湿地生态功能及生物多样性，促进湿地资源的可持续利用，推进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。湿地生态功能和生物多样性均属于保护目的。 -/
def wetlandConservationObjectives (ecologicalFunction biodiversity : Bool) : Bool :=
  ecologicalFunction && biodiversity

theorem wetlandConservationObjectivesBoundary : wetlandConservationObjectives true true = true ∧ wetlandConservationObjectives true false = false := by decide

example : wetlandConservationObjectives true true = true := wetlandConservationObjectivesBoundary.1
example : wetlandConservationObjectives true false = false := wetlandConservationObjectivesBoundary.2

/- 原文
第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
-/

/- 湿地定义。显著生态功能与常年或季节性积水均为要素，排除水田和养殖人工水域、滩涂。 -/
def isCoveredWetland (significantFunction perennial seasonal paddy artificialAquaculture : Bool) : Bool :=
  significantFunction && (perennial || seasonal) && !paddy && !artificialAquaculture

theorem isCoveredWetlandBoundary : isCoveredWetland true false true false false = true ∧ isCoveredWetland true false true true false = false := by decide

example : isCoveredWetland true false true false false = true := isCoveredWetlandBoundary.1
example : isCoveredWetland true false true true false = false := isCoveredWetlandBoundary.2

/- 原文
第二十九条　市、县（区）人民政府及其有关部门工作人员违反本条例规定，有下列行为的，按照国家和自治区有关规定，依法给予处分：
（一）未编制、实施或者擅自变更湿地保护规划的；
（二）违法批准占用湿地或者改变其用途的；
（三）不予查处或者不依法查处破坏湿地违法行为的；
（四）其他在湿地保护中滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 工作人员处分。以市、县区政府及有关部门人员违法批准占用湿地或改变用途为处分情形。 -/
def improperWetlandApproval (coveredStaff unlawfulOccupationApproval unlawfulUseChangeApproval : Bool) : Bool :=
  coveredStaff && (unlawfulOccupationApproval || unlawfulUseChangeApproval)

theorem improperWetlandApprovalBoundary : improperWetlandApproval true false true = true ∧ improperWetlandApproval true false false = false := by decide

example : improperWetlandApproval true false true = true := improperWetlandApprovalBoundary.1
example : improperWetlandApproval true false false = false := improperWetlandApprovalBoundary.2

end LocalLaw.«宁夏回族自治区».«中卫市».«中卫市湿地保护条例»
