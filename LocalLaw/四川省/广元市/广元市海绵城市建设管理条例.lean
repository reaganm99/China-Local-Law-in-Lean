import Std

/- 《广元市海绵城市建设管理条例》
广元市人民代表大会常务委员会 · 索引公布日 2023-10-07，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
-/

namespace LocalLaw.«四川省».«广元市».«广元市海绵城市建设管理条例»

/- 原文
第六条　市、县（区）人民政府住房城乡建设主管部门是海绵城市建设管理的实施主体，负责综合协调、指导监督等工作。
发展改革、自然资源、生态环境、财政、公安、水利、城管执法、交通运输等主管部门按照各自职责和本条例规定，负责海绵城市规划建设管理相关工作。
乡镇人民政府、街道办事处协助做好辖区内相关海绵城市建设管理工作。
-/

/- 海绵城市建设管理实施主体。市、县（区）住房城乡建设主管部门作为实施主体，负责综合协调、指导监督等工作 -/
def spongeImplementer (cityHousing countyHousing : Bool) : Bool := cityHousing || countyHousing

theorem spongeImplementerConditions (cityHousing countyHousing : Bool) :
    spongeImplementer cityHousing countyHousing = (cityHousing || countyHousing) := rfl

example : spongeImplementer false true = true := by decide
example : spongeImplementer false false = false := by decide

/- 原文
第二十条　海绵城市设施运营维护责任人应当建立运营维
护管理制度和操作规程，明确管理人员，加强日常巡查、维修和养护，保证海绵城市设施正常运行。
-/

/- 海绵城市设施运营维护制度和人员。运营维护责任人应建立运营维护制度、操作规程并明确管理人员 -/
def facilityManagement (system procedure assignedManagers : Bool) : Bool := system && procedure && assignedManagers

theorem facilityManagementConditions (system procedure assignedManagers : Bool) :
    facilityManagement system procedure assignedManagers = (system && procedure && assignedManagers) := rfl

example : facilityManagement true true true = true := by decide
example : facilityManagement true true false = false := by decide

end LocalLaw.«四川省».«广元市».«广元市海绵城市建设管理条例»
