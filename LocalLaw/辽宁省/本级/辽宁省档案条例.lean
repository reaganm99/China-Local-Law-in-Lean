import Std

/- 《辽宁省档案条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省档案条例»

/- 原文
第二十条　档案馆应当对所保管的档案采取下列管理措施：
（一）建立健全科学的管理制度和查阅利用规范，制定有针对性的安全风险管控措施和应急预案；
（二）配置适宜安全保存档案、符合国家有关规定的专门库房，配备防火、防盗、防水、防光、防尘、防有害气体、防有害生物以及温湿度调控等必要的设施设备；
（三）根据档案的不同等级，采取有效措施，加以保护和管理；
（四）根据需要和可能，配备适应档案现代化管理需要的设施设备；
（五）编制档案目录、索引、指南等便于档案查找和利用的检索工具。
档案馆可以根据需要建立特藏档案库，对重要、珍贵的档案采取特殊的保护措施。
机关、团体、企业事业单位和其他组织的档案保管，参照第一款规定办理。
-/

/- 第四项的现代化管理设施设备。档案馆根据需要和可能配备现代化管理设施设备 -/
def modernEquipmentDue (needed feasible : Bool) : Bool :=
  needed && feasible

theorem modernEquipmentWhenNeededAndFeasible (needed feasible : Bool)
    (hn : needed = true) (hf : feasible = true) :
    modernEquipmentDue needed feasible = true := by
  simp [modernEquipmentDue, hn, hf]

example : modernEquipmentDue true true = true := by decide
example : modernEquipmentDue true false = false := by decide

/- 原文
第三十条　机关、团体、企业事业单位和其他组织应当按照国家档案主管部门有关规定，定期向有关档案馆移交电子档案。
电子档案管理信息系统、电子档案移交接收网络以及系统环境应当按照国家有关规定建设，符合国家关于网络安全、数据安全以及保密等的规定。不具备在线移交条件的电子档案，应当通过符合安全管理要求的存储介质向档案馆移交。
档案馆应当对接收的电子档案进行检测，确保电子档案的真实性、完整性、可用性和安全性，并采取管理措施和技术手段保证电子档案在长期保存过程中的真实性、完整性、可用性和安全性。
国家档案馆可以为未到规定的移交进馆期限的电子档案提供保管服务，涉及政府信息公开事项的，依照法律规定办理。
-/

/- 提前保管服务。国家档案馆可为尚未到移交进馆期限的电子档案提供保管服务 -/
def earlyCustodyApplicable (nationalArchive electronic deadlineReached : Bool) : Bool :=
  nationalArchive && electronic && !deadlineReached

theorem earlyCustodyHasBothConditions (nationalArchive electronic deadlineReached : Bool)
    (h : earlyCustodyApplicable nationalArchive electronic deadlineReached = true) :
    nationalArchive = true ∧ electronic = true ∧ deadlineReached = false := by
  cases nationalArchive <;> cases electronic <;> cases deadlineReached <;>
    simp_all [earlyCustodyApplicable]

example : earlyCustodyApplicable true true false = true := by decide
example : earlyCustodyApplicable true true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省档案条例»
