import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第十八条（节选）　本省血站之间调剂临床用血的，由调剂双方血站自行协商处理，并向省人民政府卫生健康部门备案；本省血站与外省血站之间调剂临床用血的，由省人民政府卫生健康部门按照国家有关采供血管理规定组织实施。
血站调剂的行政程序
-/
-- 血站调剂的行政程序。限本省或本省与外省两种互斥情形，省内自行协商向省卫生健康部门备案，跨省由该部门依法组织。
def bloodAdministration_470db5baf8b0_18 (bothInProvince crossProvince negotiated filed organizedByProvince : Bool)  : Bool :=
  (bothInProvince && negotiated && filed) || (crossProvince && organizedByProvince)
theorem rule_470db5baf8b0_18 : bloodAdministration_470db5baf8b0_18 true false true true false = true ∧ bloodAdministration_470db5baf8b0_18 true false true false false = false := by decide
example : bloodAdministration_470db5baf8b0_18 true false true true false = true := by decide
example : bloodAdministration_470db5baf8b0_18 false true false false true = true := by decide
example : bloodAdministration_470db5baf8b0_18 true false true false false = false := by decide
example : bloodAdministration_470db5baf8b0_18 true false false true false = false := by decide
example : bloodAdministration_470db5baf8b0_18 false true true true false = false := by decide

end LocalLaw.Supplement
