import Std

/- 《巴彦淖尔市河套灌区水利工程保护条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-04-10
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市河套灌区水利工程保护条例»

/- 原文
第十条　灌区水利工程管理单位和农民用水合作组织，应当按照操作规程及规范对所管理的水闸、扬水站等调（提）水建筑物进行操作；负责所管渠道的调水、配水、防汛、灌溉管理和水费收缴工作；为水行政、农牧主管部门提供相关基础统计数据。
-/

/- 管理单位和农民用水合作组织的基础统计数据职责。分别检查是否向水行政和农牧主管部门提供相关基础统计数据 -/
def statisticsProvided (toWaterAuthority toAgricultureAuthority : Bool) : Bool :=
  toWaterAuthority && toAgricultureAuthority

theorem both_statistics_recipients_required :
    statisticsProvided true false = false := rfl

example : statisticsProvided true true = true := rfl
example : statisticsProvided false true = false := rfl

/- 原文
第十六条　灌区水利工程依法实行维修养护，并加强规范化管理，保证其完整、安全。
政府投资建设的大中型灌区水利工程，按照工程管理权限确定的单位负责运行维护，鼓励通过多种方式引进社会力量参与运行维护。
政府投资建设或者财政补助建设的小型灌区水利工程，按照规定交由农民用水合作组织、个人使用和管理的，由受益者或者受委托单位、个人负责运行维护。
-/

/- 小型灌区水利工程运行维护。检查政府投资或财政补助建设的小型工程是否依规交由合作组织或个人使用和管理 -/
def beneficiaryOrDelegateMaintains
    (small governmentInvestment fiscalSubsidy dulyAssigned : Bool) : Bool :=
  small && (governmentInvestment || fiscalSubsidy) && dulyAssigned

theorem small_project_requires_assignment :
    beneficiaryOrDelegateMaintains true false true false = false := rfl

example : beneficiaryOrDelegateMaintains true false true true = true := rfl
example : beneficiaryOrDelegateMaintains true true false true = true := rfl
example : beneficiaryOrDelegateMaintains true false false true = false := rfl
example : beneficiaryOrDelegateMaintains false true false true = false := rfl

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市河套灌区水利工程保护条例»
