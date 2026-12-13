import Std

/- 《焦作市中小学校幼儿园安全条例》
焦作市人民代表大会常务委员会 · 索引公布日 2023-08-22，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市中小学校幼儿园安全条例»

/- 原文
第五条　教育、人力资源社会保障、交通运输、体育等部门（以下统称学校主管部门）具体负责所管理学校的安全工作。
发展改革、公安、民政、司法行政、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、水利、文化广电和旅游、卫生健康、应急管理、市场监管、气象、消防救援等有关部门（机构），按照各自职责做好学校安全相关工作。
-/

/- 所管理学校的主管部门与协作部门的职责划分。学校主管部门具体负责，同条所列其他有关部门按各自职责做好相关工作。 -/
inductive DepartmentRole where
  | schoolAuthority | otherRelevantDepartment

inductive Duty where
  | directResponsibility | workWithinRemit

def schoolDuty : DepartmentRole → Bool → Option Duty
  | .schoolAuthority, true => some .directResponsibility
  | .schoolAuthority, false => none
  | .otherRelevantDepartment, _ => some .workWithinRemit

theorem managedSchoolHasDirectResponsibility :
    schoolDuty .schoolAuthority true = some .directResponsibility := rfl

example : schoolDuty .otherRelevantDepartment true = some .workWithinRemit := rfl
example : schoolDuty .schoolAuthority false = none := rfl

end LocalLaw.«河南省».«焦作市».«焦作市中小学校幼儿园安全条例»


/- 《焦作市中小学校幼儿园安全条例》
焦作市人民代表大会常务委员会 · 索引公布日 2023-08-22，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市中小学校幼儿园安全条例».Extra12

/- 原文
第十二条　生态环境部门应当监督指导学校做好实验室过期报废危险化学品、放射物质的回收和处置工作。
-/

/- 生态环境部门监督指导。生态环境部门须监督并指导学校回收处置实验室过期报废危险化学品和放射物质。 -/
def schoolLabWasteOversight (schoolLab coveredWaste supervised guided : Bool) : Bool :=
  !(schoolLab && coveredWaste) || (supervised && guided)
theorem schoolLabWasteOversightIff (supervised guided : Bool) :
    schoolLabWasteOversight true true supervised guided = true ↔ supervised = true ∧ guided = true := by
  simp [schoolLabWasteOversight, Bool.and_eq_true]
example : schoolLabWasteOversight true true true true = true := by decide
example : schoolLabWasteOversight true true true false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市中小学校幼儿园安全条例».Extra12
