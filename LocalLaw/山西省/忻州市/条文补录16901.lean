import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第十七条（节选）　申请设置大型户外广告设施许可的，应当向行政审批部门提交下列材料：（一）户外广告设施设置申请表，其内容应当包括：设置地点、数量、性质、设施形式、规格尺寸、期限等内容；（二）营业执照或者其他证明主体资格的有效文件；
按共同前提逐项核对前两项归属
-/
def check_67704c2485db_17 : Rule :=
  ⟨"申请设置大型户外广告设施许可的，应当向行政审批部门提交下列材料", .member, "户外广告设施设置申请表，其内容应当包括：设置地点、数量、性质、设施形式、规格尺寸、期限等内容", "营业执照或者其他证明主体资格的有效文件"⟩
theorem rule_67704c2485db_17 (e : Evidence) (i : Position) :
    review check_67704c2485db_17 e i = .listed ↔
    e.applies check_67704c2485db_17 i (words check_67704c2485db_17 i) = .yes ∧
    e.fact check_67704c2485db_17 i (words check_67704c2485db_17 i) = .yes :=
  positive_iff check_67704c2485db_17 e i
example : tests check_67704c2485db_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
