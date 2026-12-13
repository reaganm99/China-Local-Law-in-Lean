import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第六条（节选）　市、县（区）人民政府有关部门和机构应当按照各自职责，做好住宅小区物业管理活动的相关监督管理工作：（一）发展改革部门负责实行政府指导价的物业服务收费标准的制定、调整、监督、解释和供用电的监督管理、协调供用电各方关系；（二）公安机关负责依法查处高空抛物、违法违规饲养动物、噪声扰民等影响公共安全、公共秩序的行为，监督、指导人防、物防、技防的建设、维护、使用，指导车辆停放、交通安全纠纷处理，做好流动人口服务管理等工作；
按共同前提逐项核对前两项归属
-/
def check_fc821af5943a_6 : Rule :=
  ⟨"市、县（区）人民政府有关部门和机构应当按照各自职责，做好住宅小区物业管理活动的相关监督管理工作", .member, "发展改革部门负责实行政府指导价的物业服务收费标准的制定、调整、监督、解释和供用电的监督管理、协调供用电各方关系", "公安机关负责依法查处高空抛物、违法违规饲养动物、噪声扰民等影响公共安全、公共秩序的行为，监督、指导人防、物防、技防的建设、维护、使用，指导车辆停放、交通安全纠纷处理，做好流动人口服务管理等工作"⟩
theorem rule_fc821af5943a_6 (e : Evidence) (i : Position) :
    review check_fc821af5943a_6 e i = .listed ↔
    e.applies check_fc821af5943a_6 i (words check_fc821af5943a_6 i) = .yes ∧
    e.fact check_fc821af5943a_6 i (words check_fc821af5943a_6 i) = .yes :=
  positive_iff check_fc821af5943a_6 e i
example : tests check_fc821af5943a_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
