import Std

/- 《武汉市地质灾害防治和地质环境保护条例》
武汉市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市地质灾害防治和地质环境保护条例»

/- 原文
第五条　市、区自然资源主管部门（包括市自然资源主管部门的派出机构，下同）负责地质灾害防治的组织、协调、指导和监督工作，负责地质环境保护的监督管理工作。
发展改革、财政、建设、水行政、交通运输、生态环境、文化、旅游、农业农村、应急管理、气象、大数据、教育、卫生健康、民政等部门，按照各自职责做好地质灾害防治和地质环境保护的相关工作。
-/

/- 自然资源主管部门的地质环境监督管理职责。市、区自然资源主管部门及市主管部门派出机构属于地质环境监督管理的责任主体。 -/
inductive GeologicalAuthority where
  | municipal | district | municipalBranch | other
def hasEnvironmentOversight : GeologicalAuthority → Bool
  | .municipal | .district | .municipalBranch => true
  | .other => false
theorem municipal_branch_has_environment_oversight :
    hasEnvironmentOversight .municipalBranch = true := rfl
example : hasEnvironmentOversight .district = true := rfl
example : hasEnvironmentOversight .other = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市地质灾害防治和地质环境保护条例»
