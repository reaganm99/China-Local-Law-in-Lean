import Std

/- 《榆林市城镇生活饮用水二次供水管理条例》
榆林市人民代表大会常务委员会 · 索引公布日 2023-11-06，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市城镇生活饮用水二次供水管理条例»

/- 原文
第三条　本条例所称城镇居民住宅生活饮用水二次供水（以下简称二次供水）是指将城镇公共集中式供水的管道水通过储存、加压等设施提供给居民家庭的供水方式。
本条例所称二次供水设施是指为二次供水设置的泵房、水池（箱）、水泵、阀门、电控装置、消毒设备、压力水容器、供水管道等设施。
-/

/- 二次供水方式的定义。通过储存、加压等设施将城镇公共集中式供水的管道水提供给居民家庭的，为二次供水。 -/
def secondarySupplyRule (centralPiped usesSecondaryFacilities servesHouseholds : Bool) : Bool :=
  centralPiped && usesSecondaryFacilities && servesHouseholds
theorem secondarySupply : secondarySupplyRule false true true = false := rfl
example : secondarySupplyRule true true true = true := by decide
example : secondarySupplyRule true false true = false := by decide

/- 原文
第十二条　二次供水设施的设计和施工应当执行国家和地方有关技术标准和规范，并符合下列要求：
（一）二次供水设施应当独立设置，不得与消防、非饮用水等设施混用，并采取防倒流措施；
（二）设置余氯（总氯）、浊度、pH等水质在线监测仪表，并具有数据传输功能；
（三）涉及饮用水卫生安全的产品应当按照有关规定进行安全性评价，符合国家卫生标准和卫生规范。禁止使用国家明令禁止和淘汰的管材、配件及设备；
（四）储水设施应当密封，符合结实牢固、内壁光洁，不渗漏、耐腐蚀，加盖加锁、防冻保暖等要求；
（五）储水设施和泵房周围10米范围内不得设置化粪池、渗水井和其他污染源，不得堆放有毒、有害、易腐蚀物质；周围2米范围内不得有污水管线和污染物；
（六）设置门禁、视频监控、入侵警报系统等物防、技防安全防范措施；
（七）泵房及水泵应采取减震防噪措施，并应符合现行国家标准的规定；
（八）水表出户、一户一表、计量到户；
（九）法律、法规和规章规定的其他要求。
-/

/- 水表设置与计量要求。二次供水设施设计施工须落实水表出户、一户一表、计量到户。 -/
def meteringRequirementsRule (outsideResidence onePerHousehold perHouseholdBilling : Bool) : Bool :=
  outsideResidence && onePerHousehold && perHouseholdBilling
theorem meteringRequirements : meteringRequirementsRule true false true = false := rfl
example : meteringRequirementsRule true true true = true := by decide
example : meteringRequirementsRule true false true = false := by decide

/- 原文
第二十六条　违反本条例第二十条第三款规定，二次供水设施管理单位隐瞒、缓报、谎报水质突发事件或者水质信息的，由供水行政主管部门给予警告，并处三万元的罚款。
-/

/- 管理单位违规报告的处罚。管理单位隐瞒、缓报或谎报所涉事件或信息的，由供水主管部门警告并处三万元罚款。 -/
def waterReportSanctionRule (managementUnit conceal delay falsify : Bool) : Bool × Nat :=
  if managementUnit && (conceal || delay || falsify) then (true, 30000) else (false, 0)
theorem waterReportSanction : waterReportSanctionRule true false true false = (true, 30000) := rfl
example : waterReportSanctionRule true false false true = (true, 30000) := by decide
example : waterReportSanctionRule true false false false = (false, 0) := by decide

end LocalLaw.«陕西省».«榆林市».«榆林市城镇生活饮用水二次供水管理条例»
