import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第三条（节选）　本条例所称市政工程设施包括：（一）城市道路，是指城市内供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施；道路包括车行道、人行道、路肩、边坡、边沟、公共广场和停车场、隔离带等；桥梁包括跨河桥、立体交叉桥、高架桥、隧道、涵洞、人行天桥、人行地下通道等；（二）城市排水设施，是指城市内的排（补）水管道、沟渠、泵站、污水处理厂、收水井、雨水蓄水池、检查井及其附属设施等；
按共同前提逐项核对前两项归属
-/
def check_58a254635a00_3 : Rule :=
  ⟨"本条例所称市政工程设施包括", .member, "城市道路，是指城市内供车辆、行人通行的，具备一定技术条件的道路、桥梁及其附属设施；道路包括车行道、人行道、路肩、边坡、边沟、公共广场和停车场、隔离带等；桥梁包括跨河桥、立体交叉桥、高架桥、隧道、涵洞、人行天桥、人行地下通道等", "城市排水设施，是指城市内的排（补）水管道、沟渠、泵站、污水处理厂、收水井、雨水蓄水池、检查井及其附属设施等"⟩
theorem rule_58a254635a00_3 (e : Evidence) (i : Position) :
    review check_58a254635a00_3 e i = .listed ↔
    e.applies check_58a254635a00_3 i (words check_58a254635a00_3 i) = .yes ∧
    e.fact check_58a254635a00_3 i (words check_58a254635a00_3 i) = .yes :=
  positive_iff check_58a254635a00_3 e i
example : tests check_58a254635a00_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
