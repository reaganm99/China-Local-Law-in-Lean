import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十三条（节选）　市热线工作机构应当对下列情形及时告知：（一）不属于本市行政管辖范围的事项，告知服务对象向管辖地反映；（二）应当通过110、119、120、122等紧急服务热线处理的事项，即时转至相应专线，并告知服务对象；
列举前两项分别核对
-/
def check_7cec47f9997d_23 : Rule :=
  ⟨"市热线工作机构应当对下列情形及时告知", .must, "不属于本市行政管辖范围的事项，告知服务对象向管辖地反映", "应当通过110、119、120、122等紧急服务热线处理的事项，即时转至相应专线，并告知服务对象"⟩
theorem rule_7cec47f9997d_23 (e : Evidence) (i : Position) :
    review check_7cec47f9997d_23 e i = .fulfilled ↔
    e.applies check_7cec47f9997d_23 i (words check_7cec47f9997d_23 i) = .yes ∧
    e.fact check_7cec47f9997d_23 i (words check_7cec47f9997d_23 i) = .yes :=
  positive_iff check_7cec47f9997d_23 e i
example : tests check_7cec47f9997d_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第八条（节选）　村民委员会、居民委员会应当协助做好下列养老服务工作：（一）登记老年人基本信息、服务需求等；（二）定期上门探视、电话询问特困、高龄、孤寡、空巢、留守、失能、重残老年人和计划生育特殊家庭中的老年人，掌握老年人生活基本情况，防范并及时处置意外风险；
列举前两项分别核对
-/
def check_3d1a6aedcaf1_8 : Rule :=
  ⟨"村民委员会、居民委员会应当协助做好下列养老服务工作", .must, "登记老年人基本信息、服务需求等", "定期上门探视、电话询问特困、高龄、孤寡、空巢、留守、失能、重残老年人和计划生育特殊家庭中的老年人，掌握老年人生活基本情况，防范并及时处置意外风险"⟩
theorem rule_3d1a6aedcaf1_8 (e : Evidence) (i : Position) :
    review check_3d1a6aedcaf1_8 e i = .fulfilled ↔
    e.applies check_3d1a6aedcaf1_8 i (words check_3d1a6aedcaf1_8 i) = .yes ∧
    e.fact check_3d1a6aedcaf1_8 i (words check_3d1a6aedcaf1_8 i) = .yes :=
  positive_iff check_3d1a6aedcaf1_8 e i
example : tests check_3d1a6aedcaf1_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
