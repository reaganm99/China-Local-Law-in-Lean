import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第二十一条（节选）　乘客应当遵守以下要求，正确使用住宅电梯：（一）遵守电梯安全注意事项和警示标志的要求；（二）不乘坐明示处于非正常状态下的电梯；
按引导语核对前两项义务
-/
def check_4863eca0bb04_21 : Rule :=
  ⟨"乘客应当遵守以下要求，正确使用住宅电梯", .must, "遵守电梯安全注意事项和警示标志的要求", "不乘坐明示处于非正常状态下的电梯"⟩
theorem rule_4863eca0bb04_21 (e : Evidence) (i : Position) :
    review check_4863eca0bb04_21 e i = .fulfilled ↔
    e.applies check_4863eca0bb04_21 i (words check_4863eca0bb04_21 i) = .yes ∧
    e.fact check_4863eca0bb04_21 i (words check_4863eca0bb04_21 i) = .yes :=
  positive_iff check_4863eca0bb04_21 e i
example : tests check_4863eca0bb04_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第二十三条（节选）　生活垃圾分类投放实行管理责任人制度，管理责任人按照下列规定确定：（一）城市居住区，实行物业管理的，应当将生活垃圾分类管理纳入物业服务合同，物业服务企业为管理责任人；业主自行管理的，业主委员会或者业主约定的实际管理人为管理责任人；尚未实行物业管理和业主委员会管理的老旧小区，社区公共服务中心为管理责任人。（二）机关、团体、企事业单位及其他组织的办公或者生产场所，本单位为管理责任人。
按引导语核对前两项的归属
-/
def check_31ab88d00845_23 : Rule :=
  ⟨"生活垃圾分类投放实行管理责任人制度，管理责任人按照下列规定确定", .member, "城市居住区，实行物业管理的，应当将生活垃圾分类管理纳入物业服务合同，物业服务企业为管理责任人；业主自行管理的，业主委员会或者业主约定的实际管理人为管理责任人；尚未实行物业管理和业主委员会管理的老旧小区，社区公共服务中心为管理责任人", "机关、团体、企事业单位及其他组织的办公或者生产场所，本单位为管理责任人"⟩
theorem rule_31ab88d00845_23 (e : Evidence) (i : Position) :
    review check_31ab88d00845_23 e i = .listed ↔
    e.applies check_31ab88d00845_23 i (words check_31ab88d00845_23 i) = .yes ∧
    e.fact check_31ab88d00845_23 i (words check_31ab88d00845_23 i) = .yes :=
  positive_iff check_31ab88d00845_23 e i
example : tests check_31ab88d00845_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
