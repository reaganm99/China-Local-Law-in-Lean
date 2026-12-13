import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三十八条（节选）　施工单位应当采取下列措施控制施工过程中的扬尘污染：（一）对施工现场进出口通道、场内主要通道，以及材料存放区、加工区等场所地坪硬化，对其他场地进行覆盖或者临时绿化，对土方集中堆放并按照规范覆盖或者固化；（二）施工现场应当配备并使用喷淋、雾炮等防尘降尘设施设备，出入口应当设置车辆冲洗设施，施工及运输车辆经除泥、冲洗后方能驶出施工现场，不得带泥上路；
按共同前提逐项核对前两项归属
-/
def check_873902405857_38 : Rule :=
  ⟨"施工单位应当采取下列措施控制施工过程中的扬尘污染", .member, "对施工现场进出口通道、场内主要通道，以及材料存放区、加工区等场所地坪硬化，对其他场地进行覆盖或者临时绿化，对土方集中堆放并按照规范覆盖或者固化", "施工现场应当配备并使用喷淋、雾炮等防尘降尘设施设备，出入口应当设置车辆冲洗设施，施工及运输车辆经除泥、冲洗后方能驶出施工现场，不得带泥上路"⟩
theorem rule_873902405857_38 (e : Evidence) (i : Position) :
    review check_873902405857_38 e i = .listed ↔
    e.applies check_873902405857_38 i (words check_873902405857_38 i) = .yes ∧
    e.fact check_873902405857_38 i (words check_873902405857_38 i) = .yes :=
  positive_iff check_873902405857_38 e i
example : tests check_873902405857_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
