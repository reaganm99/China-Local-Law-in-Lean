import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第三十一条（节选）　违反城乡规划法律法规，在中小学校、幼儿园周围或者预留用地周围新建、改建、扩建建筑物、构筑物及其他设施，有下列情形的，由政府有关部门或者乡（镇）人民政府责令停止建设、限期改正；逾期未改正的，依法予以处置：（一）妨碍中小学校、幼儿园规划建设实施的；（二）违反国家规定的间距要求，妨碍中小学校、幼儿园通风、采光和日照的；
按引导语核对前两项的归属
-/
def check_cd641ea89486_31 : Rule :=
  ⟨"违反城乡规划法律法规，在中小学校、幼儿园周围或者预留用地周围新建、改建、扩建建筑物、构筑物及其他设施，有下列情形的，由政府有关部门或者乡（镇）人民政府责令停止建设、限期改正；逾期未改正的，依法予以处置", .member, "妨碍中小学校、幼儿园规划建设实施的", "违反国家规定的间距要求，妨碍中小学校、幼儿园通风、采光和日照的"⟩
theorem rule_cd641ea89486_31 (e : Evidence) (i : Position) :
    review check_cd641ea89486_31 e i = .listed ↔
    e.applies check_cd641ea89486_31 i (words check_cd641ea89486_31 i) = .yes ∧
    e.fact check_cd641ea89486_31 i (words check_cd641ea89486_31 i) = .yes :=
  positive_iff check_cd641ea89486_31 e i
example : tests check_cd641ea89486_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
