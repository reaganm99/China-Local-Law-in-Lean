import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十二条（节选）　禁止车辆进入公园广场停车场以外的区域，下列车辆除外：（一）残疾人轮椅车、儿童车等专用的非机动车；（二）公园广场内专用观光车辆；
按共同前提逐项核对前两项归属
-/
def check_1ef173631a3d_12 : Rule :=
  ⟨"禁止车辆进入公园广场停车场以外的区域，下列车辆除外", .member, "残疾人轮椅车、儿童车等专用的非机动车", "公园广场内专用观光车辆"⟩
theorem rule_1ef173631a3d_12 (e : Evidence) (i : Position) :
    review check_1ef173631a3d_12 e i = .listed ↔
    e.applies check_1ef173631a3d_12 i (words check_1ef173631a3d_12 i) = .yes ∧
    e.fact check_1ef173631a3d_12 i (words check_1ef173631a3d_12 i) = .yes :=
  positive_iff check_1ef173631a3d_12 e i
example : tests check_1ef173631a3d_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
