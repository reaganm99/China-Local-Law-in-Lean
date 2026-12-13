import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十条（节选）　取得勘察、设计资质的单位，按照规定可以承接与其资质等级确定的业务范围相应的工程咨询、技术服务业务。
勘察设计资质与承接业务范围
-/
-- 资格和等级范围分别按原文认定，仅核对列明的业务许可情形。
def qualifiedServices_c2c080fa5a85_10 (qualified withinGrade meetsRules : Bool) (service : String) : Bool :=
  qualified && withinGrade && meetsRules && (service == "工程咨询" || service == "技术服务")
theorem rule_c2c080fa5a85_10 : qualifiedServices_c2c080fa5a85_10 true true true "工程咨询" = true ∧ qualifiedServices_c2c080fa5a85_10 true false true "技术服务" = false := by decide
example : qualifiedServices_c2c080fa5a85_10 true true true "工程咨询" = true := by decide
example : qualifiedServices_c2c080fa5a85_10 true true true "技术服务" = true := by decide
example : qualifiedServices_c2c080fa5a85_10 true false true "技术服务" = false := by decide
example : qualifiedServices_c2c080fa5a85_10 false true true "工程咨询" = false := by decide
example : qualifiedServices_c2c080fa5a85_10 true true true "其他" = false := by decide

end LocalLaw.Supplement
