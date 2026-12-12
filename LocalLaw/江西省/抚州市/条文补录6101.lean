import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三十一条（节选）　物业服务企业应当将下列信息在住宅区显著位置公示并及时更新：（一）营业执照、项目负责人的基本情况及联系方式、服务人员基本情况、本企业物业服务电话、物业管理主管部门受理投诉举报的电话；（二）物业服务项目和质量要求，物业服务收费项目、收费标准和收费方式；
列举前两项分别核对
-/
def check_2b54dc849111_31 : Rule :=
  ⟨"物业服务企业应当将下列信息在住宅区显著位置公示并及时更新", .must, "营业执照、项目负责人的基本情况及联系方式、服务人员基本情况、本企业物业服务电话、物业管理主管部门受理投诉举报的电话", "物业服务项目和质量要求，物业服务收费项目、收费标准和收费方式"⟩
theorem rule_2b54dc849111_31 (e : Evidence) (i : Position) :
    review check_2b54dc849111_31 e i = .fulfilled ↔
    e.applies check_2b54dc849111_31 i (words check_2b54dc849111_31 i) = .yes ∧
    e.fact check_2b54dc849111_31 i (words check_2b54dc849111_31 i) = .yes :=
  positive_iff check_2b54dc849111_31 e i
example : tests check_2b54dc849111_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
