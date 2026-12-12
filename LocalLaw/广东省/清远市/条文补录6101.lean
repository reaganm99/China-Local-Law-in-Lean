import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第五十五条（节选）　物业管理区域依法属于业主的公共收益包括：（一）利用属于业主共有的停车场、绿地、道路等物业共用部位、共用设施设备经营所得的收益；（二）利用业主共有的停车场出入设施、电梯间、楼道以及户外区域等设置广告获得的收益；
列举前两项归类核对
-/
def check_5f4a28452e50_55 : Rule :=
  ⟨"物业管理区域依法属于业主的公共收益包括", .member, "利用属于业主共有的停车场、绿地、道路等物业共用部位、共用设施设备经营所得的收益", "利用业主共有的停车场出入设施、电梯间、楼道以及户外区域等设置广告获得的收益"⟩
theorem rule_5f4a28452e50_55 (e : Evidence) (i : Position) :
    review check_5f4a28452e50_55 e i = .listed ↔
    e.applies check_5f4a28452e50_55 i (words check_5f4a28452e50_55 i) = .yes ∧
    e.fact check_5f4a28452e50_55 i (words check_5f4a28452e50_55 i) = .yes :=
  positive_iff check_5f4a28452e50_55 e i
example : tests check_5f4a28452e50_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
