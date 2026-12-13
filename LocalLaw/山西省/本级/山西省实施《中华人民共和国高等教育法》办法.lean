import Std

/- 《山西省实施《中华人民共和国高等教育法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2020-03-31，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国高等教育法》办法»

/- 原文
第十四条　高等学校可以根据实际需要和精简、效能原则，自主确定教学、科学研究、行政职能部门等内设机构的设置和人员配备，并按照有关规定设置流动岗位，用于吸引有创新实践经验的高层次人才到学校兼职。
-/

/- 内设机构和人员配备。高校根据实际需要，并遵循精简和效能原则，自主确定内设机构及人员配备 -/
def internalPlanningAllowed (needed streamlined efficient : Bool) : Bool :=
  needed && streamlined && efficient

theorem internalPlanningRequiresEfficiency (needed streamlined : Bool) :
    internalPlanningAllowed needed streamlined false = false := by
  simp [internalPlanningAllowed]

example : internalPlanningAllowed true true true = true := by decide
example : internalPlanningAllowed true false true = false := by decide

/- 原文
第三十五条　省人民政府应当建立统筹协调工作机制，鼓励和支持本省高等学校之间教师互聘、学科专业共建、图书资料与实验室开放共享。
-/

/- 高校校际合作。统筹机制条款列举教师互聘、学科专业共建、图书资料开放共享和实验室开放共享，合作发生于本省高校之间 -/
inductive Collaboration where
  | facultyHiring | disciplineDevelopment | librarySharing | laboratorySharing

def listedProvincialSupport (firstLocal secondLocal : Bool) (_ : Collaboration) : Bool :=
  firstLocal && secondLocal

theorem interUniversitySupportRequiresBothLocal (firstLocal : Bool) (activity : Collaboration) :
    listedProvincialSupport firstLocal false activity = false := by
  simp [listedProvincialSupport]

example : listedProvincialSupport true true .librarySharing = true := by decide
example : listedProvincialSupport false true .facultyHiring = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国高等教育法》办法»
